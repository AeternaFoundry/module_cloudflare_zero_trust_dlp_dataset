variable "zero_trust_dlp_datasets" {
  description = <<EOT
Map of zero_trust_dlp_datasets, attributes below
Required:
    - account_id
    - name
Optional:
    - case_sensitive
    - dataset_id
    - description
    - encoding_version
    - secret
EOT

  type = map(object({
    account_id       = string
    name             = string
    case_sensitive   = optional(bool)
    dataset_id       = optional(string)
    description      = optional(string)
    encoding_version = optional(number)
    secret           = optional(bool)
  }))
}

