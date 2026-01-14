# Disaster Recovery (DR) Pipeline

**Project:** Azure Infrastructure Automation – Backup Readiness  
**Owner:** Alekhya  
**Date:** 2026-01-13  
**Environment:** Azure (VM, SQL DB, Storage)  
**Pipeline Tool:** GitHub Actions  

---

## Purpose
The DR Pipeline simulates disaster recovery operations. VMs are configured to replicate to a secondary region, monitored continuously, with failover tests scheduled in your CI/CD workflow.

---

## Pipeline Flow
1. **DR Pipeline (`dr-pipeline.sh`)**
   - Configures VM replication to secondary region (simulated)
   - Simulates failover and failback
   - Checks application availability post-failover
2. **Monitoring & Alerts**
   - Logs replication health
   - Triggers alerts if replication or failover fails
3. **Optional Advanced Automation**
   - Auto-remediation: restart VMs or services if issues detected
   - Auto-cleanup: removes unused dev/test resources post-failover

> ⚠️ This is a simulation pipeline. Real Azure login, ASR configuration, or Terraform apply are commented out for safety.

---

## Benefits
- Prepares team for DR scenarios
- Safe simulation for testing failover/failback
- Provides clear, auditable logs for replication health and alerts
- Can integrate with Backup and Pre-Backup Validation pipelines for end-to-end reliability
