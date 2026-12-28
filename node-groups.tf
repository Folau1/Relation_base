resource "yandex_kubernetes_node_group" "workers" {
  for_each = local.public_subnets

  cluster_id = yandex_kubernetes_cluster.main.id
  name       = "hw154-workers-${each.key}"

  instance_template {
    platform_id = "standard-v3"

    network_interface {
      nat                = true
      subnet_ids         = [yandex_vpc_subnet.public[each.key].id]
      security_group_ids = [yandex_vpc_security_group.k8s.id]
    }

    resources {
      cores         = 2
      memory        = 4
      core_fraction = 20
    }

    boot_disk {
      type = "network-hdd"
      size = 20
    }
  }

  scale_policy {
    auto_scale {
      initial = 1
      min     = 1
      max     = 2
    }
  }

  allocation_policy {
    location {
      zone      = each.value.zone
      subnet_id = yandex_vpc_subnet.public[each.key].id
    }
  }
}