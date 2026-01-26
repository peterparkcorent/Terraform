output "django_tunnel_command" {
  description = "Run this command to access the Django Welcome Page locally at http://localhost:8080"
  value       = "gcloud compute ssh ${var.compute_name} --project=${var.project} --zone=${var.zone} --tunnel-through-iap -- -L 8080:localhost:8080"
}

output "app_internal_ip" {
  description = "The internal IP address of the App Server"
  value       = module.compute.instance_ip
}
