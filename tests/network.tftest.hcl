mock_provider "hcloud" {
  mock_resource "hcloud_network" { defaults = { id = "123" } }
  mock_data "hcloud_location" { defaults = { network_zone = "eu-central" } }
  mock_resource "hcloud_network_subnet" { defaults = { gateway = "10.0.0.1" } }
}
variables { name = "test-network" }
run "empty_network" {
  command = apply
  assert {
    condition     = length(output.subnets) == 0 && length(data.hcloud_location.current_location) == 0
    error_message = "Empty networks must not query location metadata."
  }
}
run "zones_vswitch_and_default_route" {
  command = apply
  variables {
    subnets = {
      inherited = { ip_range = "10.0.1.0/24" }
      explicit  = { ip_range = "10.0.2.0/24", network_zone = "us-east" }
      dedicated = { ip_range = "10.0.3.0/24", type = "vswitch", vswitch_id = 42 }
    }
    routes = { default = { destination = "0.0.0.0/0", gateway = "10.0.1.2" } }
  }
  assert {
    condition     = output.subnet_network_zones.inherited == "eu-central" && output.subnet_network_zones.explicit == "us-east" && output.subnet_vswitch_ids.dedicated == 42 && output.route_destinations.default == "0.0.0.0/0"
    error_message = "Explicit/inherited zones, vSwitch IDs, and default routes must be preserved."
  }
  assert {
    condition     = output.subnet_gateways.inherited == "10.0.0.1"
    error_message = "Subnet gateways must be exported."
  }
}
run "explicit_zones_override_fallback" {
  command = plan
  variables { subnets = { app = { ip_range = "10.0.1.0/24", network_zone = "eu-central" } } }
  assert {
    condition     = hcloud_network_subnet.current["app"].network_zone == "eu-central"
    error_message = "Explicit zones must override the location fallback."
  }
}
run "reject_vswitch_without_id" {
  command = plan
  variables { subnets = { bad = { ip_range = "10.0.1.0/24", type = "vswitch" } } }
  expect_failures = [var.subnets]
}
run "reject_invalid_route" {
  command = plan
  variables { routes = { bad = { destination = "invalid", gateway = "also-invalid" } } }
  expect_failures = [var.routes]
}
