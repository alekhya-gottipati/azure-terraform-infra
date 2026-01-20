# Backup Pipeline

**Project:** Azure Infrastructure Automation – Backup Readiness  
**Owner:** Alekhya  
**Date:** 2026-01-13  
**Environment:** Azure (VM, SQL DB, Storage)  
**Pipeline Tool:** GitHub Actions  

---

## Purpose
The Backup Pipeline performs VM, SQL, and Blob backups. This is gated by the Pre-Backup Validation Pipeline to ensure resources are healthy before backup execution.

---

## Pipeline Flow
1. **Pre-Backup Validation** → ensures all resources are ready
2. **Backup Execution**
   - VM backup (simulated)
   - SQL backup (simulated)
   - Blob snapshots (simulated)
3. **Backup Health Check** → validates presence of backup artifacts  

---

## Scripts
- **`backup-pipeline.sh`**: Orchestrates pre-validation and backup scripts.
- **`backup.sh`**: Executes simulated backups.
- **`backup-health-check.sh`**: Verifies backups exist.

> All backups are stored under `backup/backups` in respective folders (`vm`, `sql`, `blobs`).

---

## Benefits
- Simulates and validates backups safely.
- Provides modular, auditable, and repeatable pipeline.
- Ready for integration with DR or CI/CD workflows.
 