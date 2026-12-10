output "vcn_id" {
	value = module.vcn.vcn_id
}

output "route_table_id" {
	description = "OCID of the internet route table. This route table has an internet gateway to be used for public subnets"
  value = module.vcn.ig_route_id
}

output "nat_gateway_id" {
  value = module.vcn.nat_gateway_id
}

output "route_table_with_nat_id" {
  description = "OCID of the nat route table. This route table has a nat gateway to be used for private subnets. This route table also has a service gateway."
  value = module.vcn.nat_route_id
}

output "compartment_dev_name" {
	value = oci_identity_compartment.compartment_dev.name
}

output "compartment_dev_ocid" {
	value = oci_identity_compartment.compartment_dev.id
}

output "availability_domain" {
  value = data.oci_identity_availability_domains.ads.availability_domains[0].name
}

output "public_subnet_id" {
  value = oci_core_subnet.public.id
}

output "public_security_list" {
  value = oci_core_security_list.public.id
}
