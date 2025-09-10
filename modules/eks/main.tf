resource "aws_launch_template" "this" {
  name_prefix            = "${var.cluster_name}-lt"
  update_default_version = true
  vpc_security_group_ids = [var.node_group_sg_id]

  # Set key_name only if the variable is not an empty string.
  # Otherwise, the argument is omitted (set to null).
  key_name = var.ec2_ssh_key_name != "" ? var.ec2_ssh_key_name : null

  tag_specifications {
    resource_type = "instance"
    tags          = merge(var.tags, { Name = "${var.cluster_name}-lt-instance" })
  }
}

resource "aws_eks_cluster" "this" {
  name     = var.cluster_name
  version  = var.cluster_version
  role_arn = var.cluster_role_arn

  enabled_cluster_log_types = var.enabled_cluster_log_types

  vpc_config {
    subnet_ids              = var.private_subnet_ids
    endpoint_private_access = var.endpoint_private_access
    endpoint_public_access  = var.endpoint_public_access
    public_access_cidrs     = []
  }

  tags = var.tags
}

resource "aws_eks_node_group" "this" {
  cluster_name    = aws_eks_cluster.this.name
  node_group_name = "${var.cluster_name}-ng"
  node_role_arn   = var.node_group_role_arn
  subnet_ids      = var.private_subnet_ids

  launch_template {
    id      = aws_launch_template.this.id
    version = aws_launch_template.this.latest_version
  }

  scaling_config {
    desired_size = var.node_group_desired
    min_size     = var.node_group_min
    max_size     = var.node_group_max
  }

  instance_types = var.node_group_instance_types
  ami_type       = var.ami_type
  tags           = merge(var.tags, { Name = "${var.cluster_name}-managed-node" })

  depends_on = [
    aws_eks_cluster.this,
    aws_launch_template.this
  ]
}

resource "local_file" "kubeconfig" {
  content  = templatefile("${path.module}/kubeconfig.tpl", {
    cluster_name   = aws_eks_cluster.this.name
    cluster_endpoint = aws_eks_cluster.this.endpoint
    ca_data        = aws_eks_cluster.this.certificate_authority[0].data
    region         = var.aws_region
  })
  filename = "${path.module}/../../kubeconfig-${var.cluster_name}.yaml"
}