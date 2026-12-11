# kubentic-iac-test

A small sample infrastructure repository for testing the Kubentic IaC tab. It describes a fictional "shop platform".
Nothing here is deployed anywhere: the subnet ids, bucket and image names are made up.

## What is in it

| Path | What it is |
|---|---|
| `terraform/modules/eks` | A local Terraform module: EKS cluster, node group and three EKS add-ons |
| `terraform/envs/dev`, `terraform/envs/prod` | Two environments that call the module |
| `helm/shop-api` | A Helm chart for the shop's API |
| `k8s/monitoring` | Plain Kubernetes manifests: Prometheus and Grafana |
| `ansible` | A playbook that prepares kubeadm nodes |

## Problems left in on purpose

| Problem | Where |
|---|---|
| Old Kubernetes version (1.27) | `terraform/envs/dev/main.tf`, `ansible/group_vars/all.yml` |
| dev and prod run different Kubernetes and add-on versions | `terraform/envs/dev/main.tf` and `terraform/envs/prod/main.tf` |
| Image tag `latest` | `helm/shop-api/values.yaml`, `k8s/monitoring/grafana.yaml` |
| Image with no tag | `k8s/monitoring/grafana.yaml` (nginx-prometheus-exporter) |
| No Terraform lock file | `terraform/envs/dev`, `terraform/envs/prod` |

## Requests to try in the chat

- Upgrade the dev EKS cluster to Kubernetes 1.29 so it matches prod, including the add-on versions.
- Pin the shop-api image to 1.8.2 instead of latest.
- Pin the Grafana and nginx exporter images to fixed versions.
- Raise the kubeadm nodes to Kubernetes 1.29.
