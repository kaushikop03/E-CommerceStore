cat main.tf
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

resource "google_project_service" "compute" {
  service            = "compute.googleapis.com"
  disable_on_destroy = false
}

resource "google_compute_network" "vpc" {
  name                    = "ecom-vpc"
  auto_create_subnetworks = false
  depends_on              = [google_project_service.compute]
}

resource "google_compute_subnetwork" "public" {
  name          = "ecom-public-subnet"
  ip_cidr_range = "10.0.1.0/24"
  region        = var.region
  network       = google_compute_network.vpc.id
}

resource "google_compute_address" "ip" {
  name       = "ecom-ip"
  region     = var.region
  depends_on = [google_project_service.compute]
}

resource "google_compute_firewall" "http" {
  name          = "allow-http"
  network       = google_compute_network.vpc.name
  priority      = 100
  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["ecom-app"]
  allow {
    protocol = "tcp"
    ports    = ["80", "3000"]
  }
}

resource "google_compute_firewall" "internal" {
  name          = "allow-internal-services"
  network       = google_compute_network.vpc.name
  priority      = 110
  source_ranges = ["10.0.1.0/24"]
  target_tags   = ["ecom-app"]
  allow {
    protocol = "tcp"
    ports    = ["3001-3004"]
  }
}

resource "google_compute_firewall" "ssh" {
  name          = "allow-ssh"
  network       = google_compute_network.vpc.name
  priority      = 120
  source_ranges = [var.ssh_source_cidr]
  target_tags   = ["ecom-app"]
  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}

resource "google_compute_instance" "vm" {
  name         = "ecom-app-vm"
  machine_type = "e2-medium"
  tags         = ["ecom-app"]

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
      size  = 20
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.public.id
    access_config {
      nat_ip = google_compute_address.ip.address
    }
  }

  metadata_startup_script = templatefile("${path.module}/startup.sh.tftpl", {
    dockerhub_user = var.dockerhub_user
  })
}