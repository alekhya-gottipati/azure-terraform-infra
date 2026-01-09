#!/bin/bash
set -e

echo "🔹 Starting Backup Health Check"

# Check VM backup
if [ ! -f ../backups/vm/vm_backup.json ]; then
    echo "❌ VM backup missing"
    exit 1
fi

# Check SQL backup
if [ ! -f ../backups/sql/sql_backup.json ]; then
    echo "❌ SQL backup missing"
    exit 1
fi

# Check Blob snapshots
BLOBS_COUNT=$(ls ../backups/blobs | wc -l)
if [ "$BLOBS_COUNT" -eq 0 ]; then
    echo "❌ Blob backups missing"
    exit 1
fi

echo "✅ All backups are present"
echo "🎉 Backup Health Check PASSED"
