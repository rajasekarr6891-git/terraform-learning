terraform {
  required_version = ">= 1.5.0"

  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

provider "github" {
  owner = var.github_owner
}

resource "github_repository" "learning" {
  name        = var.repository_name
  description = var.repository_description
  visibility  = var.repository_visibility

  has_issues = true
}
