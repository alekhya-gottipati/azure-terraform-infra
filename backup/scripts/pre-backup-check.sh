#!/bin/bash
set -e

echo "🔹 Starting Pre-Backup Validation"

# Paths to resources (from repo root)
VM_FILE="backup/resources/vm.json"
SQL_FILE="backup/resources/sql.json"
BLOB_FOLDER="backup/resources/blobs"

# Read VM status
VM_STATUS=$(jq -r '.status' $VM_FILE)
VM_AGENT=$(jq -r '.agent' $VM_FILE)
EXTENSIONS_OK=$(jq -r '.extensions_ok' $VM_FILE)

# Read SQL status
SQL_OK=$(jq -r '.reachable' $SQL_FILE)

# VM Checks
if [[ "$VM_STATUS" != "running" ]]; then
  echo "❌ VM is not running"
  exit 1
fi

if [[ "$VM_AGENT" != "ready" ]]; then
  echo "❌ VM agent not ready"
  exit 1
fi

if [[ "$EXTENSIONS_OK" != "true" ]]; then
  echo "❌ VM extensions not healthy"
  exit 1
fi

echo "✅ VM validation passed"

# SQL DB Check
if [[ "$SQL_OK" != "true" ]]; then
  echo "❌ SQL DB not reachable"
  exit 1
fi

echo "✅ SQL validation passed"

# Storage Check
BLOBS_COUNT=$(ls $BLOB_FOLDER | wc -l)
if [[ "$BLOBS_COUNT" -eq 0 ]]; then
  echo "❌ No blobs found"
  exit 1
fi

echo "✅ Blob validation passed"

echo "🎉 Pre-Backup Validation PASSED"
