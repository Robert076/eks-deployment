output "cluster_name" {
  value = module.eks.cluster_id
}

output "kubeconfig" {
  value     = module.eks.kubeconfig
  sensitive = true
}

output "node_group_arn" {
  value = module.eks.node_groups["default"].arn
}
