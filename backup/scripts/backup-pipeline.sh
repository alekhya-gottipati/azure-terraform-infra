#!/bin/bash
set -e

echo "=============================="
echo "🚀 Starting Backup Pipeline"
echo "=============================="

# Step 1: Pre-Backup Validation
echo "🔹 Step 1: Pre-Backup Validation"
./pre-backup-check.sh
echo "✅ Pre-Backup Validation Passed"
echo "------------------------------"

# Step 2: Backup
echo "🔹 Step 2: Backup"
./backup.sh
echo "✅ Backup Completed"
echo "------------------------------"

# Step 3: Backup Health Check
echo "🔹 Step 3: Backup Health Check"
./backup-health-check.sh
echo "✅ Backup Health Check Passed"
echo "------------------------------"

echo "🎉 Backup Pipeline Completed Successfully!"
echo "=============================="
