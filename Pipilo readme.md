Pipilo is the AWS infrastructure and application platform for the project.

The repository is structured so that infrastructure and application components remain separated, with infrastructure managed through Terraform and deployed independently from the application layers.

## Repository layout

- `infra/` -> Terraform infrastructure
- `panel/` -> application layer
- `php-api/` -> application layer
- `website/` -> application layer

## Infrastructure overview

The infrastructure is managed as Terraform modules with environment-specific values stored only in `tfvars` files.

### Environments

- `dev` -> development
- `prod` -> production
- `dr` -> disaster recovery

### Branch mapping

GitLab branches map to environments as follows:

- `dev` branch -> `dev` environment
- `main` branch -> `prod` environment
- `dr` branch -> `dr` environment

### Regions

- Primary region: Ireland
- DR region: London

### DR design

DR uses a **pilot light** model with Route 53 health-check failover.

A Lambda function running in the primary region performs a monthly synthetic DR test by:
1. switching DNS to the DR target
2. verifying endpoint response
3. reverting the DNS change

## State management

Terraform starts with **local state**.

A commented remote backend block is kept in place for future migration to remote state.

## Environment configuration

All environment-specific values are stored in:

- `infra/environments/dev/terraform.tfvars`
- `infra/environments/prod/terraform.tfvars`
- `infra/environments/dr/terraform.tfvars`

No sensitive values should be committed to the repository.

## Applying infrastructure

From the `infra/` directory:

Replace `dev` with `prod` or `dr` as needed.

## Goals

- keep infrastructure simple and modular
- maintain separation between infrastructure and application code
- keep all environment-specific values in tfvars
- support DR failover with minimal operational complexity
- allow GitLab CI/CD to deploy infra separately from application layers
