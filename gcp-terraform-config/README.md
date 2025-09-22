# terraform init

```bash
(base) dmytro_danko@ws-cp4499:~/projects/gcp-terraform/gcp$ terraform init
Initializing the backend...
Do you want to copy existing state to the new backend?
  Pre-existing state was found while migrating the previous "local" backend to the
  newly configured "gcs" backend. No existing state was found in the newly
  configured "gcs" backend. Do you want to copy this state to the new "gcs"
  backend? Enter "yes" to copy and "no" to start with an empty state.

  Enter a value: no


Successfully configured the backend "gcs"! Terraform will automatically
use this backend unless the backend configuration changes.
Initializing provider plugins...
- Reusing previous version of hashicorp/google from the dependency lock file
- Reusing previous version of hashicorp/random from the dependency lock file
- Using previously-installed hashicorp/google v7.3.0
- Using previously-installed hashicorp/random v3.7.2

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.
```

# terraform plan

```bash
(base) dmytro_danko@ws-cp4499:~/projects/gcp-terraform/gcp$ terraform plan

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # google_bigquery_dataset.default will be created
  + resource "google_bigquery_dataset" "default" {
      + creation_time               = (known after apply)
      + dataset_id                  = "data_engineering_dataset_1"
      + default_collation           = (known after apply)
      + default_table_expiration_ms = 3600000
      + delete_contents_on_destroy  = false
      + description                 = "This is data engineering dataset"
      + effective_labels            = {
          + "env"                        = "default"
          + "goog-terraform-provisioned" = "true"
        }
      + etag                        = (known after apply)
      + friendly_name               = "Data-engineering dataset"
      + id                          = (known after apply)
      + is_case_insensitive         = (known after apply)
      + labels                      = {
          + "env" = "default"
        }
      + last_modified_time          = (known after apply)
      + location                    = "EU"
      + max_time_travel_hours       = (known after apply)
      + project                     = "uku-data-engineering-d1"
      + self_link                   = (known after apply)
      + storage_billing_model       = (known after apply)
      + terraform_labels            = {
          + "env"                        = "default"
          + "goog-terraform-provisioned" = "true"
        }

      + access (known after apply)
    }

  # google_compute_instance.default will be created
  + resource "google_compute_instance" "default" {
      + can_ip_forward       = false
      + cpu_platform         = (known after apply)
      + creation_timestamp   = (known after apply)
      + current_status       = (known after apply)
      + deletion_protection  = false
      + effective_labels     = {
          + "goog-terraform-provisioned" = "true"
        }
      + id                   = (known after apply)
      + instance_id          = (known after apply)
      + label_fingerprint    = (known after apply)
      + machine_type         = "n1-standard-1"
      + metadata_fingerprint = (known after apply)
      + min_cpu_platform     = (known after apply)
      + name                 = "data-engineering-vm"
      + project              = "uku-data-engineering-d1"
      + self_link            = (known after apply)
      + tags_fingerprint     = (known after apply)
      + terraform_labels     = {
          + "goog-terraform-provisioned" = "true"
        }
      + zone                 = "us-central1-a"

      + boot_disk {
          + auto_delete                = true
          + device_name                = (known after apply)
          + disk_encryption_key_sha256 = (known after apply)
          + guest_os_features          = (known after apply)
          + kms_key_self_link          = (known after apply)
          + mode                       = "READ_WRITE"
          + source                     = (known after apply)

          + initialize_params {
              + architecture           = (known after apply)
              + image                  = "ubuntu-minimal-2210-kinetic-amd64-v20230126"
              + labels                 = (known after apply)
              + provisioned_iops       = (known after apply)
              + provisioned_throughput = (known after apply)
              + resource_policies      = (known after apply)
              + size                   = (known after apply)
              + snapshot               = (known after apply)
              + type                   = (known after apply)
            }
        }

      + confidential_instance_config (known after apply)

      + guest_accelerator (known after apply)

      + network_interface {
          + internal_ipv6_prefix_length = (known after apply)
          + ipv6_access_type            = (known after apply)
          + ipv6_address                = (known after apply)
          + name                        = (known after apply)
          + network                     = "default"
          + network_attachment          = (known after apply)
          + network_ip                  = (known after apply)
          + stack_type                  = (known after apply)
          + subnetwork                  = (known after apply)
          + subnetwork_project          = (known after apply)

          + access_config {
              + nat_ip       = (known after apply)
              + network_tier = (known after apply)
            }
        }

      + reservation_affinity (known after apply)

      + scheduling (known after apply)
    }

  # google_project_service.compute_api will be created
  + resource "google_project_service" "compute_api" {
      + disable_on_destroy = false
      + id                 = (known after apply)
      + project            = "uku-data-engineering-d1"
      + service            = "compute.googleapis.com"
    }

  # google_storage_bucket.static will be created
  + resource "google_storage_bucket" "static" {
      + effective_labels            = {
          + "goog-terraform-provisioned" = "true"
        }
      + force_destroy               = true
      + id                          = (known after apply)
      + location                    = "EU"
      + name                        = (known after apply)
      + project                     = (known after apply)
      + project_number              = (known after apply)
      + public_access_prevention    = (known after apply)
      + rpo                         = (known after apply)
      + self_link                   = (known after apply)
      + storage_class               = "COLDLINE"
      + terraform_labels            = {
          + "goog-terraform-provisioned" = "true"
        }
      + time_created                = (known after apply)
      + uniform_bucket_level_access = true
      + updated                     = (known after apply)
      + url                         = (known after apply)

      + soft_delete_policy (known after apply)

      + versioning (known after apply)

      + website (known after apply)
    }

  # random_id.bucket_prefix will be created
  + resource "random_id" "bucket_prefix" {
      + b64_std     = (known after apply)
      + b64_url     = (known after apply)
      + byte_length = 8
      + dec         = (known after apply)
      + hex         = (known after apply)
      + id          = (known after apply)
    }

Plan: 5 to add, 0 to change, 0 to destroy.
```

