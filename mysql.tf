resource "yandex_mdb_mysql_cluster" "main" {
  name                = "hw154-mysql"
  environment         = "PRESTABLE"
  network_id          = yandex_vpc_network.lab.id
  security_group_ids  = [yandex_vpc_security_group.mysql.id]
  version             = "8.0"
  deletion_protection = true

  resources {
    resource_preset_id = "s2.micro"
    disk_type_id       = "network-ssd"
    disk_size          = 20
  }

  backup_window_start {
    hours   = 23
    minutes = 59
  }

  maintenance_window {
    type = "ANYTIME"
  }

  host {
    zone             = "ru-central1-a"
    subnet_id        = yandex_vpc_subnet.private["a"].id
    assign_public_ip = false
  }

  host {
    zone             = "ru-central1-e"
    subnet_id        = yandex_vpc_subnet.private["e"].id
    assign_public_ip = false
  }
}

resource "yandex_mdb_mysql_database" "netology_db" {
  cluster_id = yandex_mdb_mysql_cluster.main.id
  name       = "netology_db"
}

resource "yandex_mdb_mysql_user" "netology_user" {
  cluster_id = yandex_mdb_mysql_cluster.main.id
  name       = "netology_user"
  password   = var.mysql_password

  permission {
    database_name = yandex_mdb_mysql_database.netology_db.name
    roles         = ["ALL"]
  }
}