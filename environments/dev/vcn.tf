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
  security_list_ids = [oci_core_security_list.public.id]
}

resource "oci_core_security_list" "public" {
  compartment_id = var.compartment_id
  vcn_id = module.vcn.vcn_id

  ingress_security_rules {
    stateless = false
    source = "0.0.0.0/0"
    source_type = "CIDR_BLOCK"
    protocol = "6" # 6 = tcp for some fucking reason
    description = "Allow inbound SSH"
    tcp_options {
      min = 22  
      max = 22
    }
  }
  
  ingress_security_rules {
    stateless = false
    source = "0.0.0.0/0"
    source_type = "CIDR_BLOCK"
    protocol = "6"
    description = "Allow inbound HTTPS"
    tcp_options {
      min = 3000
      max = 3000
    }
  }

  ingress_security_rules {
    stateless = false
    source = "0.0.0.0/0"
    source_type = "CIDR_BLOCK"
    protocol = "6"
    description = "Allow inbound HTTPS"
    tcp_options {
      min = 443
      max = 443
    }
  }




  egress_security_rules {
    stateless = false
    destination = "0.0.0.0/0" 
    destination_type = "CIDR_BLOCK"
    protocol = "all"
    description = "All outbound traffic"
  }
}
