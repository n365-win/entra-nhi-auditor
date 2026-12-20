variable "display_name" {
  type        = string
  description = "Display name. Not an identifier - three objects in the test tenant shared one."
}

variable "owners" {
  type = list(string)
  validation {
    condition     = length(var.owners) > 0
    error_message = "At least one named human owner is required. An identity with no accountable owner cannot answer an attestation request, and an identity owned only by another service principal is worse than one with no owner at all - it looks governed on every dashboard while nobody can respond."
  }
}

variable "secret_lifetime_days" {
  type    = number
  default = 90
  validation {
    condition     = var.secret_lifetime_days > 0 && var.secret_lifetime_days <= 90
    error_message = "Client secrets are capped at 90 days under policy. You asked for longer. Use a federated credential instead - it has no expiry to manage because there is no secret: azuread_application_federated_identity_credential."
  }
}

variable "allow_escalation_permissions" {
  type        = bool
  default     = false
  description = "Must be set deliberately to grant an escalation-class permission. Makes the grant a reviewed act rather than three clicks."
}

variable "required_resource_access" {
  type        = any
  default     = []
  description = "Explicit permission grants, so every one appears in a reviewable diff."
}
