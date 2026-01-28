########################################
# RBAC - Structure Only (No Execution)
########################################

resource "azurerm_role_assignment" "devops_rg" {
  scope                = "/subscriptions/xxxx/resourceGroups/rg-dev-practice"
  role_definition_name = "Contributor"
  principal_id         = "devops-group-object-id"
}

resource "azurerm_role_assignment" "auditor" {
  scope                = "/subscriptions/xxxx"
  role_definition_name = "Reader"
  principal_id         = "audit-group-object-id"
}
