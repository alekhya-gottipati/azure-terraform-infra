#!/bin/bash
set -e

# ---- Observability helpers (stdout only) ----
log_event() {
  echo "{\"timestamp\":\"$(date -Iseconds)\",\"component\":\"backup\",\"stage\":\"$1\",\"status\":\"$2\",\"message\":\"$3\"}"
}

emit_metric() {
  echo "$1 $2"
}

log_event "pre-backup-validation" "STARTED" "Pre-backup validation started"
emit_metric prebackup_validation_started 1

# Paths to resources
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
  log_event "vm-check" "FAILED" "VM is not running"
  emit_metric prebackup_vm_failed 1
  exit 1
fi

if [[ "$VM_AGENT" != "ready" ]]; then
  log_event "vm-check" "FAILED" "VM agent not ready"
  emit_metric prebackup_vm_agent_failed 1
  exit 1
fi

if [[ "$EXTENSIONS_OK" != "true" ]]; then
  log_event "vm-check" "FAILED" "VM extensions unhealthy"
  emit_metric prebackup_vm_extensions_failed 1
  exit 1
fi

log_event "vm-check" "SUCCESS" "VM validation passed"
emit_metric prebackup_vm_success 1

# SQL DB Check
if [[ "$SQL_OK" != "true" ]]; then
  log_event "sql-check" "FAILED" "SQL DB not reachable"
  emit_metric prebackup_sql_failed 1
  exit 1
fi

log_event "sql-check" "SUCCESS" "SQL validation passed"
emit_metric prebackup_sql_success 1

# Storage Check
BLOBS_COUNT=$(ls $BLOB_FOLDER | wc -l)
if [[ "$BLOBS_COUNT" -eq 0 ]]; then
  log_event "storage-check" "FAILED" "No blobs found"
  emit_metric prebackup_storage_failed 1
  exit 1
fi

log_event "storage-check" "SUCCESS" "Blob validation passed"
emit_metric prebackup_storage_success 1

log_event "pre-backup-validation" "PASSED" "All pre-backup checks passed"
emit_metric prebackup_validation_success 1
