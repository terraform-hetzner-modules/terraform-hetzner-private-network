# `terraform-hetzner-private-network` Architecture

One call manages a private network. Subnets and routes each use their own map keys as Terraform identities.
Both kinds of resource take their network ID from that network.

## Coverage

This section describes what the module owns, and the [generated schema report](SCHEMA.md) lists the provider fields.

### Managed resources

| Resource                | Where | Purpose                                                           |
| ----------------------- | ----- | ----------------------------------------------------------------- |
| `hcloud_network`        | Root  | Define the address range and control route exposure to vSwitches. |
| `hcloud_network_subnet` | Root  | Allocate a subnet in a network zone.                              |
| `hcloud_network_route`  | Root  | Route a destination range through a gateway.                      |

### Left out

- The location lookup accepts a name only. It needs the network zone for subnet defaults, so it has no separate numeric ID selector.
- A vSwitch subnet references an existing vSwitch. The dedicated server owner configures the other side of the connection.
- Network routes control Hetzner routing. The gateway administrator configures forwarding and operating system routes on the server.

## Subnet placement

The module looks up the location whenever the subnet map has entries, even if every subnet supplies a zone.
Using the subnet count keeps the lookup plannable when a zone is unknown. An explicit zone overrides the
lookup result. The location does not restrict the network to one data center. Only the zone is used,
so the module does not export other location metadata.
