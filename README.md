# GreenGrid Solar Farm Operations Portal
Flask app in Docker on one EC2 VM, built with Terraform, configured with Ansible, released by GitHub Actions (OIDC), watched by CloudWatch.

```mermaid
flowchart LR
  Dev-->GitHub-->Actions
  Actions-->|OIDC, push image|ECR
  Actions-->|SSM deploy|EC2
  User-->|HTTP 80, admin IP|EC2
  subgraph VPC 10.20.0.0/16 - public subnet 10.20.1.0/24
  EC2
  end
  ECR-->EC2
  EC2-->CloudWatch-->SNS-->Email
  EC2-->S3[(S3 backups)]
```

Run locally: `pip install -r requirements-dev.txt && python -m pytest`
