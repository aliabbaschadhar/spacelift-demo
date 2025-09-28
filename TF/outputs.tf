output "digitalocean_droplet_ips" {
  description = "The public IPs of the created DigitalOcean droplets"
  value       = { for name, droplet in digitalocean_droplet.this : name => droplet.ipv4_address }

}
