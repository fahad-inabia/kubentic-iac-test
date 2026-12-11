provider "aws" {
  region = var.region
}

module "eks" {
  source = "../../modules/eks"

  cluster_name    = "shop-dev"
  cluster_version = "1.27"
  subnet_ids      = var.subnet_ids

  node_instance_type = "t3.medium"
  node_desired_size  = 2

  coredns_addon_version    = "v1.10.1-eksbuild.4"
  kube_proxy_addon_version = "v1.27.6-eksbuild.2"
  vpc_cni_addon_version    = "v1.15.1-eksbuild.1"

  tags = {
    Environment = "dev"
    Team        = "platform"
  }
}
