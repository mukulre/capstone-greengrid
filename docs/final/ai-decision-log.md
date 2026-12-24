# AI decision log (assistant: Claude; synthetic or sanitised data only)
| # | Recommendation | Evidence | Decision | Approver / time |
|---|---|---|---|---|
| 1 | Use CloudWatch, SNS and ECR | Terraform apply: access denied | Rejected: replaced by Prometheus, ntfy, GHCR | |
| 2 | Change disk gp3 to gp2 to fix launch failure | Launch still failed: Unsupported | Rejected: reverted | |
| 3 | Limit subnet to standard zones | Instance then launched | Accepted | |
| 4 | INC-001: | | | |
| 5 | INC-001: | | | |

Prompt for INC-001: "Summarise these sanitised logs, classify the incident, list likely causes with the supporting lines, recommend remediation and draft a runbook. State what the evidence cannot show."
