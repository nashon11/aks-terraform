resource "kubernetes_namespace" "app" {
  metadata {
    name = "app"
  }
}

resource "kubernetes_deployment" "app" {
  metadata {
    name      = "app-deployment"
    namespace = kubernetes_namespace.app.metadata[0].name
  }

  spec {
    selector {
      match_labels = {
        app = "app"
      }
    }

    template {
      metadata {
        labels = {
          app = "app"
        }
      }

      spec {
        container {
          image = var.container_image
          name  = "app"

          resources {
            requests {
              memory = "256Mi"
              cpu    = "100m"
            }
          }
        }
      }
    }
  }
}

output "app_service_url" {
  description = "URL of the application service"
  value       = kubernetes_service.app.status[0].load_balancer[0].ingress[0].hostname
}
