flowchart TD
    A[Terraform / ARM Deployment] --> B[Pre-Backup Validation Pipeline]

    B --> |All checks pass| C[Automated Backup Pipeline]
    B --> |Any check fails| D[Stop Pipeline & Log Errors]

    subgraph Pre-Backup Validation Checks
        B1[Azure Login] 
        B2[VM Exists & Running] 
        B3[VM Agent Installed & Ready] 
        B4[No Failed VM Extensions] 
        B5[Recovery Services Vault Exists] 
        B6[Soft Delete Enabled] 
        B7[Storage Lifecycle Policy Exists] 
        B8[Optional: SQL DB Reachable]
    end

    B --> B1 --> B2 --> B3 --> B4 --> B5 --> B6 --> B7 --> B8


    hello how are you alekhya.
