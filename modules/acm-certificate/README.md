# acm-certificate terraform module

The module handles the complexity of creating and managing public SSL/TLS certificates for your AWS based websites and applications. Currently, it supports one domain name and uses aws_route53_record for domain validation.

<!-- BEGIN_TF_DOCS -->
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_aws_route53_zone_id"></a> [aws\_route53\_zone\_id](#input\_aws\_route53\_zone\_id) | n/a | `string` | n/a | yes |
| <a name="input_caa_issuers"></a> [caa\_issuers](#input\_caa\_issuers) | List of CA Authorized to issue certificates | `set(string)` | <pre>[<br>  "amazon.com"<br>]</pre> | no |
| <a name="input_caa_issuers_wild"></a> [caa\_issuers\_wild](#input\_caa\_issuers\_wild) | List of CA Authorized to issue wild certificates (do not use with HTTP validation) | `set(string)` | <pre>[<br>  ";"<br>]</pre> | no |
| <a name="input_domain_name"></a> [domain\_name](#input\_domain\_name) | n/a | `string` | n/a | yes |
| <a name="input_domain_zone"></a> [domain\_zone](#input\_domain\_zone) | n/a | `string` | n/a | yes |
| <a name="input_environment"></a> [environment](#input\_environment) | n/a | `string` | n/a | yes |
| <a name="input_wildcard"></a> [wildcard](#input\_wildcard) | n/a | `bool` | `false` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_cert_arn"></a> [cert\_arn](#output\_cert\_arn) | n/a |
<!-- END_TF_DOCS -->
