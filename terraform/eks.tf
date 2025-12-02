module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 19.0"

  cluster_name    = var.cluster_name
  cluster_version = var.k8s_version

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  eks_managed_node_groups = {
    default = {
      desired_capacity = var.node_desired_capacity
      min_size         = 1
      max_size         = 3
      disk_size        = 20
      instance_types   = [var.node_instance_type]
    }
  }

  cluster_endpoint_public_access = true
}
