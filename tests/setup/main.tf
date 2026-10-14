terraform {
  required_version = ">= 1.7"
  required_providers {
    hcloud = { source = "hetznercloud/hcloud", version = "~> 1.70" }
  }
}
resource "terraform_data" "zone" { input = "eu-central" }
module "subject" {
  source  = "../.."
  name    = "computed-zone"
  subnets = { app = { ip_range = "10.0.1.0/24", network_zone = terraform_data.zone.output } }
}
