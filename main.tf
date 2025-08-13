module "aks" {
  source = "./modules/aks"
}

module "app" {
  source = "./modules/app"
}
