variable "existing_ssh_key_id" {
  type        = string
  description = "The ID of the existing DigitalOcean SSH key to use"
}

variable "do_token" {
  type      = string
  sensitive = true
}
