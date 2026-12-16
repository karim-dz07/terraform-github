variable "github_owner" {
  type = string
}

variable "collaborator_login" {
  type    = string
  default = ""
}

variable "webhook_url" {
  type      = string
  sensitive = true
}
