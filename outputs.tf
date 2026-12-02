output "repository_url" {
  description = "URL of the repository managed by this Terraform configuration."
  value       = github_repository.learning.html_url
}

output "repository_ssh_url" {
  description = "SSH clone URL of the repository managed by this Terraform configuration."
  value       = github_repository.learning.ssh_clone_url
}
