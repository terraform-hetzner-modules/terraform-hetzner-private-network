mock_provider "hcloud" {
  mock_resource "hcloud_network" { defaults = { id = "123" } }
  mock_data "hcloud_location" { defaults = { network_zone = "eu-central" } }
}
run "computed_value_is_plannable" {
  command = plan
  module { source = "./tests/setup" }
}
