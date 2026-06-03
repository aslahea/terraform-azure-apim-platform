# Enterprise Secure Azure API Platform (`terraform-azure-apim-platform`)

This repository contains a modular, enterprise-grade Terraform framework to deploy a secure, isolated API gateway platform on Microsoft Azure.

## Architectural Data Flow

```
Client (Public Internet)
   │
   ▼ HTTPS (Port 443)
┌───────────────────────────────┐
│     Azure API Management      │  [snet-apim] (External VNet Mode)
└──────────────┬────────────────┘
               │
               ▼ Private Network Routing
┌───────────────────────────────┐
│     Backend App (Functions)   │  [snet-backend] (Regional VNet Integrated)
└──────────────┬────────────────┘
               │
               ▼ Private Link (Secure Backbone)
┌───────────────────────────────┐
│     CosmosDB SQL Account      │  [snet-pe] (No Internet Footprint)
└───────────────────────────────┘
```

## Repository Structure

```text
terraform-azure-apim-platform/
├── environments/
│   ├── dev/                 # Dev environment definitions & main orchestrator
│   ├── stage/               # Staging environment (linked to stage workspace)
│   └── prod/                # Production environment (High SLA / Premium SKUs)
├── modules/                 # Granular, reusable child infrastructure modules
│   ├── resource-group/
│   ├── virtual-network/
│   ├── subnet/
│   ├── network-security-group/
│   ├── public-ip/
│   ├── network-interface/
│   ├── linux-vm/
│   ├── storage-account/
│   ├── app-service-plan/
│   ├── function-app/
│   ├── cosmosdb/
│   ├── apim/
│   └── monitoring/
├── backend-api/             # Mock API implementations for testing
│   ├── flask-api/           # Python Flask API
│   └── node-api/            # Node.js Express API
├── scripts/                 # Utility scripts for bootstrapping and testing
├── docs/                    # Complete architectural and setup guide markdown
├── .gitignore
├── README.md
└── terraform.tfvars.example
```

## Features

- **Granular Modularity:** Decoupled resource components following Terraform best practices.
- **Deep Network Isolation:** Subnet-segregated resources with strict NSG filters (Deny-All inbound baseline).
- **Private Link Integration:** Database isolation via Private Endpoint and Private DNS Zone linkage.
- **Enterprise Telemetry:** Unified telemetry using Workspace-backed Application Insights.
- **API Management Policies:** XML-configured rate limiting, IP whitelisting, and JWT validations.

## Setup & Deployment

See [Setup Guide](docs/setup-guide.md) for full commands.

1. Configure variables:
   ```bash
   cd environments/dev
   cp ../../terraform.tfvars.example terraform.tfvars
   ```
2. Initialize and Validate:
   ```bash
   terraform init
   terraform validate
   ```
3. Plan and Apply:
   ```bash
   terraform plan -out=tfplan
   terraform apply tfplan
   ```
