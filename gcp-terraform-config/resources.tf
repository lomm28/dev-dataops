resource "random_id" "bucket_prefix" {
  byte_length = 8
}

resource "google_project_service" "compute_api" {
	project = local.project_id
	service = "compute.googleapis.com"
	disable_on_destroy = false
}

resource "google_storage_bucket" "static" {
    name                        = "${random_id.bucket_prefix.hex}-data-engineering"
    location                    = "EU"
	storage_class               = "COLDLINE"
    force_destroy               = true
	uniform_bucket_level_access = true
}

resource "google_bigquery_dataset" "default" {
    dataset_id                  = "data_engineering_dataset_1"
    friendly_name               = "Data-engineering dataset"
    description                 = "This is data engineering dataset"
    location                    = "EU"
    default_table_expiration_ms = 3600000

    labels = {
        env = "default"
    }
}

resource "google_compute_instance" "default" {
	name         = "data-engineering-vm"
	machine_type = "n1-standard-1"
	zone         = "us-central1-a"

	boot_disk {
		initialize_params {
      		image = "ubuntu-minimal-2210-kinetic-amd64-v20230126"
    	}
  	}

	network_interface {
    	network = "default"
    	access_config {}
  	}
}