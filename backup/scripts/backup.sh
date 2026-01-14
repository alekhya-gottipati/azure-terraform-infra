#!/bin/bash
set -e

# ---- Observability helpers (stdout only) ----
log_event() {
  echo "{\"timestamp\":\"$(date -Iseconds)\",\"component\":\"backup\",\"stage\":\"$1\",\"status\":\"$2\",\"message\":\"$3\"}"
}

emit_metric() {
  echo "$1 $2"
}

log_event "backup-execution" "STARTED" "Backup execution started"
emit_metric backup_execution_started 1

# Use script directory as base
BASE_DIR="$(cd "$(dirname "$0")"/.. && pwd)"

# Ensure backup folders exist
mkdir -p "$BASE_DIR/backups/vm"
mkdir -p "$BASE_DIR/backups/sql"
mkdir -p "$BASE_DIR/backups/blobs"

# Simulated backups
cp "$BASE_DIR/resources/vm.json" "$BASE_DIR/backups/vm/"
log_event "vm-backup" "SUCCESS" "VM backup simulated"
emit_metric backup_vm_success 1

cp "$BASE_DIR/resources/sql.json" "$BASE_DIR/backups/sql/"
log_event "sql-backup" "SUCCESS" "SQL backup simulated"
emit_metric backup_sql_success 1

cp "$BASE_DIR/resources/blobs/"* "$BASE_DIR/backups/blobs/"
log_event "blob-backup" "SUCCESS" "Blob snapshots simulated"
emit_metric backup_blob_success 1

# Backup health check
if [ ! -f "$BASE_DIR/backups/vm/vm.json" ]; then
  log_event "backup-health" "FAILED" "VM backup missing"
  emit_metric backup_vm_failed 1
  exit 1
fi

if [ ! -f "$BASE_DIR/backups/sql/sql.json" ]; then
  log_event "backup-health" "FAILED" "SQL backup missing"
  emit_metric backup_sql_failed 1
  exit 1
fi

BLOBS_COUNT=$(ls "$BASE_DIR/backups/blobs" | wc -l)
if [ "$BLOBS_COUNT" -eq 0 ]; then
  log_event "backup-health" "FAILED" "Blob backups missing"
  emit_metric backup_blob_failed 1
  exit 1
fi

log_event "backup-health" "SUCCESS" "Backup health check passed"
emit_metric backup_health_success 1

log_event "backup-execution" "PASSED" "All backups completed successfully"
emit_metric backup_execution_success 1
