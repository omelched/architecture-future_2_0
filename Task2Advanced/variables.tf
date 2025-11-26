variable "s3_endpoint" {
  type        = string
  description = "S3 ендпонит"
}

variable "s3_bucket" {
  type        = string
  description = "имя бакета"
}

variable "s3_region" {
  type        = string
  description = "регион"
}

variable "s3_key" {
  type        = string
  description = "ключ файла с состоянием"
}

variable "s3_access_key" {
  type        = string
  description = "ключ доступа S3"
  sensitive   = true
}

variable "s3_secret_key" {
  type        = string
  description = "секретный ключ S3"
  sensitive   = true
}
