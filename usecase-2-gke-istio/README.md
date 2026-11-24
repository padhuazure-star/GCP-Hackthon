# Use Case 2 – Production-oriented GKE + Kubernetes + Istio

This use case models the supplied requirements: VPC/subnets and secondary ranges, GKE/node pools, Workload Identity, namespaces, microservices, Services/Ingress, ConfigMaps/Secrets, probes, resource requests/limits, HPA, RBAC, monitoring/logging, upgrades/PDBs, troubleshooting and Istio canary rollout.

## Terraform backend
Local state and local execution. See the root README for deployment. GKE and nodes incur charges.

## Network model
The VPC module creates a custom VPC and subnet with secondary ranges for Pods and Services. GKE uses VPC-native IP allocation.

## Workload Identity
The GKE module enables Workload Identity Federation for GKE. Bind a Kubernetes service account (KSA) to a Google service account (GSA) using the IAM module. Avoid service-account key files.

## Applications
The sample manifests include Order and Payment v1/v2. Replace sample image names with images from your approved registry before deployment. Secrets are examples only and must not contain real credentials.

## Istio
The Istio manifests use the `networking.istio.io/v1beta1` and `security.istio.io/v1beta1` APIs. They assume Istio CRDs/control plane are already installed. Canary routing is configured initially 90% v1 / 10% v2; change weights progressively to 75/25, 50/50 and 0/100 after monitoring.

## No-deploy validation
Review Terraform and YAML offline. Istio manifests cannot be fully validated without Istio CRDs. Review the plan before applying to your test project.
