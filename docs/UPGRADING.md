# Upgrade guide

This module requires `hetznercloud/hcloud ~> 1.70` and Terraform >= 1.7.
The test matrix covers Terraform 1.7.5/1.16.6 and OpenTofu 1.8.8/1.13.1.
These are module compatibility tests; older engines are not necessarily in the provider's own supported test matrix.

## Before upgrading

Back up the root configuration's state and commit its dependency lock file. Upgrade the module source
and run `terraform init -upgrade` (or `tofu init -upgrade`). Review the plan before applying it.
Child module lock files do not constrain the consuming root configuration.

The minimum engine/provider versions and typed object inputs are intentional compatibility changes.
Release incompatible changes in a new major version. Unknown object properties may be discarded by Terraform's object
conversion: check property names against the generated input documentation.

Existing resource names and caller-supplied map keys remain stable. Retain those keys when upgrading.
Changes to resource identity or other immutable properties can still trigger replacement according
to the provider; no migration can make those configuration changes intrinsically non-destructive.

## Checks

CI discovers configurations and test suites from tracked files. Stage new files before checking discovery.

Run `terraform init -backend=false`, `terraform validate`, and `terraform test`
(or the equivalent `tofu` commands). Initialize and validate the examples and
test helpers separately. Tests mock cloud resources.
No cloud credentials are needed and no real infrastructure is created.

Before a production release, exercise creation, a second no-change plan, updates, and teardown in a
disposable Hetzner project. Mocks do not verify live API behavior, quotas, or capacity.

## Provider coverage maintenance

Formr generates the [schema report](SCHEMA.md). With the module initialized,
run `formr schema . -o docs/SCHEMA.md` to regenerate it and
`formr check . --report docs/SCHEMA.md` to check for drift. Use the same engine
and provider selections recorded in the report's provenance.

The current default policy checks inventory completeness and unresolved
analysis. Strict interface coverage and exception annotations are not yet
implemented, so a passing default check does not approve omitted fields.

Regenerate README inputs/outputs with `terraform-docs -c .github/linters/.terraform-docs.yml .`.
Resource IDs remain provider-managed. Deprecated fields are not reintroduced as new inputs.

## Network changes

Subnet objects accept `network_zone` and `vswitch_id`. The `location` input remains a fallback for deriving
zones. Its lookup is enabled by subnet count, so computed zone values remain plannable. It does not pin a network to a datacenter.
`vswitch_id` is required exactly for `type = "vswitch"`. The default subnet type is `cloud`.
Routes retain support for `0.0.0.0/0`; the API enforces network-specific routing constraints.

Location discovery selects by name through `location`; its alternate numeric `id` selector is not exposed.
Only the location's network zone is used internally; unrelated location metadata is not exported.

New outputs include subnet gateways, subnet network zones, and complete keyed `subnets`/`routes` objects.
Pass a subnet ID to the server module's `private_networks` to establish the dependency on subnet creation.
