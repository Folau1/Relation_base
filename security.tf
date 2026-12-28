variable "admin_ipv4" {
  description = "Внешний IPv4 администратора без маски"
  type        = string

  validation {
    condition     = can(cidrnetmask("${var.admin_ipv4}/32"))
    error_message = "Введите один IPv4-адрес без маски."
  }
}

resource "yandex_vpc_security_group" "k8s" {
  name       = "hw154-k8s-sg"
  network_id = yandex_vpc_network.lab.id

  ingress {
    description       = "Load balancer health checks"
    protocol          = "TCP"
    from_port         = 0
    to_port           = 65535
    predefined_target = "loadbalancer_healthchecks"
  }

  ingress {
    description       = "Traffic between master and nodes"
    protocol          = "ANY"
    from_port         = 0
    to_port           = 65535
    predefined_target = "self_security_group"
  }

  ingress {
    description    = "Traffic from pods and services"
    protocol       = "ANY"
    from_port      = 0
    to_port        = 65535
    v4_cidr_blocks = ["10.96.0.0/16", "10.112.0.0/16"]
  }

  ingress {
    description    = "Node health checks"
    protocol       = "ICMP"
    v4_cidr_blocks = ["10.0.0.0/8", "172.16.0.0/12", "192.168.0.0/16"]
  }

  ingress {
    description    = "Kubernetes API HTTPS"
    protocol       = "TCP"
    port           = 443
    v4_cidr_blocks = ["${var.admin_ipv4}/32"]
  }

  ingress {
    description    = "Kubernetes API"
    protocol       = "TCP"
    port           = 6443
    v4_cidr_blocks = ["${var.admin_ipv4}/32"]
  }

  egress {
    description    = "Outgoing traffic"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "yandex_vpc_security_group" "mysql" {
  name       = "hw154-mysql-sg"
  network_id = yandex_vpc_network.lab.id

  ingress {
    description       = "MySQL access from Kubernetes nodes"
    protocol          = "TCP"
    port              = 3306
    security_group_id = yandex_vpc_security_group.k8s.id
  }

  ingress {
    description    = "MySQL access from Kubernetes pods"
    protocol       = "TCP"
    port           = 3306
    v4_cidr_blocks = ["10.96.0.0/16"]
  }
}