# terraform apply

```bash
(base) dmytro_danko@ws-cp4499:~/projects/gcp-terraform/gcp$ terraform apply

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # google_bigquery_dataset.default will be created
  + resource "google_bigquery_dataset" "default" {
      + creation_time               = (known after apply)
      + dataset_id                  = "data_engineering_dataset_1"
      + default_collation           = (known after apply)
      + default_table_expiration_ms = 3600000
      + delete_contents_on_destroy  = false
      + description                 = "This is data engineering dataset"
      + effective_labels            = {
          + "env"                        = "default"
          + "goog-terraform-provisioned" = "true"
        }
      + etag                        = (known after apply)
      + friendly_name               = "Data-engineering dataset"
      + id                          = (known after apply)
      + is_case_insensitive         = (known after apply)
      + labels                      = {
          + "env" = "default"
        }
      + last_modified_time          = (known after apply)
      + location                    = "EU"
      + max_time_travel_hours       = (known after apply)
      + project                     = "uku-data-engineering-d1"
      + self_link                   = (known after apply)
      + storage_billing_model       = (known after apply)
      + terraform_labels            = {
          + "env"                        = "default"
          + "goog-terraform-provisioned" = "true"
        }

      + access (known after apply)
    }

  # google_compute_instance.default will be created
  + resource "google_compute_instance" "default" {
      + can_ip_forward       = false
      + cpu_platform         = (known after apply)
      + creation_timestamp   = (known after apply)
      + current_status       = (known after apply)
      + deletion_protection  = false
      + effective_labels     = {
          + "goog-terraform-provisioned" = "true"
        }
      + id                   = (known after apply)
      + instance_id          = (known after apply)
      + label_fingerprint    = (known after apply)
      + machine_type         = "n1-standard-1"
      + metadata_fingerprint = (known after apply)
      + min_cpu_platform     = (known after apply)
      + name                 = "data-engineering-vm"
      + project              = "uku-data-engineering-d1"
      + self_link            = (known after apply)
      + tags_fingerprint     = (known after apply)
      + terraform_labels     = {
          + "goog-terraform-provisioned" = "true"
        }
      + zone                 = "us-central1-a"

      + boot_disk {
          + auto_delete                = true
          + device_name                = (known after apply)
          + disk_encryption_key_sha256 = (known after apply)
          + guest_os_features          = (known after apply)
          + kms_key_self_link          = (known after apply)
          + mode                       = "READ_WRITE"
          + source                     = (known after apply)

          + initialize_params {
              + architecture           = (known after apply)
              + image                  = "ubuntu-minimal-2210-kinetic-amd64-v20230126"
              + labels                 = (known after apply)
              + provisioned_iops       = (known after apply)
              + provisioned_throughput = (known after apply)
              + resource_policies      = (known after apply)
              + size                   = (known after apply)
              + snapshot               = (known after apply)
              + type                   = (known after apply)
            }
        }

      + confidential_instance_config (known after apply)

      + guest_accelerator (known after apply)

      + network_interface {
          + internal_ipv6_prefix_length = (known after apply)
          + ipv6_access_type            = (known after apply)
          + ipv6_address                = (known after apply)
          + name                        = (known after apply)
          + network                     = "default"
          + network_attachment          = (known after apply)
          + network_ip                  = (known after apply)
          + stack_type                  = (known after apply)
          + subnetwork                  = (known after apply)
          + subnetwork_project          = (known after apply)

          + access_config {
              + nat_ip       = (known after apply)
              + network_tier = (known after apply)
            }
        }

      + reservation_affinity (known after apply)

      + scheduling (known after apply)
    }

  # google_project_service.compute_api will be created
  + resource "google_project_service" "compute_api" {
      + disable_on_destroy = false
      + id                 = (known after apply)
      + project            = "uku-data-engineering-d1"
      + service            = "compute.googleapis.com"
    }

  # google_storage_bucket.static will be created
  + resource "google_storage_bucket" "static" {
      + effective_labels            = {
          + "goog-terraform-provisioned" = "true"
        }
      + force_destroy               = true
      + id                          = (known after apply)
      + location                    = "EU"
      + name                        = (known after apply)
      + project                     = (known after apply)
      + project_number              = (known after apply)
      + public_access_prevention    = (known after apply)
      + rpo                         = (known after apply)
      + self_link                   = (known after apply)
      + storage_class               = "COLDLINE"
      + terraform_labels            = {
          + "goog-terraform-provisioned" = "true"
        }
      + time_created                = (known after apply)
      + uniform_bucket_level_access = true
      + updated                     = (known after apply)
      + url                         = (known after apply)

      + soft_delete_policy (known after apply)

      + versioning (known after apply)

      + website (known after apply)
    }

  # random_id.bucket_prefix will be created
  + resource "random_id" "bucket_prefix" {
      + b64_std     = (known after apply)
      + b64_url     = (known after apply)
      + byte_length = 8
      + dec         = (known after apply)
      + hex         = (known after apply)
      + id          = (known after apply)
    }

Plan: 5 to add, 0 to change, 0 to destroy.

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes

random_id.bucket_prefix: Creating...
random_id.bucket_prefix: Creation complete after 0s [id=M9gC0Vjsp2s]
google_project_service.compute_api: Creating...
google_bigquery_dataset.default: Creating...
google_storage_bucket.static: Creating...
google_compute_instance.default: Creating...
google_bigquery_dataset.default: Creation complete after 1s [id=projects/uku-data-engineering-d1/datasets/data_engineering_dataset_1]
google_storage_bucket.static: Creation complete after 3s [id=33d802d158eca76b-data-engineering]
google_project_service.compute_api: Creation complete after 4s [id=uku-data-engineering-d1/compute.googleapis.com]
google_compute_instance.default: Still creating... [00m10s elapsed]
google_compute_instance.default: Still creating... [00m21s elapsed]
google_compute_instance.default: Still creating... [00m31s elapsed]
google_compute_instance.default: Creation complete after 34s [id=projects/uku-data-engineering-d1/zones/us-central1-a/instances/data-engineering-vm]

Apply complete! Resources: 5 added, 0 changed, 0 destroyed.
```

