# Pre-Backup Validation Pipeline

**Project:** Azure Infrastructure Automation – Backup Readiness  
**Owner:** Alekhya  
**Date:** 2026-01-13  
**Environment:** Azure (VM, SQL DB, Storage)  
**Pipeline Tool:** GitHub Actions  

---

## 1️⃣ Purpose
The Pre-Backup Validation Pipeline ensures all resources are healthy and ready before executing automated backups.

**Objectives:**
- Verify VM, SQL, and Storage health and configuration
- Ensure Recovery Services Vault exists and Soft Delete is enabled
- Prevent backup jobs from running on unhealthy resources
- Provide a safe, repeatable, and auditable pre-backup check

---

## 2️⃣ Validation Checklist

| Check                   | Description                                           |
|-------------------------|-------------------------------------------------------|
| Azure login             | Confirms GitHub Actions can authenticate with Azure |
| VM existence            | Confirms VM exists in target resource group         |
| VM power state          | VM must be Running                                   |
| VM agent                | Azure VM Agent installed and Ready                  |
| VM extensions           | No extensions in failed or not succeeded state      |
| Recovery Services Vault | Vault exists in target RG                            |
| Soft Delete             | Soft Delete enabled on Recovery Services Vault      |
| Storage lifecycle policy| Lifecycle policy exists for snapshots               |
| Optional: SQL DB        | Database is reachable (optional but recommended)    |

❗ If any check fails, the pipeline stops, and the automated backup stage will not execute.

---

## 3️⃣ Pipeline Structure

