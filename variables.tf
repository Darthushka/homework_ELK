variable "zone" {
  description = "Зона доступности"
  default     = "ru-central1-a"
}

variable "folder_id" {
  description = "ID папки (folder) в Yandex Cloud"
  default     = "b1g4p5ffvtk825eubre7"
}

variable "subnet_id" {
  description = "ID подсети, куда будут созданы ВМ и ALB"
  default     = "e9bioo9496pgicmdhe4o"
}

variable "network_id" {
  description = "ID сети (VPC), где будет размещён ALB (начинается на enp...)"
  default     = "enpkf231fl8m0a5rntqb"
}

variable "ssh_public_key" {
  description = "Публичный SSH‑ключ для доступа к ВМ"
  type        = string
}

variable "yandex_token" {
  description = "IAM-токен для доступа к Yandex Cloud"
  type        = string
}
