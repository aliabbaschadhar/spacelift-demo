terraform {
  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.0"
    }
  }
}

provider "digitalocean" {
  token = var.do_token
}

# Fetch the most recent Ubuntu 24.04 LTS image from DigitalOcean
# Using data source ensures we always get the latest available image
data "digitalocean_image" "ubuntu" {
  slug = "ubuntu-24-04-x64" # DigitalOcean's Ubuntu 24.04 LTS image
}

# Define droplet configurations using locals for maintainability
locals {
  droplets = {
    droplet1 = {
      name   = "droplet1"
      image  = data.digitalocean_image.ubuntu.id
      size   = "s-1vcpu-512mb-10gb"
      region = "nyc1"
    }
    droplet2 = {
      name   = "droplet2"
      image  = data.digitalocean_image.ubuntu.id
      size   = "s-1vcpu-512mb-10gb"
      region = "nyc1"
    }
    droplet3 = {
      name   = "droplet3"
      image  = data.digitalocean_image.ubuntu.id
      size   = "s-1vcpu-512mb-10gb"
      region = "nyc1"
    }
    droplet4 = {
      name   = "droplet4"
      image  = data.digitalocean_image.ubuntu.id
      size   = "s-1vcpu-512mb-10gb"
      region = "nyc1"
    }
  }
}

# To create a new ssh key on DigitalOcean from local public key
# resource "digitalocean_ssh_key" "ssh_key" {
#   name       = "ansible-key"
#   public_key = file("~/.ssh/id_rsa.pub") # Path to your local public SSH key
# }

resource "digitalocean_droplet" "this" {
  for_each = local.droplets
  name     = each.value.name
  image    = each.value.image
  size     = each.value.size
  region   = each.value.region
  ssh_keys = [var.existing_ssh_key_id]

  # ssh_keys = [digitalocean_ssh_key.ssh_key.id]

  monitoring = false

  # Tag droplets for easy identification and management
  tags = [each.key, "ansible-managed"]
}
