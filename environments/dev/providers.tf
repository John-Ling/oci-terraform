provider "oci" {
  auth = "APIKey"
  region = var.region
  user_ocid = var.user_ocid 
  tenancy_ocid = var.tenancy_id
  private_key_path = var.auth_key_path
  fingerprint = var.fingerprint
}

terraform {
	required_providers {
		oci = {
			source = "oracle/oci"
			version = ">=4.67.3"
		}
	}
	required_version = ">= 1.0.0"
}
