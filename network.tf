resource "yandex_vpc_network" "lab" {
  name = "hw154-network"
}

locals {
  public_subnets = {
    a = {
      zone = "ru-central1-a"
      cidr = "192.168.10.0/24"
    }
    d = {
      zone = "ru-central1-d"
      cidr = "192.168.12.0/24"
    }
    e = {
      zone = "ru-central1-e"
      cidr = "192.168.13.0/24"
    }
  }

  private_subnets = {
    a = {
      zone = "ru-central1-a"
      cidr = "192.168.20.0/24"
    }
    d = {
      zone = "ru-central1-d"
      cidr = "192.168.22.0/24"
    }
    e = {
      zone = "ru-central1-e"
      cidr = "192.168.23.0/24"
    }
  }
}

resource "yandex_vpc_subnet" "public" {
  for_each = local.public_subnets

  name           = "hw154-public-${each.key}"
  zone           = each.value.zone
  network_id     = yandex_vpc_network.lab.id
  v4_cidr_blocks = [each.value.cidr]
}

resource "yandex_vpc_subnet" "private" {
  for_each = local.private_subnets

  name           = "hw154-private-${each.key}"
  zone           = each.value.zone
  network_id     = yandex_vpc_network.lab.id
  v4_cidr_blocks = [each.value.cidr]
}