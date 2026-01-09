#!/bin/bash
set -e

echo "🔹 Starting Backup"

# Create backup folders if they don't exist
mkdir -p ../backups/vm
mkdir -p ../backups/sql
mkdir -p ../backups/blobs

# Backup VM
cp ../resources/vm.json ../backups/vm/vm_backup.json
echo "✅ VM backup completed"

# Backup SQL
cp ../resources/sql.json ../backups/sql/sql_backup.json
echo "✅ SQL backup completed"

# Backup Blobs
cp ../resources/blobs/* ../backups/blobs/
echo "✅ Blob backup completed"

echo "🎉 All backups completed"
