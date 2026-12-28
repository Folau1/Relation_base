resource "yandex_kms_symmetric_key" "k8s_key" {
  name              = "hw154-k8s-key"
  default_algorithm = "AES_256"
}