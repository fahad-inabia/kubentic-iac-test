provider "aws" {
  region = var.region
}

module "eks" {
  source = "../../modules/eks"

  cluster_name    = "shop-prod"
  cluster_version = "1.29"
  subnet_ids      = var.subnet_ids

  node_instance_type = "m5.xlarge"
  node_desired_size  = 4

  coredns_addon_version    = "v1.11.1-eksbuild.4"
  kube_proxy_addon_version = "v1.29.0-eksbuild.1"
  vpc_cni_addon_version    = "v1.16.0-eksbuild.1"

  tags = {
    Environment = "prod"
    Team        = "platform"
  }
}
