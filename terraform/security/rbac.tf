# SECURITY – RBAC STRUCTURE (Simulation)

resource "null_resource" "rbac_definition" {
  triggers = {
    admin_role  = "Full access to infrastructure and DR"
    ops_role    = "Backup, monitoring, failover execution"
    read_only   = "Audit and visibility only"
  }
}
