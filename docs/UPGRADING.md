# Upgrading `terraform-hetzner-private-network`

This module requires Terraform or OpenTofu `>= 1.7` and `hetznercloud/hcloud ~> 1.70`.

## Before you upgrade

1. Back up the state of the root configuration that calls the module.
2. Commit its `.terraform.lock.hcl`. A child module's lock file does not constrain the root.
3. Change the module version in the root configuration.
4. Run `terraform init -upgrade` or `tofu init -upgrade`.
5. Run `terraform plan` or `tofu plan`. Review the plan and the lock file changes before applying anything.

Check property names against the [documented inputs](../README.md#inputs). Terraform can silently discard
unknown properties when converting a value to an object.

Keep the network name and the keys in `subnets` and `routes` stable. Check the zones and ranges against the existing network.

The upgrade steps have not been tested in a live Hetzner project.

## From v1 to v2

| v1                                    | v2                                                                                     |
| ------------------------------------- | -------------------------------------------------------------------------------------- |
| Engine `>= 1.0`                       | `>= 1.7`                                                                               |
| `hetznercloud/hcloud ~> 1.49`         | `hetznercloud/hcloud ~> 1.70`                                                          |
| Network and subnet `ip_range` strings | Supply IPv4 CIDRs.                                                                     |
| Untyped `subnets`                     | Use a map of objects. Set `type` to `cloud` (default), `server` or `vswitch`.          |
| Zone derived from `location`          | Omit `network_zone` to keep that behavior, or set it per subnet.                       |
| No vSwitch ID input                   | Set a numeric `vswitch_id` only for `vswitch` subnets, where it is required.           |
| Untyped `routes`                      | Use a map of objects with an IPv4 CIDR `destination` and an IPv4 address as `gateway`. |

Review any previously ignored `network_zone` or `vswitch_id` values. v2 passes them to the provider.
A default route to `0.0.0.0/0` is still valid. Hetzner enforces network-specific routing constraints.

The location lookup changes from `data.hcloud_location.current_location` to
`data.hcloud_location.current_location[0]` and runs only when subnets exist.
This reads data and needs no state move. The network, subnets and routes keep their managed addresses.
With the same keys and settings, stop if the plan deletes or replaces any of them.

Existing outputs remain available. v2 adds `subnet_gateways`, `subnet_network_zones` and the complete
`subnets` and `routes` objects keyed by the original map keys.
