data "yandex_client_config" "current" {}

resource "yandex_iam_service_account" "k8s" {
  name = "hw154-k8s-sa"
}

resource "yandex_resourcemanager_folder_iam_member" "k8s_roles" {
  for_each = toset([
    "k8s.clusters.agent",
    "vpc.publicAdmin",
    "container-registry.images.puller",
    "kms.keys.encrypterDecrypter"
  ])

  folder_id = data.yandex_client_config.current.folder_id
  role      = each.value
  member    = "serviceAccount:${yandex_iam_service_account.k8s.id}"
}