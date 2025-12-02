variable "aws_region" {
  type    = string
  default = "eu-central-1"
}

variable "cluster_name" {
  type    = string
  default = "my-eks-cluster"
}

variable "node_instance_type" {
  type    = string
  default = "t3.micro"
}

variable "node_desired_capacity" {
  type    = number
  default = 2
}

variable "k8s_version" {
  type    = string
  default = "1.28"
}
