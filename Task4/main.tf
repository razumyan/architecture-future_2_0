terraform {
  required_version = ">= 0.13"
  required_providers {

    docker = {
      source  = "kreuzwerker/docker"
      version = "4.5.0"
    }
  }
}

provider "docker" { }

resource "docker_image" "nginx" {
    name = "nginx:latest"
}

resource "docker_image" "db" {
    name = "tiagotrindade/lightweight-mariadb:latest"
}

resource "docker_image" "s3" {
    name = "minio/minio:latest"
}

resource "docker_network" "private_cloud_network" {
  name   = "private-cloud-network"
  driver = "bridge"

  ipam_config {
    subnet  = "172.20.0.0/16"
    gateway = "172.20.0.1"
  }
}

resource "docker_container" "client_application" {
    name  = "client-web-app"
    image = docker_image.nginx.image_id

    networks_advanced {
      name = docker_network.private_cloud_network.name
    }

    ports {
         internal = 80
         external = var.client_app_port
    }
}

resource "docker_container" "client_storage" {
    name  = "client-data-s3"
    image = docker_image.s3.image_id

    networks_advanced {
      name = docker_network.private_cloud_network.name
    }

    ports {
        internal = 9000
        external = var.client_storage_s3_port
    }

    ports {
        internal = 9001
        external = var.client_storage_s3_admin_port
    }
}

resource "docker_container" "client_db" {
    name  = "client-db"
    image = docker_image.db.image_id

    networks_advanced {
      name = docker_network.private_cloud_network.name
    }

    ports {
        internal = 3306
        external = var.client_db_port
    }
}

resource "docker_container" "fin_tech_service" {
    name  = "fin-tech-service"
    image = docker_image.nginx.image_id

    networks_advanced {
      name = docker_network.private_cloud_network.name
    }

    ports {
        internal = 80
        external = var.fin_tech_service_port
    }
}

resource "docker_container" "fin_tech_db" {
    name  = "fin-tech-db"
    image = docker_image.nginx.image_id

    networks_advanced {
      name = docker_network.private_cloud_network.name
    }

    ports {
        internal = 80
        external = var.fin_tech_db_port
    }
}

resource "docker_network" "public_cloud_network" {
  name   = "public-cloud-network"
  driver = "bridge"

  ipam_config {
    subnet  = "172.30.0.0/16"
    gateway = "172.30.0.1"
  }
}

resource "docker_container" "data_mart_application" {
    name  = "data-mart-web-app"
    image = docker_image.nginx.image_id

    networks_advanced {
      name = docker_network.private_cloud_network.name
    }

    ports {
         internal = 80
         external = var.data_mart_app_port
    }
}

resource "docker_container" "data_mart_storage" {
    name  = "data-mart-storage-s3"
    image = docker_image.s3.image_id

    networks_advanced {
      name = docker_network.public_cloud_network.name
    }

    ports {
         internal = 9000
         external = var.data_mart_storage_s3_port
    }

    ports {
         internal = 9001
         external = var.data_mart_storage_s3_admin_port
    }
}

resource "docker_container" "dwh" {
    name  = "dwh"
    image = docker_image.db.image_id

    networks_advanced {
      name = docker_network.public_cloud_network.name
    }

    ports {
         internal = 3306
         external = var.dwh_port
    }
}

resource "docker_container" "data_transformer" {
    name  = "etl"
    image = docker_image.nginx.image_id

    networks_advanced {
      name = docker_network.public_cloud_network.name
    }

    ports {
         internal = 80
         external = var.data_transformer_admin_port
    }
}
