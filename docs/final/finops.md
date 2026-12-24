# FinOps (estimates, not billing data: confirm in AWS Pricing Calculator)
| Resource | Est. USD / month | Utilisation | Recommendation | Approval |
|---|---|---|---|---|
| EC2 t3.small | ~16 | | stop outside lab hours; review size | |
| Public IPv4 | ~3.65 | 1 | release at cleanup | |
| EBS 10 GB | ~1 | | keep | |
| S3 (two buckets) | <1 | | expire old versions | |

Cleanup after approval: remove the GitHub runner, terraform destroy, delete state bucket, delete access key, check for leftovers.