# terraform destroy

```bash
(base) dmytro_danko@ws-cp4499:~/projects/gcp-terraform/gcp$ terraform destroy
random_id.bucket_prefix: Refreshing state... [id=M9gC0Vjsp2s]
google_project_service.compute_api: Refreshing state... [id=uku-data-engineering-d1/compute.googleapis.com]
google_storage_bucket.static: Refreshing state... [id=33d802d158eca76b-data-engineering]
google_compute_instance.default: Refreshing state... [id=projects/uku-data-engineering-d1/zones/us-central1-a/instances/data-engineering-vm]
google_bigquery_dataset.default: Refreshing state... [id=projects/uku-data-engineering-d1/datasets/data_engineering_dataset_1]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  - destroy

Terraform will perform the following actions:

  # google_bigquery_dataset.default will be destroyed
  - resource "google_bigquery_dataset" "default" {
      - creation_time                   = 1758300691183 -> null
      - dataset_id                      = "data_engineering_dataset_1" -> null
      - default_partition_expiration_ms = 0 -> null
      - default_table_expiration_ms     = 3600000 -> null
      - delete_contents_on_destroy      = false -> null
      - description                     = "This is data engineering dataset" -> null
      - effective_labels                = {
          - "env"                        = "default"
          - "goog-terraform-provisioned" = "true"
        } -> null
      - etag                            = "UcEoxpoYzi9SLvQDP0yDTw==" -> null
      - friendly_name                   = "Data-engineering dataset" -> null
      - id                              = "projects/uku-data-engineering-d1/datasets/data_engineering_dataset_1" -> null
      - is_case_insensitive             = false -> null
      - labels                          = {
          - "env" = "default"
        } -> null
      - last_modified_time              = 1758300691183 -> null
      - location                        = "EU" -> null
      - max_time_travel_hours           = "168" -> null
      - project                         = "uku-data-engineering-d1" -> null
      - resource_tags                   = {} -> null
      - self_link                       = "https://bigquery.googleapis.com/bigquery/v2/projects/uku-data-engineering-d1/datasets/data_engineering_dataset_1" -> null
      - terraform_labels                = {
          - "env"                        = "default"
          - "goog-terraform-provisioned" = "true"
        } -> null
        # (2 unchanged attributes hidden)

      - access {
          - role           = "OWNER" -> null
          - user_by_email  = "brandnewgarage@gmail.com" -> null
            # (4 unchanged attributes hidden)
        }
      - access {
          - role           = "OWNER" -> null
          - special_group  = "projectOwners" -> null
            # (4 unchanged attributes hidden)
        }
      - access {
          - role           = "READER" -> null
          - special_group  = "projectReaders" -> null
            # (4 unchanged attributes hidden)
        }
      - access {
          - role           = "WRITER" -> null
          - special_group  = "projectWriters" -> null
            # (4 unchanged attributes hidden)
        }
    }

  # google_compute_instance.default will be destroyed
  - resource "google_compute_instance" "default" {
      - can_ip_forward             = false -> null
      - cpu_platform               = "Intel Haswell" -> null
      - creation_timestamp         = "2025-09-19T09:51:33.401-07:00" -> null
      - current_status             = "RUNNING" -> null
      - deletion_protection        = false -> null
      - effective_labels           = {
          - "goog-terraform-provisioned" = "true"
        } -> null
      - enable_display             = false -> null
      - id                         = "projects/uku-data-engineering-d1/zones/us-central1-a/instances/data-engineering-vm" -> null
      - instance_id                = "6810163674458633466" -> null
      - label_fingerprint          = "vezUS-42LLM=" -> null
      - labels                     = {} -> null
      - machine_type               = "n1-standard-1" -> null
      - metadata                   = {} -> null
      - metadata_fingerprint       = "RsX1ofMMWUw=" -> null
      - name                       = "data-engineering-vm" -> null
      - project                    = "uku-data-engineering-d1" -> null
      - resource_policies          = [] -> null
      - self_link                  = "https://www.googleapis.com/compute/v1/projects/uku-data-engineering-d1/zones/us-central1-a/instances/data-engineering-vm" -> null
      - tags                       = [] -> null
      - tags_fingerprint           = "42WmSpB8rSM=" -> null
      - terraform_labels           = {
          - "goog-terraform-provisioned" = "true"
        } -> null
      - zone                       = "us-central1-a" -> null
        # (4 unchanged attributes hidden)

      - boot_disk {
          - auto_delete                     = true -> null
          - device_name                     = "persistent-disk-0" -> null
          - force_attach                    = false -> null
          - guest_os_features               = [
              - "VIRTIO_SCSI_MULTIQUEUE",
              - "SEV_CAPABLE",
              - "UEFI_COMPATIBLE",
              - "GVNIC",
            ] -> null
          - mode                            = "READ_WRITE" -> null
          - source                          = "https://www.googleapis.com/compute/v1/projects/uku-data-engineering-d1/zones/us-central1-a/disks/data-engineering-vm" -> null
            # (6 unchanged attributes hidden)

          - initialize_params {
              - architecture                = "X86_64" -> null
              - enable_confidential_compute = false -> null
              - image                       = "https://www.googleapis.com/compute/v1/projects/ubuntu-os-cloud/global/images/ubuntu-minimal-2210-kinetic-amd64-v20230126" -> null
              - labels                      = {} -> null
              - provisioned_iops            = 0 -> null
              - provisioned_throughput      = 0 -> null
              - resource_manager_tags       = {} -> null
              - resource_policies           = [] -> null
              - size                        = 10 -> null
              - type                        = "pd-standard" -> null
                # (2 unchanged attributes hidden)
            }
        }

      - network_interface {
          - internal_ipv6_prefix_length = 0 -> null
          - name                        = "nic0" -> null
          - network                     = "https://www.googleapis.com/compute/v1/projects/uku-data-engineering-d1/global/networks/default" -> null
          - network_ip                  = "10.128.0.3" -> null
          - queue_count                 = 0 -> null
          - stack_type                  = "IPV4_ONLY" -> null
          - subnetwork                  = "https://www.googleapis.com/compute/v1/projects/uku-data-engineering-d1/regions/us-central1/subnetworks/default" -> null
          - subnetwork_project          = "uku-data-engineering-d1" -> null
            # (4 unchanged attributes hidden)

          - access_config {
              - nat_ip                 = "35.224.66.244" -> null
              - network_tier           = "PREMIUM" -> null
                # (1 unchanged attribute hidden)
            }
        }

      - scheduling {
          - automatic_restart           = true -> null
          - availability_domain         = 0 -> null
          - min_node_cpus               = 0 -> null
          - on_host_maintenance         = "MIGRATE" -> null
          - preemptible                 = false -> null
          - provisioning_model          = "STANDARD" -> null
            # (2 unchanged attributes hidden)
        }

      - shielded_instance_config {
          - enable_integrity_monitoring = true -> null
          - enable_secure_boot          = false -> null
          - enable_vtpm                 = true -> null
        }
    }

  # google_project_service.compute_api will be destroyed
  - resource "google_project_service" "compute_api" {
      - disable_on_destroy = false -> null
      - id                 = "uku-data-engineering-d1/compute.googleapis.com" -> null
      - project            = "uku-data-engineering-d1" -> null
      - service            = "compute.googleapis.com" -> null
    }

  # google_storage_bucket.static will be destroyed
  - resource "google_storage_bucket" "static" {
      - default_event_based_hold    = false -> null
      - effective_labels            = {
          - "goog-terraform-provisioned" = "true"
        } -> null
      - enable_object_retention     = false -> null
      - force_destroy               = true -> null
      - id                          = "33d802d158eca76b-data-engineering" -> null
      - labels                      = {} -> null
      - location                    = "EU" -> null
      - name                        = "33d802d158eca76b-data-engineering" -> null
      - project                     = "uku-data-engineering-d1" -> null
      - project_number              = 128248163300 -> null
      - public_access_prevention    = "inherited" -> null
      - requester_pays              = false -> null
      - rpo                         = "DEFAULT" -> null
      - self_link                   = "https://www.googleapis.com/storage/v1/b/33d802d158eca76b-data-engineering" -> null
      - storage_class               = "COLDLINE" -> null
      - terraform_labels            = {
          - "goog-terraform-provisioned" = "true"
        } -> null
      - time_created                = "2025-09-19T16:51:32.352Z" -> null
      - uniform_bucket_level_access = true -> null
      - updated                     = "2025-09-19T16:51:32.352Z" -> null
      - url                         = "gs://33d802d158eca76b-data-engineering" -> null

      - hierarchical_namespace {
          - enabled = false -> null
        }

      - soft_delete_policy {
          - effective_time             = "2025-09-19T16:51:32.352Z" -> null
          - retention_duration_seconds = 604800 -> null
        }
    }

  # random_id.bucket_prefix will be destroyed
  - resource "random_id" "bucket_prefix" {
      - b64_std     = "M9gC0Vjsp2s=" -> null
      - b64_url     = "M9gC0Vjsp2s" -> null
      - byte_length = 8 -> null
      - dec         = "3735738989067151211" -> null
      - hex         = "33d802d158eca76b" -> null
      - id          = "M9gC0Vjsp2s" -> null
    }

Plan: 0 to add, 0 to change, 5 to destroy.

Do you really want to destroy all resources?
  Terraform will destroy all your managed infrastructure, as shown above.
  There is no undo. Only 'yes' will be accepted to confirm.

  Enter a value: yes

google_project_service.compute_api: Destroying... [id=uku-data-engineering-d1/compute.googleapis.com]
google_storage_bucket.static: Destroying... [id=33d802d158eca76b-data-engineering]
google_project_service.compute_api: Destruction complete after 0s
google_compute_instance.default: Destroying... [id=projects/uku-data-engineering-d1/zones/us-central1-a/instances/data-engineering-vm]
google_bigquery_dataset.default: Destroying... [id=projects/uku-data-engineering-d1/datasets/data_engineering_dataset_1]
google_bigquery_dataset.default: Destruction complete after 1s
google_storage_bucket.static: Destruction complete after 2s
random_id.bucket_prefix: Destroying... [id=M9gC0Vjsp2s]
random_id.bucket_prefix: Destruction complete after 0s
google_compute_instance.default: Still destroying... [id=projects/uku-data-engineering-d1/zones/...ntral1-a/instances/data-engineering-vm, 00m10s elapsed]
google_compute_instance.default: Still destroying... [id=projects/uku-data-engineering-d1/zones/...ntral1-a/instances/data-engineering-vm, 00m21s elapsed]
google_compute_instance.default: Still destroying... [id=projects/uku-data-engineering-d1/zones/...ntral1-a/instances/data-engineering-vm, 00m31s elapsed]
google_compute_instance.default: Still destroying... [id=projects/uku-data-engineering-d1/zones/...ntral1-a/instances/data-engineering-vm, 00m41s elapsed]
google_compute_instance.default: Still destroying... [id=projects/uku-data-engineering-d1/zones/...ntral1-a/instances/data-engineering-vm, 00m53s elapsed]
google_compute_instance.default: Destruction complete after 57s

Destroy complete! Resources: 5 destroyed.
```