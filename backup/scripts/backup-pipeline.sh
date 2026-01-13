#!/bin/bash
set -e

echo "🚀 Starting Backup Pipeline"

echo "🔹 Step 1: Pre-Backup Validation"
./pre-backup-check.sh

echo "🔹 Step 2: Backup Execution"
./backup.sh

echo "🎉 Backup Pipeline Completed"
 