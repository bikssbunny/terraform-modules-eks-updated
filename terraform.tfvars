#---------------------------------------------------
# 1. General Settings
#---------------------------------------------------
aws_region   = "us-east-1"
cluster_name = "private-eks-cluster-souvik"
tags = {
  Name        = "private-eks-cluster-souvik"
  Owner       = "souvik"
  Project     = "PrivateEKS"
}
ec2_ssh_key_name = "my-key-pair"

#---------------------------------------------------
# 2. VPC and Networking Settings
#---------------------------------------------------
vpc_cidr               = "10.10.0.0/16"
availability_zones     = ["us-east-1a", "us-east-1b"]
public_subnets_cidrs   = ["10.10.1.0/24", "10.10.2.0/24"]
private_subnets_cidrs  = ["10.10.11.0/24", "10.10.12.0/24"]
enable_dns_hostnames   = true
enable_dns_support     = true

#---------------------------------------------------
# 3. Bastion Host Settings
#---------------------------------------------------
bastion_instance_type = "t3.micro"
bastion_ingress_cidr = ["0.0.0.0/0"]

#---------------------------------------------------
# 4. Security Group Definitions
#---------------------------------------------------
security_groups = {
  node_group = {
    name        = "private-eks-cluster-souvik-node-sg"
    description = "Security group for EKS worker nodes"
    ingress = [
      {
        description = "Allow all intra-node traffic from self"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        self        = true
        cidr_blocks = null
      },
      {
        description = "Allow nodes to reach control plane"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        self        = false
        cidr_blocks = ["10.10.0.0/16"]
      }
    ]
    egress = [
      {
        description = "Allow all outbound traffic"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
  },
  endpoints = {
    name        = "private-eks-cluster-souvik-endpoints-sg"
    description = "Security group for interface endpoints"
    ingress = [
      {
        description = "Allow HTTPS from within VPC"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        self        = false
        cidr_blocks = ["10.10.0.0/16"]
      }
    ]
    egress = []
  },
  bastion = {
    name        = "private-eks-cluster-souvik-bastion-sg"
    description = "Security group for the Bastion Host"
    ingress = [
      {
        # --- Start of Fix ---
        description = "Allow SSH from user IP" # Removed the apostrophe
        # --- End of Fix ---
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        self        = false
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
    egress = [
      {
        description = "Allow all outbound traffic"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
  }
}

#---------------------------------------------------
# 5. VPC Endpoint Definitions
#---------------------------------------------------
vpc_endpoints = {
  s3_gateway = {
    enabled = true
  }
  interface_services = [
    "ecr.api",
    "ecr.dkr",
    "sts",
    "logs",
    "ec2"
  ]
}

#---------------------------------------------------
# 6. EKS Cluster Settings
#---------------------------------------------------
cluster_version           = "1.28"
endpoint_private_access   = true
endpoint_public_access    = false
enabled_cluster_log_types = ["api", "audit", "authenticator"]

#---------------------------------------------------
# 7. EKS Node Group Settings
#---------------------------------------------------
node_group_instance_types = ["t2.medium"]
node_group_desired        = 2
node_group_min            = 1
node_group_max            = 3
ami_type                  = "AL2_x86_64"
