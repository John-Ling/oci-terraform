output "vcn-id" {
	value = module.vcn.vcn_id
}

output "route-table-id" {
	description = "OCID of the internet-route table. This route table has an internet gateway to be used for public subnets"
  value = module.vcn.ig_route_id
}

output "nat-gateway-id" {
	value = module.vcn.nat_gateway_id
}

output "route-table-with-nat-id" {
  	description = "OCID of the nat-route table - This route table has a nat gateway to be used for private subnets. This route table also has a service gateway."
	value = module.vcn.nat_route_id
}

output "compartment-prod-name" {
	value = oci_identity_compartment.compartment-prod.name
}

output "compartment-prod-ocid" {
	value = oci_identity_compartment.compartment-prod.id
}
