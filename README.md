# Terraform Azure Infrastructure with GitHub Actions

## Project Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform to provision Azure resources and automate configuration validation using GitHub Actions.
The project also uses GitHub Actions to automate Terraform formatting checks, configuration validation, repository variable and secret verification, and build artifact generation whenever changes are pushed or a pull request is created.
## Azure Infrastructure

The Terraform configuration provisions:

- **Azure Resource Group** – Container for the deployed resources.
- **Azure Storage Account** – Stores application data.
- **Azure Blob Container** – Provides private blob storage.

## Terraform Concepts

- AzureRM provider configuration
- Input variables and outputs
- Resource dependencies
- Variable validation
- Terraform formatting and validation
- Terraform state management

## GitHub Actions

The CI workflow demonstrates:

- Pull request and push triggers
- Repository variables
- Repository secrets
- Job-level environment variables
- Terraform initialization and validation
- Build artifact generation and upload

## Project Structure

```text
terraform-github-demo/
├── .github/
│   └── workflows/
│       └── ci.yml
├── versions.tf
├── provider.tf
├── variables.tf
├── terraform.tfvars
├── main.tf
├── outputs.tf
└── README.md
```

## Prerequisites

- Terraform CLI
- Azure CLI
- An active Azure subscription
- Git
- GitHub account

## Terraform Commands

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply

## Security and Dependency Management

- Dependabot monitors project dependencies.
- Checkov scans Terraform infrastructure.
- GitHub Actions validates Terraform configuration.
```
