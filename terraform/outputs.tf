output "droplet_ip" { value = digitalocean_droplet.app_server.ipv4_address }
output "db_uri" { value = digitalocean_database_cluster.db.uri }
