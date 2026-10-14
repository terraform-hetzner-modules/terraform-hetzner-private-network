variable "name" {
  type        = string
  description = "The name to give to the new private network. Must be unique per Hetzner project."
}

variable "ip_range" {
  type        = string
  description = "The IP range to give to the new network. By default it's 10.0.0.0/8 meaning the entire private network ip range."
  default     = "10.0.0.0/8"
  validation {
    condition     = can(cidrnetmask(var.ip_range))
    error_message = "ip_range must be an IPv4 CIDR."
  }
}

variable "labels" {
  type        = map(string)
  description = "Labels to attach to the new network."
  default     = {}
}

variable "delete_protection" {
  type        = bool
  description = "Whether or not to enable Hetzner's delete protection. By default it is 'false'."
  default     = false
}

variable "expose_routes_to_vswitch" {
  type        = bool
  description = "Whether or not to expose the routes within the private network to vSwitches on dedicated Hetzner machines. By default this is 'false'."
  default     = false
}


# -------------------------------------
# Custom Variables
# -------------------------------------

variable "location" {
  type        = string
  description = "Location used to derive the network zone for subnets without an explicit network_zone."
  default     = "fsn1"
}


variable "subnets" {
  type = map(object({
    type         = optional(string, "cloud")
    ip_range     = string
    network_zone = optional(string)
    vswitch_id   = optional(number)
  }))
  description = "Named subnets. An omitted network_zone is derived from location. vSwitch subnets require vswitch_id."
  default     = {}
  nullable    = false
  validation {
    condition     = alltrue([for s in var.subnets : contains(["cloud", "server", "vswitch"], s.type) && ((s.type == "vswitch") == (s.vswitch_id != null))])
    error_message = "Subnet type must be cloud/server/vswitch; specify vswitch_id exactly when type is vswitch."
  }
  validation {
    condition     = alltrue([for s in var.subnets : can(cidrnetmask(s.ip_range))])
    error_message = "Subnet ranges must be valid IPv4 CIDRs."
  }
}
variable "routes" {
  type = map(object({
    destination = string
    gateway     = string
  }))
  description = "Named routes, including default routes. Hetzner validates network-specific routing constraints."
  default     = {}
  nullable    = false
  validation {
    condition     = alltrue([for r in var.routes : can(cidrnetmask(r.destination)) && can(cidrnetmask("${r.gateway}/32"))])
    error_message = "Routes require an IPv4 destination CIDR and an IPv4 gateway address."
  }
}
