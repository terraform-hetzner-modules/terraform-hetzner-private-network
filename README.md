# Hetzner Private Network Terraform module

Manage a private network with named subnets, routes, and optional connectivity to dedicated servers through a vSwitch.

## Usage

Copy this configuration into `main.tf` and add the
[provider configuration](#provider-configuration) below in `versions.tf`.

```hcl
module "network" {
  source = "terraform-hetzner-modules/private-network/hetzner"

  name     = "app"
  ip_range = "10.0.0.0/16"
  subnets = {
    app = { ip_range = "10.0.1.0/24", network_zone = "eu-central" }
  }
}
```

The subnet uses an explicit network zone. Reference `module.network.id` when connecting other
resources; creating a network does not attach existing servers.

## Provider configuration

Export your Hetzner API token as `HCLOUD_TOKEN`. Put the following in your calling root's `versions.tf`:

```hcl
terraform {
  required_version = ">= 1.7"
  required_providers {
    hcloud = {
      source  = "hetznercloud/hcloud"
      version = "~> 1.70"
    }
  }
}

provider "hcloud" {}
```

With both files in place, run `terraform init`, `terraform plan`, and `terraform apply`.
Credentials and provider configuration belong in the calling root.
Terraform >= 1.7 and OpenTofu >= 1.8 are supported.

## Examples

- [Basic](examples/basic): a private network and subnet.
- [Full](examples/full): every input, Cloud and vSwitch subnets, and a route.

## Configuration

Use stable keys in `subnets` and `routes`; these keys identify Terraform resource addresses.
Subnets can select a `network_zone` explicitly or inherit one derived from `location`.
Cloud subnets connect Cloud resources. A `vswitch` subnet requires an existing `vswitch_id`;
configure the dedicated-server side separately.

Routes define destinations and gateways within the network. They do not configure forwarding or
operating-system routes on a gateway server. `expose_routes_to_vswitch` controls whether network
routes are exposed to connected vSwitches. Review network and subnet range changes for replacement
before applying them, and coordinate connected resources before deleting a network.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| terraform | >= 1.7 |
| hcloud | ~> 1.70 |

## Providers

| Name | Version |
| ---- | ------- |
| hcloud | ~> 1.70 |

## Resources

| Name | Type |
| ---- | ---- |
| [hcloud_network.current](https://registry.terraform.io/providers/hetznercloud/hcloud/latest/docs/resources/network) | resource |
| [hcloud_network_route.current](https://registry.terraform.io/providers/hetznercloud/hcloud/latest/docs/resources/network_route) | resource |
| [hcloud_network_subnet.current](https://registry.terraform.io/providers/hetznercloud/hcloud/latest/docs/resources/network_subnet) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| delete\_protection | Whether or not to enable Hetzner's delete protection. By default it is 'false'. | `bool` | `false` | no |
| expose\_routes\_to\_vswitch | Whether or not to expose the routes within the private network to vSwitches on dedicated Hetzner machines. By default this is 'false'. | `bool` | `false` | no |
| ip\_range | The IP range to give to the new network. By default it's 10.0.0.0/8 meaning the entire private network ip range. | `string` | `"10.0.0.0/8"` | no |
| labels | Labels to attach to the new network. | `map(string)` | `{}` | no |
| location | Location used to derive the network zone for subnets without an explicit network\_zone. | `string` | `"fsn1"` | no |
| name | The name to give to the new private network. Must be unique per Hetzner project. | `string` | n/a | yes |
| routes | Named routes, including default routes. Hetzner validates network-specific routing constraints. | ```map(object({ destination = string gateway = string }))``` | `{}` | no |
| subnets | Named subnets. An omitted network\_zone is derived from location. vSwitch subnets require vswitch\_id. | ```map(object({ type = optional(string, "cloud") ip_range = string network_zone = optional(string) vswitch_id = optional(number) }))``` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| delete\_protection | Whether or not deletion protection is enabled for the Hetzner Cloud network. |
| expose\_routes\_to\_vswitch | Whether or not the Hetzner Cloud network is set to expose network routes to a Hetzner Robot vSwitch. |
| id | The unique ID for the new Hetzner Cloud network. |
| ip\_range | The IP range for the new Hetzner Cloud network. |
| labels | The labels attached to the new Hetzner Cloud network. |
| name | The name for the new Hetzner Cloud networks. |
| route\_destinations | The destinations for the network routes within the new Hetzner Cloud network. |
| route\_gateways | The gateways for the network routes within the new Hetzner Cloud network. |
| route\_ids | The unique IDs for the network routes within the new Hetzner Cloud network. |
| routes | Complete route attributes keyed by the caller's route keys. |
| subnet\_gateways | Gateway address of each subnet. |
| subnet\_ids | The unique ID for the subnet attached to the new Hetzner Cloud network. |
| subnet\_ip\_ranges | The IP ranges of the subnets attached to the new Hetzner Cloud network. |
| subnet\_network\_zones | Network zone of each subnet. |
| subnet\_types | The type of subnets attached to the new Hetzner Cloud network. |
| subnet\_vswitch\_ids | The vSwitch IDs of the subnets attached to the new Hetzner Cloud network. |
| subnets | Complete subnet attributes keyed by the caller's subnet keys. |
<!-- END_TF_DOCS -->

## Contributing

See [CONTRIBUTING.md](docs/CONTRIBUTING.md) for local checks and contribution guidelines, and
[UPGRADING.md](docs/UPGRADING.md) for compatibility and live acceptance checks. The generated
[schema report](docs/SCHEMA.md) documents provider coverage and intentional omissions.

## Authors

Maintained by [Terraform Hetzner Modules](https://github.com/terraform-hetzner-modules).
See [AUTHORS](.github/AUTHORS) and [CODEOWNERS](.github/CODEOWNERS).

## License

MIT. See [LICENSE](LICENSE).
