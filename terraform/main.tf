terraform {
  required_providers {
    digitalocean = { source = "digitalocean/digitalocean" }
  }
}

provider "digitalocean" {
  token = var.do_token
}

resource "digitalocean_droplet" "app_server" {
  name = "adonis-full-server"
  region = var.region
  size = var.droplet_size
  image = "docker-20-04"
  ssh_keys = [var.ssh_fingerprint]
  tags = ["adonis","app"]
}

resource "digitalocean_database_cluster" "db" {
  name = "adonis-db"
  engine = "pg"
  version = "15"
  size = "db-s-1vcpu-1gb"
  region = var.region
  node_count = 1
}

resource "digitalocean_firewall" "fw" {
  name = "adonis-fw"
  droplet_ids = [digitalocean_droplet.app_server.id]
  inbound_rule {
    protocol = "tcp"
    port_range = "22"
    source_addresses = ["0.0.0.0/0"]
  }
  inbound_rule {
    protocol = "tcp"
    port_range = "80"
    source_addresses = ["0.0.0.0/0"]
  }
  inbound_rule {
    protocol = "tcp"
    port_range = "443"
    source_addresses = ["0.0.0.0/0"]
  }
}
