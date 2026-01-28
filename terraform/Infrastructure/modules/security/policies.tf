########################################
# Enforce Mandatory Tags (Structure Only)
########################################

resource "azurerm_policy_definition" "require_tags" {
  name         = "require-tags"
  policy_type = "Custom"
  mode         = "Indexed"

  policy_rule = jsonencode({
    "if": {
      "field": "tags",
      "exists": "false"
    },
    "then": {
      "effect": "deny"
    }
  })
}


# Region Restriction Policy
resource "azurerm_policy_definition" "allowed_regions" {
  name         = "allowed-regions"
  policy_type = "Custom"
  mode         = "Indexed"

  policy_rule = jsonencode({
    "if": {
      "not": {
        "field": "location",
        "in": ["eastus", "eastus2"]
      }
    },
    "then": {
      "effect": "deny"
    }
  })
}

# Deny Public IPs
resource "azurerm_policy_definition" "deny_public_ip" {
  name         = "deny-public-ip"
  policy_type = "Custom"
  mode         = "Indexed"

  policy_rule = jsonencode({
    "if": {
      "field": "Microsoft.Network/publicIPAddresses",
      "exists": "true"
    },
    "then": {
      "effect": "deny"
    }
  })
}

# Policy Assignment
resource "azurerm_policy_assignment" "rg_policy" {
  name                 = "rg-security-policies"
  scope                = "/subscriptions/xxxx/resourceGroups/rg-dev-practice"
  policy_definition_id = azurerm_policy_definition.require_tags.id
}