module "hcloud_network" {
  source = "../.."

  name                     = "example_network"
  ip_range                 = "10.0.0.0/16"
  location                 = "fsn1"
  labels                   = { environment = "example" }
  delete_protection        = false
  expose_routes_to_vswitch = true

  subnets = {
    net1 = {
      ip_range     = "10.0.0.0/24"
      type         = "cloud"
      network_zone = "eu-central"
      vswitch_id   = null
    }
    net2 = {
      ip_range     = "10.0.1.0/24"
      type         = "vswitch"
      network_zone = "eu-central"
      vswitch_id   = var.vswitch_id
    }
  }

  routes = {
    route1 = {
      destination = "0.0.0.0/0"
      gateway     = "10.0.0.2"
    }
  }
}
