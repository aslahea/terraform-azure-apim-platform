# Enterprise API Platform Setup Guide

Follow this guide to initialize, customize, and deploy the platform infrastructure.

## Prerequisites
- Terraform CLI (v1.5.0+)
- Azure CLI
- Azure Subscription access

## Deployment Instructions

### 1. Authentication
Log in to your Azure account:
```bash
az login
```

### 2. Configure Variables
Navigate to the target environment directory:
```bash
cd environments/dev
```
Review variables inside `variables.tf` and customize them using a custom `terraform.tfvars` file if needed.

### 3. Initialize Terraform
Execute:
```bash
terraform init
```

### 4. Code Validation
Run the validator:
```bash
terraform validate
```

### 5. Execution Plan Review
Generate the deployment plan:
```bash
terraform plan -out=tfplan
```

### 6. Apply Infrastructure
Provision the resources:
```bash
terraform apply tfplan
```
*Note: Instantiating the APIM service within VNet configurations may require 30 to 50 minutes. Do not abort the run.*
