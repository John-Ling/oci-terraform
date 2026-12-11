module "platfom" {
	source = "../../modules"
}

resource "oci_identity_compartment" "compartment-prod" {
	compartment_id = var.tenancy_id
	description = "Production environment for services"
	name = "compartment-prod"
}

data "oci_identity_availability_domains" "ads" {
  compartment_id = var.tenancy_id
}

resource "oci_core_instance" "instance_a" {
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[0].name
  compartment_id = var.compartment_id
  shape = var.instance_shape
  shape_config {
    ocpus = "1"
    memory_in_gbs = "8"
  }

  source_details {
    source_id = var.source_id
    source_type = "image"
    boot_volume_size_in_gbs = 50
  }

  display_name = "sg-prod-a"
  create_vnic_details {
    assign_public_ip = true 
    subnet_id = oci_core_subnet.public.id
  }

  metadata = {
    ssh_authorized_keys = file(var.ssh_path)
  }
  
  preserve_boot_volume = false
}
