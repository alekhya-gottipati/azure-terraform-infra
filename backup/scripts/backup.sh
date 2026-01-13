#!/bin/bash
set -e

echo "🔹 Step 2: Backup Execution"
echo "🔹 Starting Simulated Backup"

# Use script directory as base
BASE_DIR="$(cd "$(dirname "$0")"/.. && pwd)"

# Ensure backup folders exist
mkdir -p "$BASE_DIR/backups/vm"
mkdir -p "$BASE_DIR/backups/sql"
mkdir -p "$BASE_DIR/backups/blobs"

# Copy files
cp "$BASE_DIR/resources/vm.json" "$BASE_DIR/backups/vm/"
echo "✅ VM backup simulated"

cp "$BASE_DIR/resources/sql.json" "$BASE_DIR/backups/sql/"
echo "✅ SQL backup simulated"

cp "$BASE_DIR/resources/blobs/"* "$BASE_DIR/backups/blobs/"
echo "✅ Blob snapshots simulated"

echo "🎉 All backups simulated successfully"

# After simulating backups
echo "🔹 Checking backup health"

if [ ! -f "$BASE_DIR/backups/vm/vm.json" ]; then
    echo "❌ VM backup missing"
    exit 1
fi

if [ ! -f "$BASE_DIR/backups/sql/sql.json" ]; then
    echo "❌ SQL backup missing"
    exit 1
fi

BLOBS_COUNT=$(ls "$BASE_DIR/backups/blobs" | wc -l)
if [ "$BLOBS_COUNT" -eq 0 ]; then
    echo "❌ Blob backups missing"
    exit 1
fi

echo "✅ Backup health check PASSED"

echo "sample"