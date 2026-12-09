module "vcn" {
	source = "oracle-terraform-modules/vcn/oci"
	version = "4.0.0"
  
  tenancy_id = var.tenancy_id
  compartment_id = var.compartment_id
  vcn_name = "vcn-prod-sg"
  region = "ap-singapore-1"
  create_internet_gateway = true
  create_nat_gateway = true
  create_service_gateway = true
}
