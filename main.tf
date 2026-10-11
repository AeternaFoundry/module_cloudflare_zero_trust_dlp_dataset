resource "cloudflare_zero_trust_dlp_dataset" "zero_trust_dlp_datasets" {
  for_each = var.zero_trust_dlp_datasets

  account_id       = each.value.account_id
  name             = each.value.name
  case_sensitive   = each.value.case_sensitive
  dataset_id       = each.value.dataset_id
  description      = each.value.description
  encoding_version = each.value.encoding_version
  secret           = each.value.secret
}

