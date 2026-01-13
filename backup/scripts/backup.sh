#!/bin/bash
set -e

echo "🔹 Step 2: Backup Execution"
echo "🔹 Starting Simulated Backup"

# VM
cp backup/resources/vm.json backup/backups/vm/
echo "✅ VM backup simulated"

# SQL
cp backup/resources/sql.json backup/backups/sql/
echo "✅ SQL backup simulated"

# Blobs
cp backup/resources/blobs/* backup/backups/blobs/
echo "✅ Blob snapshots simulated"

echo "🎉 All backups simulated successfully"
