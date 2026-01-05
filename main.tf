provider "google" {
  project = var.project
  region  = var.region
  zone    = var.zone
}

module "bucket" {
  source      = "./modules/bucket"
  bucket_name = var.bucket_name
  location    = var.region
}

module "compute" {
  source       = "./modules/compute"
  compute_name = var.compute_name
  zone         = var.zone
  image        = var.image
}

module "bastion" {
  source       = "./modules/bastion"
  bastion_name = var.bastion_name
  zone         = var.zone
  image        = var.image
}
