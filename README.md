# Pipilo Infrastructure

This folder contains the Terraform infrastructure for **Pipilo**.

## Overview

Pipilo uses a simplified Terraform structure with modules for resource separation and environment-specific configuration stored only in `tfvars` files.

The infrastructure is split into three environments:

- `dev` -> development environment
- `prod` -> production environment
- `dr` -> disaster recovery environment

## Branch mapping

GitLab branches map to environments as follows:

- `dev` branch deploys the `dev` environment
- `main` branch deploys the `prod` environment
- `dr` branch deploys the `dr` environment

## State management

Terraform uses **local state** initially.

A commented-out remote backend configuration is kept in `backend.tf` for future use when remote state is introduced.

## Environment files

Environment-specific values are stored in:

- `environments/dev/terraform.tfvars`
- `environments/prod/terraform.tfvars`
- `environments/dr/terraform.tfvars`

These files contain all environment-specific values, including:
- AWS region
- tags
- VPC CIDR blocks
- subnet CIDRs
- availability zones
- placeholder remote state values

## How to run Terraform for `dev`

## DR design

The DR environment is deployed in London and follows a **pilot light** model.

It includes scaled-down resources and is intended to be activated through Route 53 failover when needed.

## Monthly DR testing

A Lambda function running in the primary region performs a monthly synthetic test of the DR setup by:

1. Switching DNS to the DR target
2. Verifying endpoint response
3. Reverting the DNS change after validation

## Notes
terraform -chdir="D:\Terraform\Pipilo\infra" plan -var-file="D:\Terraform\Pipilo\infra\environments\prod\terraform.tfvars"