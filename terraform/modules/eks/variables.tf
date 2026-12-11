variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version of the EKS control plane and node group"
  type        = string
}

variable "subnet_ids" {
  description = "Subnets the control plane and nodes are placed in"
  type        = list(string)
}

variable "node_instance_type" {
  description = "EC2 instance type of the worker nodes"
  type        = string
  default     = "t3.large"
}

variable "node_desired_size" {
  description = "Number of worker nodes"
  type        = number
  default     = 2
}

variable "coredns_addon_version" {
  description = "Version of the CoreDNS EKS add-on"
  type        = string
}

variable "kube_proxy_addon_version" {
  description = "Version of the kube-proxy EKS add-on"
  type        = string
}

variable "vpc_cni_addon_version" {
  description = "Version of the VPC CNI EKS add-on"
  type        = string
}

variable "tags" {
  description = "Tags applied to every resource"
  type        = map(string)
  default     = {}
}
