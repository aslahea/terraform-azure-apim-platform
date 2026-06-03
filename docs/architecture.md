# Platform Architecture Blueprint

This document details the architectural specifications of the secure API platform on Azure.

## Overview

The platform uses a layered security approach to isolate compute workloads and database assets within private network boundaries, utilizing Azure API Management (APIM) as the single secure entry gateway.

```
                  Client (Public Internet)
                             │
                             ▼ HTTPS (Port 443)
                    ┌─────────────────┐
                    │  API Management │ [snet-apim]
                    └────────┬────────┘
                             │
                             ▼ Private VNet Route (HTTPS)
                    ┌─────────────────┐
                    │   Function App  │ [snet-backend] (Server Farms Delegated)
                    └────────┬────────┘
                             │
                             ▼ Private Link (Port 443 / SQL)
                    ┌─────────────────┐
                    │  CosmosDB SQL   │ [snet-pe] (No Internet Footprint)
                    └─────────────────┘
```

## Core Components

1. **Gateway Layer (APIM)**: Resides in the delegated `snet-apim` subnet. Configured in `External` integration mode. Resolves incoming client requests, executes policies (Rate Limiting, JWT Validation), and redirects requests internally.
2. **Compute Layer (Function App)**: Isolated within the delegated `snet-backend` subnet. Communication outbound is restricted via NSG configurations. Operates under a System-Assigned Managed Identity, resolving connection secrets and accessing CosmosDB securely.
3. **Database Layer (CosmosDB)**: Public internet interface is disabled (`public_network_access_enabled = false`). Accessible purely via Private Link inside the `snet-pe` subnet.

## Network Security Group (NSG) Rules matrix

| Subnet | Direction | Protocol | Source | Destination | Ports | Action |
| --- | --- | --- | --- | --- | --- | --- |
| snet-apim | Inbound | TCP | Internet | Any | 80, 443 | Allow |
| snet-apim | Inbound | TCP | ApiManagement | Any | 3443 | Allow |
| snet-apim | Inbound | TCP | AzureLoadBalancer | Any | 6390 | Allow |
| snet-backend | Inbound | TCP | `snet-apim` CIDR | Any | 80, 443 | Allow |
| snet-backend | Inbound | * | * | Any | * | Deny |
| snet-pe | Inbound | TCP | `snet-backend` CIDR | Any | 443, 10250-10255 | Allow |
| snet-pe | Inbound | * | * | Any | * | Deny |
| snet-pe | Outbound | * | Any | Internet | * | Deny |
