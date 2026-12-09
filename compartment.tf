resource "oci_identity_compartment" "compartment-prod" {
	compartment_id = "ocid1.tenancy.oc1..aaaaaaaat3pw6dvc5mltjtxuutrupjezeaz5ly55fb33o3d74yo3hemycfca"
	description = "Main"
	name = "compartment-prod"
}

resource "oci_identity_compartment" "compartment-dev" {
  compartment_id = "ocid1.tenancy.oc1..aaaaaaaat3pw6dvc5mltjtxuutrupjezeaz5ly55fb33o3d74yo3hemycfca"
  description = "Dev"
  name = "compartment-dev"
}
