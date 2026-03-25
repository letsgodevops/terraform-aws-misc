# acm-certificate terraform module

The module handles the complexity of creating and managing public SSL/TLS certificates for your AWS based websites and applications. Currently, it supports one domain name and uses aws_route53_record for domain validation.

## Inputs

| Name         | Description | Type     | Default | Required |
| ------------ | ----------- | -------- | ------- | :------: |
| domain\_name | n/a         | `string` | n/a     |   yes    |
| environment  | n/a         | `string` | n/a     |   yes    |

## Outputs

| Name      | Description |
| --------- | ----------- |
| cert\_arn | n/a         |
