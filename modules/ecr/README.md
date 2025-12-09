# Amazon ECR Module

## Description 

Module will create multiple ECR repositories under given organization:
`organization/repository:version`
Organization name is combination of environment-name

## Example:

```
module "ecr" {
  source = "../../../modules/aws/ecr"

  environment  = "playground"
  name         = "my-app"
  repositories = ["repo1", "repo2"]
}
```

## Providers

| Name | Version |
|------|---------|
| aws | n/a |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| environment | Environment name | `string` | n/a | yes |
| name | Application name | `string` | n/a | yes |
| repositories | List of repositories that will be created under org name | `list(string)` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| ecr\_organisation\_name | Returns organisation part of repository name (org/repo:version) |
| ecr\_repositories\_as\_env\_vars | Returns map containing environment variables for codebuild with repositories URLs |