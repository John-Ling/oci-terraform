provider "oci" {
  auth = "SecurityToken" 
	region = var.region
  config_file_profile = "PROD"
}
