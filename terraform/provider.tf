terraform {

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }

    google-beta = {
      source  = "hashicorp/google-beta"
      version = "~> 7.0"
    }

    external = {
      source  = "hashicorp/external"
      version = "~> 2.3"
    }
  }
  
  # backend "gcs" {
  #   bucket = "your-tfstate-bucket"   # <-- change me
  #   prefix = "website/prod"
  # }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

provider "google-beta" {
  project = var.project_id
  region  = var.region
}
