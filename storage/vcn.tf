resource "oci_core_vcn" "main" {
  compartment_id = oci_identity_compartment.main.id
  display_name   = "VCN Storage"
  cidr_blocks    = [var.vcn_cidr_block]
}

resource "oci_core_default_security_list" "main" {
  manage_default_resource_id = oci_core_vcn.main.default_security_list_id
}

resource "oci_core_security_list" "main" {
  compartment_id = oci_identity_compartment.main.id
  vcn_id         = oci_core_vcn.main.id
  display_name   = "OCI File Storage Rules"

  ingress_security_rules {
    protocol    = "6"
    source      = var.src_cidr_block
    stateless   = false
    description = "tcp-rpcbind"
    tcp_options {
      min = 111
      max = 111
    }
  }

  ingress_security_rules {
    protocol    = "6"
    source      = var.src_cidr_block
    stateless   = false
    description = "tcp-nfs"
    tcp_options {
      min = 2048
      max = 2050
    }
  }

  ingress_security_rules {
    protocol    = "17"
    source      = var.src_cidr_block
    stateless   = false
    description = "udp-rpcbind"
    udp_options {
      min = 111
      max = 111
    }
  }

  ingress_security_rules {
    protocol    = "17"
    source      = var.src_cidr_block
    stateless   = false
    description = "udp-mount"
    udp_options {
      min = 2048
      max = 2048
    }
  }
}

resource "oci_core_subnet" "main" {
  compartment_id             = oci_identity_compartment.main.id
  vcn_id                     = oci_core_vcn.main.id
  display_name               = "mount-targets"
  cidr_block                 = var.vcn_cidr_block
  prohibit_public_ip_on_vnic = true

  security_list_ids = [oci_core_security_list.main.id]
}

resource "oci_core_drg_attachment" "main" {
  drg_id = local.net["drg_id"]

  network_details {
    type = "VCN"
    id   = oci_core_vcn.main.id
  }
}

resource "oci_core_default_route_table" "main" {
  manage_default_resource_id = oci_core_vcn.main.default_route_table_id

  route_rules {
    destination       = var.src_cidr_block
    destination_type  = "CIDR_BLOCK"
    network_entity_id = local.net["drg_id"]
  }

  depends_on = [
    oci_core_drg_attachment.main
  ]
}
