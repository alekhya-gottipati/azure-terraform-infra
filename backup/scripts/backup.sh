#!/bin/bash
set -e

echo "🔹 Starting Simulated Backup"

# Create backup folders
mkdir -p ../backups/vm
mkdir -p ../backups/sql
mkdir -p ../backups/blobs

# Simulate VM backup
cp ../resources/vm.json ../backups/vm/vm_backup.json
echo "✅ VM backup simulated"

# Simulate SQL backup
cp ../resources/sql.json ../backups/sql/sql_backup.json
echo "✅ SQL backup simulated"

# Simulate Blob snapshots
cp ../resources/blobs/* ../backups/blobs/
echo "✅ Blob snapshots simulated"

echo "🎉 All backups simulated successfully"
