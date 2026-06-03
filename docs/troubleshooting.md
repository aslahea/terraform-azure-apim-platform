# Platform Troubleshooting Guide

Common issues encountered during configuration, deployment, or validation phases.

## Issue 1: APIM Creation Stuck or Fails
- **Symptom:** The `azurerm_api_management` resource deployment times out or returns a configuration error.
- **Cause:** APIM requires specific inbound management ports (`3443`) and health probes (`6390`) to communicate with the Azure orchestrator. If the NSG associated with the APIM subnet is blocking this traffic, deployment fails.
- **Resolution:** Verify that `nsg-apim` has rules allowing inbound traffic on `3443` from the `ApiManagement` service tag and `6390` from the `AzureLoadBalancer` service tag.

## Issue 2: Backend Hostname Resolution Failure
- **Symptom:** APIM returns `504 Gateway Timeout` or `502 Bad Gateway` when invoking backend routes.
- **Cause:** Private DNS zones are missing or not linked to the Virtual Network, preventing internal host name resolution.
- **Resolution:** Verify that the Private DNS Zone `privatelink.documents.azure.com` has a Virtual Network Link pointing to the spoke VNet.

## Issue 3: Storage Account Network Blocking Function App
- **Symptom:** Function App logs show `Storage account access blocked`.
- **Cause:** Outbound VNet integration is configured, but the target Storage Account blocks VNet traffic.
- **Resolution:** Make sure that the Storage Account allows traffic from the Function App subnet, or configure Private Endpoints for the storage account services.
