# Azure Landing Zone – Modular Enterprise IaC (Terraform & Bicep)

[![Azure](https://img.shields.io/badge/Cloud-Microsoft_Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://azure.microsoft.com/)
[![Terraform](https://img.shields.io/badge/IaC-Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Bicep](https://img.shields.io/badge/IaC-Azure_Bicep-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://learn.microsoft.com/azure/azure-resource-manager/bicep/)
[![License: MIT](https://img.shields.io/badge/License-MIT-22C55E?style=for-the-badge)](LICENSE)

Modular **Infrastructure as Code (IaC)** repository implementing the **Multi-Region Azure Landing Zone (India Primary & USA DR/Secondary)** using **Hub-Spoke networking**, **4-Subscription isolation**, and **baseline Governance & Security** (`Azure Policy`, `RBAC`, `Tags`, `Cost Management`, `Microsoft Defender for Cloud`, `Azure Monitor`, `Log Analytics`).

---

## Architecture Overview

```mermaid
flowchart TB
    Entra["Microsoft Entra ID (Identity & Access)"]
    Corp["Corporate Network (On-prem / Branch)"]

    subgraph RegionIndia["India (Primary Region)"]
        AppGW_IN["Application Gateway (WAF)"]
        subgraph Hub_IN["Hub (Shared Services)"]
            FW_IN["Azure Firewall"]
            VPN_IN["VPN Gateway"]
            BAS_IN["Bastion"]
            MON_IN["Azure Monitor & Log Analytics"]
            KV_IN["Key Vault"]
        end
        SpokeApp_IN["Spoke - Applications (VMs / App Service / AKS)"]
        SpokeData_IN["Spoke - Data (Azure SQL / Cosmos DB)"]
        SpokeAna_IN["Spoke - Analytics (ADF / Synapse / Storage Account)"]
    end

    subgraph RegionUSA["USA (DR / Secondary Region)"]
        AppGW_US["Application Gateway (WAF)"]
        subgraph Hub_US["Hub (Shared Services)"]
            FW_US["Azure Firewall"]
            VPN_US["VPN Gateway"]
            BAS_US["Bastion"]
            MON_US["Azure Monitor & Log Analytics"]
            KV_US["Key Vault"]
        end
        SpokeApp_US["Spoke - Applications (VMs / App Service / AKS)"]
        SpokeData_US["Spoke - Data (Azure SQL / Cosmos DB)"]
        SpokeAna_US["Spoke - Analytics (ADF / Synapse / Storage Account)"]
    end

    Entra --> Hub_IN
    Entra --> Hub_US
    Corp -.->|"VPN / ExpressRoute"| VPN_IN
    Corp -.->|"VPN / ExpressRoute"| VPN_US
    AppGW_IN --> Hub_IN
    AppGW_US --> Hub_US
    Hub_IN --> SpokeApp_IN
    Hub_IN --> SpokeData_IN
    Hub_IN --> SpokeAna_IN
    Hub_US --> SpokeApp_US
    Hub_US --> SpokeData_US
    Hub_US --> SpokeAna_US
```

---

## Subscription & Governance Model

| Subscription Tier | Purpose | Key Platform Services |
| :--- | :--- | :--- |
| **Landing Zone / Management** | Hub networking, identity, central logging, security | Azure Firewall, VPN Gateway, Bastion, Key Vault, Log Analytics, Azure Monitor |
| **Workload – Prod** | Production applications & DR workloads | Application Gateway (WAF), VMs, App Service, AKS |
| **Workload – Non-Prod (Dev / Test)** | Development & test environments | Isolated Non-Prod Spokes with start/stop & budget controls |
| **Data & Shared Services** | Enterprise data & analytics platforms | Azure SQL, Cosmos DB, ADF, Synapse, Storage Account |

---

## Repository Structure

```text
azure-landing-zone-iac/
├── .gitignore
├── LICENSE
├── README.md
├── bicep/
│   ├── main.bicep
│   ├── modules/
│   │   └── hub-spoke.bicep
│   └── parameters/
│       └── prod.bicepparam.example
└── terraform/
    ├── environments/
    │   ├── dev/
    │   │   ├── backend.tf.example
    │   │   ├── main.tf
    │   │   ├── terraform.tfvars.example
    │   │   └── variables.tf
    │   ├── test/
    │   │   ├── backend.tf.example
    │   │   ├── main.tf
    │   │   ├── terraform.tfvars.example
    │   │   └── variables.tf
    │   └── prod/
    │       ├── backend.tf.example
    │       ├── main.tf
    │       ├── terraform.tfvars.example
    │       └── variables.tf
    └── modules/
        ├── governance/
        │   ├── main.tf
        │   ├── outputs.tf
        │   └── variables.tf
        ├── hub_network/
        │   ├── main.tf
        │   ├── outputs.tf
        │   └── variables.tf
        └── spoke_workload/
            ├── main.tf
            ├── outputs.tf
            └── variables.tf
```

---

## Quick Start

### 1. Terraform Deployment (`dev` / `test` / `prod`)

```bash
cd terraform/environments/prod
cp backend.tf.example backend.tf
cp terraform.tfvars.example terraform.tfvars

# Initialize, validate, plan, and apply
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

### 2. Azure Bicep Deployment

```bash
cp bicep/parameters/prod.bicepparam.example bicep/parameters/prod.bicepparam

az deployment sub what-if \
  --location centralindia \
  --template-file bicep/main.bicep \
  --parameters bicep/parameters/prod.bicepparam

az deployment sub create \
  --location centralindia \
  --template-file bicep/main.bicep \
  --parameters bicep/parameters/prod.bicepparam
```

---

## Security & State Hygiene

- `.tfstate`, `.terraform/`, and real `.tfvars` / `.bicepparam` files are excluded via `.gitignore`.
- Secrets and certificates are referenced from **Azure Key Vault**; RBAC and **Azure Policy** enforce tag compliance and Defender for Cloud across all subscriptions.
