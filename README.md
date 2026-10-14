<p align="center">
    <!-- terraform-hetzner-private-network -->
<img src="https://cdn.simpleicons.org/terraform/844FBA" alt="Terraform Logo" align="center" width="128">
<img src="https://avatars.githubusercontent.com/u/30047064?s=200&v=4" alt="Hetzner Logo" align="center" width="128">
    <h1 align="center">Hetzner Cloud</h1>
    <h2 align="center"><code>private-network</code></h2>
</p>

[![License](https://img.shields.io/github/license/terraform-hetzner-modules/terraform-hetzner-private-network?label=License)](https://opensource.org/licenses/MIT)
[![Terraform](https://img.shields.io/badge/Terraform-_>=_1.7-brightgreen?logo=terraform&logoColor=623CE4)][terraform]
[![Opentofu](https://img.shields.io/badge/OpenTofu-_>=_1.8-brightgreen?logo=opentofu)][opentofu]
[![CI Status](https://github.com/terraform-hetzner-modules/terraform-hetzner-private-network/actions/workflows/testing.yaml/badge.svg)](https://github.com/terraform-hetzner-modules/terraform-hetzner-private-network/blob/main/.github/workflows/testing.yaml)
[![GitHub Release](https://img.shields.io/github/v/release/terraform-hetzner-modules/terraform-hetzner-private-network?label=Release)][github_releases]
[![GitHub Activity](https://img.shields.io/github/commit-activity/m/terraform-hetzner-modules/terraform-hetzner-private-network?label=Commits)][github_commits]
[![Renovate](https://img.shields.io/badge/Renovate-enabled-brightgreen?logo=renovate&logoColor=1A1F6C)][renovate]
[![Pre-Commit](https://img.shields.io/badge/PreCommit-enabled-brightgreen?logo=precommit&logoColor=FAB040)][pre-commit]

A [Terraform module][module] to create and manage secure private networks within [Hetzner Cloud][hetzner].

## ✨ TL;DR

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

## Compatibility and examples

Requires Terraform >= 1.7 (OpenTofu >= 1.8 tested) and hcloud ~> 1.70.
See [basic](examples/basic) and [full](examples/full) examples; configure credentials through `HCLOUD_TOKEN`.

Read the [upgrade guide](docs/UPGRADING.md) before moving from v1.
The generated [schema report](docs/SCHEMA.md) lists provider fields, module
mappings, and remaining coverage review items.
Run `terraform init -backend=false`, `terraform validate`, and `terraform test`
for credential-free validation and tests.

<!-- BEGIN_TF_DOCS -->
## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_hcloud"></a> [hcloud](#provider\_hcloud) | ~> 1.70 |

## Modules

No modules.

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_delete_protection"></a> [delete\_protection](#input\_delete\_protection) | Whether or not to enable Hetzner's delete protection. By default it is 'false'. | `bool` | `false` | no |
| <a name="input_expose_routes_to_vswitch"></a> [expose\_routes\_to\_vswitch](#input\_expose\_routes\_to\_vswitch) | Whether or not to expose the routes within the private network to vSwitches on dedicated Hetzner machines. By default this is 'false'. | `bool` | `false` | no |
| <a name="input_ip_range"></a> [ip\_range](#input\_ip\_range) | The IP range to give to the new network. By default it's 10.0.0.0/8 meaning the entire private network ip range. | `string` | `"10.0.0.0/8"` | no |
| <a name="input_labels"></a> [labels](#input\_labels) | Labels to attach to the new network. | `map(string)` | `{}` | no |
| <a name="input_location"></a> [location](#input\_location) | Location used to derive the network zone for subnets without an explicit network\_zone. | `string` | `"fsn1"` | no |
| <a name="input_name"></a> [name](#input\_name) | The name to give to the new private network. Must be unique per Hetzner project. | `string` | n/a | yes |
| <a name="input_routes"></a> [routes](#input\_routes) | Named routes, including default routes. Hetzner validates network-specific routing constraints. | ```map(object({ destination = string gateway = string }))``` | `{}` | no |
| <a name="input_subnets"></a> [subnets](#input\_subnets) | Named subnets. An omitted network\_zone is derived from location. vSwitch subnets require vswitch\_id. | ```map(object({ type = optional(string, "cloud") ip_range = string network_zone = optional(string) vswitch_id = optional(number) }))``` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_delete_protection"></a> [delete\_protection](#output\_delete\_protection) | Whether or not deletion protection is enabled for the Hetzner Cloud network. |
| <a name="output_expose_routes_to_vswitch"></a> [expose\_routes\_to\_vswitch](#output\_expose\_routes\_to\_vswitch) | Whether or not the Hetzner Cloud network is set to expose network routes to a Hetzner Robot vSwitch. |
| <a name="output_id"></a> [id](#output\_id) | The unique ID for the new Hetzner Cloud network. |
| <a name="output_ip_range"></a> [ip\_range](#output\_ip\_range) | The IP range for the new Hetzner Cloud network. |
| <a name="output_labels"></a> [labels](#output\_labels) | The labels attached to the new Hetzner Cloud network. |
| <a name="output_name"></a> [name](#output\_name) | The name for the new Hetzner Cloud networks. |
| <a name="output_route_destinations"></a> [route\_destinations](#output\_route\_destinations) | The destinations for the network routes within the new Hetzner Cloud network. |
| <a name="output_route_gateways"></a> [route\_gateways](#output\_route\_gateways) | The gateways for the network routes within the new Hetzner Cloud network. |
| <a name="output_route_ids"></a> [route\_ids](#output\_route\_ids) | The unique IDs for the network routes within the new Hetzner Cloud network. |
| <a name="output_routes"></a> [routes](#output\_routes) | Complete route attributes keyed by the caller's route keys. |
| <a name="output_subnet_gateways"></a> [subnet\_gateways](#output\_subnet\_gateways) | Gateway address of each subnet. |
| <a name="output_subnet_ids"></a> [subnet\_ids](#output\_subnet\_ids) | The unique ID for the subnet attached to the new Hetzner Cloud network. |
| <a name="output_subnet_ip_ranges"></a> [subnet\_ip\_ranges](#output\_subnet\_ip\_ranges) | The IP ranges of the subnets attached to the new Hetzner Cloud network. |
| <a name="output_subnet_network_zones"></a> [subnet\_network\_zones](#output\_subnet\_network\_zones) | Network zone of each subnet. |
| <a name="output_subnet_types"></a> [subnet\_types](#output\_subnet\_types) | The type of subnets attached to the new Hetzner Cloud network. |
| <a name="output_subnet_vswitch_ids"></a> [subnet\_vswitch\_ids](#output\_subnet\_vswitch\_ids) | The vSwitch IDs of the subnets attached to the new Hetzner Cloud network. |
| <a name="output_subnets"></a> [subnets](#output\_subnets) | Complete subnet attributes keyed by the caller's subnet keys. |
<!-- END_TF_DOCS -->

### 🔃 Contributing

Refer to our [documentation for contributors][contributing] for contributing guidelines, commit message
formats and versioning tips.

### 📥 Maintainers

This project is owned and maintained by [Terraform Hetzner Modules][org]. Refer to the [`AUTHORS`][authors] or [`CODEOWNERS`][owners]
for more information. You may also use the linked contact details to reach out directly.

### ©️ Copyright

- _Assets provided by:_ **[HashiCorp][hashicorp]**
- _Sources provided by:_ **[Terraform Hetzner Modules][org]** under the **[MIT License][license]**

<!-- INTERNAL REFERENCES -->

<!-- Project references -->

<!-- File references -->

[license]: LICENSE
[contributing]: docs/CONTRIBUTING.md
[authors]: .github/AUTHORS
[owners]: .github/CODEOWNERS

<!-- General links -->

[org]: https://github.com/terraform-hetzner-modules
[terraform]: https://terraform.io
[opentofu]: https://opentofu.org/
[hashicorp]: https://www.hashicorp.com/
[hetzner]: https://hetzner.com
[github_releases]: https://github.com/terraform-hetzner-modules/terraform-hetzner-private-network/releases
[github_commits]: https://github.com/terraform-hetzner-modules/terraform-hetzner-private-network/commits/main/

<!-- Third-party -->

[module]: https://registry.terraform.io/modules/terraform-hetzner-modules/private-network/hetzner/latest
[renovate]: https://renovatebot.com/
[pre-commit]: https://pre-commit.com/
