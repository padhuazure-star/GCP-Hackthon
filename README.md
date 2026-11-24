# GCP DevOps Hackathon – Local Terraform + GKE/Istio

No remote Terraform account is required. Use an existing billing-enabled GCP project and Google Cloud CLI. Install Terraform >= 1.6 and gcloud first.

## Authenticate (PowerShell)

```powershell
gcloud auth login
gcloud auth list
gcloud projects list
$Project = "YOUR_ACTUAL_PROJECT_ID"
gcloud config set project $Project
gcloud auth application-default login
gcloud auth application-default set-quota-project $Project
gcloud services enable compute.googleapis.com container.googleapis.com --project=$Project
```
Use the same authorized Google account for both login commands. The quota project command requires serviceusage.services.use. You need permissions to create the resources (e.g. Compute Admin and, for GKE, Kubernetes Engine Admin plus Service Account User on the node service account). API enablement requires appropriate Service Usage permissions. Billing and quotas must be available. No organization is created. Existing GCP organization policies still apply.

## Use case 1: VM

From the repository root:

```powershell
cd usecase-1-terraform-local/environments/dev
(Get-Content dev-values.auto.tfvars -Raw).Replace('your-gcp-project-id', $Project) | Set-Content dev-values.auto.tfvars -Encoding ascii
terraform init
terraform validate
terraform plan -input=false -out=dev.tfplan
terraform apply -input=false dev.tfplan
terraform output
```
The values file is automatically loaded even with plain `terraform plan`. `-input=false` makes missing inputs fail instead of prompting. Dev creates one e2-micro Debian VM with private IP only, VPC and subnet 10.10.1.0/24. Storage is off by default; if enabled choose a globally unique bucket name and note its destruction protection. Prod is separate and uses prod-values.auto.tfvars with 10.20.1.0/24.

## Use case 2: GKE

From repository root (return there first):

```powershell
cd usecase-2-gke-istio/terraform
(Get-Content dev-values.auto.tfvars -Raw).Replace('your-gcp-project-id', $Project) | Set-Content dev-values.auto.tfvars -Encoding ascii
terraform init
terraform validate
terraform plan -input=false -out=gke.tfplan
terraform apply -input=false gke.tfplan
gcloud container clusters get-credentials hackathon-gke-dev --region=asia-south1 --project=$Project
```
GKE uses subnet 10.30.0.0/20, Pods 10.40.0.0/16 and Services 10.50.0.0/20. Check ranges against existing connected networks. Kubernetes/Istio manifests are retained; sample container images must be replaced and Istio installed before applying its manifests. GKE deletion protection is off for test cleanup.

## Cleanup and state

In each deployed Terraform root run `terraform plan -destroy -input=false -out=destroy.tfplan`, review, then `terraform apply -input=false destroy.tfplan`. Remove any separately deployed Kubernetes load balancers first. Storage, if enabled, has additional destruction protection. Local terraform.tfstate is sensitive; back it up securely and never commit it or saved plans. If resources already exist in remote state, migrate or import them before applying locally; do not create duplicate resources. This ZIP does not contain existing state or credentials. GCP resources can incur charges. No live deployment has been performed.
