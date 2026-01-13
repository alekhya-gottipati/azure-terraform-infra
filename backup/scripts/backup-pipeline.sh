#!/bin/bash
set -e

echo "🔹 Starting Simulated Backup"

# Create backup folders
mkdir -p backup/backups/vm
mkdir -p backup/backups/sql
mkdir -p backup/backups/blobs

# Simulate VM backup
cp backup/resources/vm.json backup/backups/vm/vm_backup.json
echo "✅ VM backup simulated"

# Simulate SQL backup
cp backup/resources/sql.json backup/backups/sql/sql_backup.json
echo "✅ SQL backup simulated"

# Simulate Blob snapshots
cp backup/resources/blobs/* backup/backups/blobs/
echo "✅ Blob snapshots simulated"

echo "🎉 All backups simulated successfully"
