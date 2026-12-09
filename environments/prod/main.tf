module "platfom" {
	source = "../../modules"
}

resource "oci_identity_compartment" "compartment-prod" {
	compartment_id = var.tenancy_id
	description = "Production environment for services"
	name = "compartment-prod"
}

