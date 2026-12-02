# Terraform + GitHub Learning

This workspace uses Terraform and the GitHub provider to create and manage a
private GitHub repository. The repository settings are intentionally small so
you can focus on Terraform's workflow and state.

## Prerequisites

- Terraform 1.5 or later
- Git
- GitHub CLI (`gh`), authenticated to the account that will own the repository

Check authentication with:

```powershell
gh auth status
```

The GitHub provider reads `GITHUB_TOKEN` from the process environment. In
PowerShell, set it for the current terminal without saving the token to a file:

```powershell
$env:GITHUB_TOKEN = gh auth token
```

Do not paste tokens into Terraform files, `.tfvars` files, or Git.

## Create the repository with Terraform

Run these commands from this directory:

```powershell
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

Review the plan before applying. The configuration creates the private
`terraform-learning` repository under `rajasekarr6891-git`. Change the defaults
in `variables.tf` or provide a local `terraform.tfvars` file if you want to use
a different account, repository name, description, or visibility. Local
`.tfvars` files are ignored by Git.

Terraform records the repository in a local state file. Keep that state private
and do not commit it; it can contain sensitive resource attributes. The provider
lock file (`.terraform.lock.hcl`) should be committed after `terraform init`.

## Publish this learning workspace to the new repository

After Terraform creates the repository, initialize Git in this directory and
push the Terraform files:

```powershell
git init
git add .
git commit -m "Add Terraform GitHub learning starter"
git branch -M main
git remote add origin https://github.com/rajasekarr6891-git/terraform-learning.git
git push -u origin main
```

The GitHub CLI authentication also enables Git Credential Manager to authorize
the Git push when prompted.

## Learning exercises

1. Change the repository description and visibility, then run `terraform plan`
   to see the proposed update before applying it.
2. Add a variable for another repository setting supported by the GitHub
   provider, then validate and plan your change.
3. Use `terraform state list` and `terraform output` to inspect what Terraform
   manages and the outputs it exposes.
4. Read about Terraform state backends before moving state to remote storage.
   Do not commit the local state file.

To stop managing and delete the test repository, review `terraform plan
-destroy` and run `terraform destroy` only when you are ready. This deletes the
repository and its contents from GitHub.
