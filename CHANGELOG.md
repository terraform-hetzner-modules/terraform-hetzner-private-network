## [2.0.0](https://github.com/terraform-hetzner-modules/terraform-hetzner-private-network/compare/v1.0.0...v2.0.0) (2026-10-14)

### ⚠ BREAKING CHANGES

* **module/private-network:** require Terraform >= 1.7 and hcloud ~> 1.70. Subnet and
route inputs now use typed objects with IPv4 and vSwitch validation.

### Features

* **module/private-network:** refresh subnet controls and repository tooling ([1f7f8aa](https://github.com/terraform-hetzner-modules/terraform-hetzner-private-network/commit/1f7f8aac586e0cb3e5238baa45feabc25c25d62b))

### Bug Fixes

* **ci:** propagate verified release and Super-Linter fixes ([75b390e](https://github.com/terraform-hetzner-modules/terraform-hetzner-private-network/commit/75b390e16c042d645196a5d19adab212b01d4002))

## 1.0.0 (2024-11-19)

### Features

- initial release `v1.0.0` ([5ac6866](https://github.com/terraform-hetzner-modules/terraform-hetzner-private-network/commit/5ac686696ed3c1ae9336624bf0183687e6c9c40d))
