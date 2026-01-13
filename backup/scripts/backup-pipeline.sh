#!/bin/bash
set -e

echo "🚀 Starting Backup Pipeline"

echo "🔹 Step 1: Pre-Backup Validation"
bash backup/scripts/pre-backup-check.sh

echo "🔹 Step 2: Backup Execution"
bash backup/scripts/backup.sh

echo "🎉 Backup Pipeline Completed"
