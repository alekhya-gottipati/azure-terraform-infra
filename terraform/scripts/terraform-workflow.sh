#!/bin/bash
set -e

########################################
# Terraform Full Infrastructure Workflow
# Supports:
# - Environment-based workspaces
# - Plan & validation
# - Rollback simulation
########################################

ENVIRONMENT=${1:-dev}
ROLLBACK=${ROLLBACK:-false}

echo "======================================="
echo " Terraform Infrastructure Workflow"
echo " Environment : $ENVIRONMENT"
echo " Rollback    : $ROLLBACK"
echo "======================================="

cd "$(dirname "$0")/.."

echo "🔹 Initializing Terraform"
terraform init -reconfigure

echo "🔹 Selecting workspace: $ENVIRONMENT"
terraform workspace select "$ENVIRONMENT" 2>/dev/null || terraform workspace new "$ENVIRONMENT"

echo "🔹 Validating Terraform configuration"
terraform validate

if [ "$ROLLBACK" = "true" ]; then
  echo "🔄 Rollback mode enabled"
  echo "🔹 Generating destroy plan (NOT applied)"
  terraform plan -destroy
  echo "✅ Rollback plan generated successfully"
  exit 0
fi

echo "🔹 Generating infrastructure plan"
terraform plan

echo "======================================="
echo " Terraform workflow completed"
echo "======================================="

# To apply changes in a real environment:
# terraform apply
