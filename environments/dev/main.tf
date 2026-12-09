module "platform" {
	source = "../../modules"
}

resource "oci_identity_compartment" "compartment-dev" {
  compartment_id = var.tenancy_id
  description = "Staging environment for services"
  name = "compartment-dev"
}

