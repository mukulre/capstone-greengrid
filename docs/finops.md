# FinOps (estimates: confirm in AWS Pricing Calculator)
| Resource | Est. monthly USD | Utilisation | Recommendation | Approval |
|---|---|---|---|---|
| EC2 t3.micro | ~8 | from CloudWatch | keep; stop outside lab hours | |
| Public IPv4 | ~3.65 | 1 address | release at cleanup | |
| EBS 10 GB gp3 | ~1 | df -h | keep | |
| S3, ECR | <1 | size | expire old images | |
| CloudWatch, SNS | 0 to 3 | log volume | 7-day retention | |

Cleanup (after approval): `terraform destroy`, then delete the state bucket, then check EC2, EBS, Elastic IPs and log groups.
