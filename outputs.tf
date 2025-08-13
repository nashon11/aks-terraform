output "aks_cluster_file" {
  description = "Path to the dummy AKS cluster file"
  value       = module.aks.aks_cluster_file
}

output "app_deploy_log" {
  description = "Path to the app deployment log file"
  value       = "${path.module}/app-deploy.log"
}
