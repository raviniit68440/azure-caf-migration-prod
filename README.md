# Azure CAF Cloud Migration (All Phases)

![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.9.0-623CE4?logo=terraform)
![Azure](https://img.shields.io/badge/Cloud-Microsoft%20Azure-0078D4?logo=microsoftazure)
![CAF](https://img.shields.io/badge/Methodology-CAF%20Migration-blue)

End-to-end Azure Cloud Adoption Framework (CAF) Migration repository implementing all 4 migration phases in modular Terraform with GitHub Actions and Azure DevOps CI/CD.

## Migration Phases

```mermaid
flowchart LR
    P1[Phase 1: Assess & Discover<br/>Recovery Services Vault] --> P2[Phase 2: Migrate & Modernize<br/>Staging Storage + App Service Plan]
    P2 --> P3[Phase 3: Cutover & Optimize<br/>Budgets & Cost Governance]
    P3 --> P4[Phase 4: Govern & Secure<br/>Log Analytics & 90d Audit]
```
