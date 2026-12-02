variable "github_owner" {
  description = "GitHub account or organization that will own the repository."
  type        = string
  default     = "rajasekarr6891-git"
}

variable "repository_name" {
  description = "Name of the repository to create."
  type        = string
  default     = "terraform-learning"
}

variable "repository_description" {
  description = "Description shown on GitHub."
  type        = string
  default     = "A hands-on workspace for learning Terraform with GitHub."
}

variable "repository_visibility" {
  description = "Repository visibility: private, public, or internal."
  type        = string
  default     = "private"

  validation {
    condition     = contains(["private", "public", "internal"], var.repository_visibility)
    error_message = "Choose private, public, or internal."
  }
}
