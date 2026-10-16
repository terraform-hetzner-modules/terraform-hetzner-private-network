# Full private network example

Supply `vswitch_id` for an existing Hetzner Robot vSwitch. The example creates a Cloud subnet,
a vSwitch subnet, and a route, and exposes routes to the vSwitch. Cloud subnets leave `vswitch_id`
null; the vSwitch subnet sets it explicitly.

The route assumes a gateway at `10.0.0.2`. Configure that gateway and the dedicated-server network
separately; this example does not create a router or configure operating-system forwarding.

## Running the example

Export `HCLOUD_TOKEN`, supply the inputs described in `variables.tf`, then run:

```shell
terraform init
terraform plan
terraform apply
```

This creates real infrastructure. Review the plan and any deletion protection before cleanup.
See the [module README](../../README.md) for provider configuration and input descriptions.
