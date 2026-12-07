terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name = "nginx:alpine"
}

resource "docker_image" "alpine" {
  name = "alpine:3.22"
}

resource "docker_network" "lab" {
  name = "pierre19-iac-net"
}

resource "docker_container" "web" {
  name  = "web"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.lab.name
  }

  volumes {
    host_path      = abspath("${path.module}/index.html")
    container_path = "/usr/share/nginx/html/index.html"
    read_only      = true
  }
}

resource "docker_container" "client" {
  name    = "test-client"
  image   = docker_image.alpine.image_id
  command = ["tail", "-f", "/dev/null"]

  networks_advanced {
    name = docker_network.lab.name
  }
}
