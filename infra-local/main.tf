# Lab 4, local path: the Lab 3 service described as code and run by Docker.
# The network is the worked example. Add the image and container resources.

locals {
  # Every resource gets these required course labels.
  labels = {
    owner  = var.owner
    course = "AI381"
    lab    = "lab4"
  }
}

# Worked example: a Docker network with a variable-based name and labels.
resource "docker_network" "lab" {
  name = "net-${var.prefix}"

  dynamic "labels" {
    for_each = local.labels
    content {
      label = labels.key
      value = labels.value
    }
  }
}

# The public Lab 3 image, tagged with the commit SHA that CI published.
resource "docker_image" "api" {
  name         = "${var.image}:${var.image_tag}"
  keep_locally = true
}

# Run the API on your laptop, attached to the network above.
resource "docker_container" "api" {
  name        = "api-${var.prefix}"
  image       = docker_image.api.image_id
  restart     = "unless-stopped"
  memory      = var.memory_mb
  memory_swap = var.memory_mb

  ports {
    internal = var.container_port
    external = var.host_port
  }

  networks_advanced {
    name = docker_network.lab.name
  }

  healthcheck {
    test     = ["CMD", "python", "-c", "import urllib.request; urllib.request.urlopen('http://localhost:${var.container_port}${var.health_path}')"]
    interval = "10s"
    retries  = 3
  }

  dynamic "labels" {
    for_each = local.labels
    content {
      label = labels.key
      value = labels.value
    }
  }
}
