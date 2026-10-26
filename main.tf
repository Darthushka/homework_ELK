terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

provider "yandex" {
  token = var.yandex_token
  folder_id ="b1g4p5ffvtk825eubre7" 
  cloud_id  ="b1grco0a35u9n363t7o1"
  zone = var.zone
}

data "yandex_compute_image" "ubuntu24" {
  family = "ubuntu-24-04-lts"
}

resource "yandex_compute_instance" "web" {
  count = 2

  name = "web-${count.index}"
  zone = "ru-central1-a"

  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu24.id
    }
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = true
  }

  
  metadata = {
    
    ssh-keys = "ubuntu:${file("./ssh-key-pub.txt")}"

    
    user-data = templatefile("${path.module}/user-data-web.sh", {
      HOSTNAME_SUFFIX = count.index
    })
  }
}


resource "yandex_alb_target_group" "web_tg" {
  name      = "web-tg"
  folder_id = var.folder_id

  dynamic "target" {
    for_each = yandex_compute_instance.web
    content {
      subnet_id  = var.subnet_id
      ip_address = target.value.network_interface.0.ip_address
    }
  }
}

resource "yandex_alb_load_balancer" "alb" {
  name       = "web-alb"
  network_id = var.network_id

  allocation_policy {
    location {
      zone_id   = var.zone
      subnet_id = var.subnet_id
    }
  }
}
