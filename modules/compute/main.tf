resource "google_compute_instance" "compute" {
  name         = var.compute_name
  machine_type = "e2-medium"
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = var.image
    }
  }

  network_interface {
    network = "default"
    # No access_config block = No Public IP (Private VM)
  }
}
