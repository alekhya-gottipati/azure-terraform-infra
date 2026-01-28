resource "null_resource" "policy_enforcement" {
  triggers = {
    tags_required = "true"
    public_access = "denied"
  }
}
