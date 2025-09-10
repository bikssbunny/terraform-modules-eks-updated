# Create a launch template to customize the EKS nodes
resource "aws_launch_template" "eks_nodes" {
  name_prefix            = "${var.cluster_name}-lt"
  update_default_version = true

  # We don't need to specify AMI, instance type, etc., here because the
  # EKS node group will override them with its own settings.
  # We only need to specify the security group we want to add.
  vpc_security_group_ids = [var.node_group_sg_id]

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "${var.cluster_name}-lt-instance"
    }
  }
}

# Create the EKS cluster control plane
resource "aws_eks_cluster" "this" {
  name     = var.cluster_name
  version  = var.cluster_version
  role_arn = var.cluster_role_arn

  vpc_config {
    subnet_ids              = var.private_subnet_ids
    endpoint_private_access = true
    endpoint_public_access  = false
  }

  tags = { Name = var.cluster_name }
}

# Create the EKS managed node group using the launch template
resource "aws_eks_node_group" "managed_nodes" {
  cluster_name    = aws_eks_cluster.this.name
  node_group_name = "${var.cluster_name}-ng"
  node_role_arn   = var.node_group_role_arn
  subnet_ids      = var.private_subnet_ids

  # Use the launch template created above
  launch_template {
    id      = aws_launch_template.eks_nodes.id
    version = aws_launch_template.eks_nodes.latest_version
  }

  scaling_config {
    desired_size = var.node_group_desired
    min_size     = var.node_group_min
    max_size     = var.node_group_max
  }

  # These settings will be used by the launch template
  instance_types = var.node_group_instance_types
  ami_type       = "AL2_x86_64"

  tags = { Name = "${var.cluster_name}-managed-node" }

  depends_on = [
    aws_eks_cluster.this,
    aws_launch_template.eks_nodes
  ]
}

# Create the kubeconfig file for local access
resource "local_file" "kubeconfig" {
  content = templatefile("${path.module}/kubeconfig.tpl", {
    cluster_name   = aws_eks_cluster.this.name
    cluster_endpoint = aws_eks_cluster.this.endpoint
    ca_data        = aws_eks_cluster.this.certificate_authority[0].data
    region         = var.aws_region
  })
  filename = "${path.module}/../../kubeconfig-${var.cluster_name}.yaml"
}