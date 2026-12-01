terraform {
  required_providers {
    hcloud = {
      source  = "hetznercloud/hcloud"
      version = "~> 1.45"
    }
  }

  backend "s3" {
    bucket = "j2b6t8m3yquok6vpwbov"
    key    = "terraform.tfstate"

    # Per usare bucket non AWS
    skip_credentials_validation = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    # NB: settare endpoint e credenziali dalle variabili d'ambiente
  }
}

# =================================

variable "hetzner_token" {
  sensitive = true
}

# =================================

provider "hcloud" {
  token = var.hetzner_token
}
