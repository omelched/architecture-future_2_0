variable "cpu" {
  description = "Кол-во ядер"
  type        = number
}

variable "memory" {
  description = "Память в GB"
  type        = number
}

variable "disk_size" {
  description = "Размер диска в GB"
  type        = number
}

variable "subnet_id" {
  description = "ID подсети"
  type        = string
}

variable "ssh_key" {
  description = "SSH ключ"
  type        = string
}
