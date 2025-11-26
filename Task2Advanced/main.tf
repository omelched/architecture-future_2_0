terraform {
  required_version = ">= 1.5.0"

  backend "s3" {
    endpoint   = var.s3_endpoint        
    bucket     = var.s3_bucket_name
    region     = var.s3_region
    key        = var.s3_key
    access_key = var.s3_access_key
    secret_key = var.s3_secret_key

    skip_region_validation      = true
    skip_credentials_validation = true
    force_path_style            = true
  }

  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      version = ">= 0.95"
    }
  }
}

provider "yandex" {
  zone = "ru-central1-a"
}
