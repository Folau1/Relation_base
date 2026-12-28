resource "yandex_kubernetes_cluster" "main" {
  name                = "hw154-k8s"
  network_id          = yandex_vpc_network.lab.id
  cluster_ipv4_ranges = ["10.96.0.0/16"]
  service_ipv4_range  = "10.112.0.0/16"

  master {
    public_ip          = true
    security_group_ids = [yandex_vpc_security_group.k8s.id]

    regional {
      region = "ru-central1"

      location {
        zone      = "ru-central1-a"
        subnet_id = yandex_vpc_subnet.public["a"].id
      }

      location {
        zone      = "ru-central1-d"
        subnet_id = yandex_vpc_subnet.public["d"].id
      }

      location {
        zone      = "ru-central1-e"
        subnet_id = yandex_vpc_subnet.public["e"].id
      }
    }
  }

  service_account_id      = yandex_iam_service_account.k8s.id
  node_service_account_id = yandex_iam_service_account.k8s.id

  release_channel = "STABLE"

  kms_provider {
    key_id = yandex_kms_symmetric_key.k8s_key.id
  }

  depends_on = [
    yandex_resourcemanager_folder_iam_member.k8s_roles
  ]
}