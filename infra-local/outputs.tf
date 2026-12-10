output "app_url" {
  description = "Local URL of the API"
  value       = "http://localhost:${var.host_port}"
}

output "network" {
  description = "Docker network created for the API"
  value       = docker_network.lab.name
}
