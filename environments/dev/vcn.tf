module "vcn" {
	source = "oracle-terraform-modules/vcn/oci"
	version = "4.0.0"
  tenancy_id = var.tenancy_id
  compartment_id = var.compartment_id
  vcn_name = "vcn-dev-sg"
  region = var.region
  create_internet_gateway = true
  create_nat_gateway = true
  create_service_gateway = true
}

resource "oci_core_subnet" "public" {
  compartment_id = var.compartment_id
  vcn_id = module.vcn.vcn_id
  cidr_block = "10.0.1.0/24"
  display_name = "public-subnet"
  route_table_id = module.vcn.ig_route_id
}
