terraform {
  required_version = ">= 1.9"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.6"
    }
  }

  # This path keeps state locally in this folder. .gitignore excludes it.
  # Teams use remote state with locking so people and pipelines share one safe state.
}

# Docker Desktop on Windows uses the named pipe; Linux, macOS and WSL use the socket.
provider "docker" {
  host = var.docker_host
}
