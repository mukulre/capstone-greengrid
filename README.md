# GreenGrid Solar Farm Operations and Reliability Portal
Flask app in Docker on one EC2 VM. Terraform provisions, Ansible configures, GitHub Actions releases, Prometheus and Grafana monitor.

```mermaid
flowchart LR
  Dev -->|pull request| GitHub --> Actions[Test and build] --> GHCR
  Actions -->|approval gate| Runner
  subgraph AWS["AWS ap-south-1, VPC 10.20.0.0/16, public subnet"]
    Runner --> App[Portal container :80]
    GHCR --> App
    App --> Prometheus --> Grafana
    Monitor[cron health check] --> App
  end
  Monitor --> ntfy[ntfy alert]
  Admin -->|HTTP and SSH from one IP| App
  Admin --> S3[(S3 backup and Terraform state)]
```

- Tests: `python -m pytest -v`
- Records and evidence: `docs/final/` and `docs/evidence/`
- Lab limitation: permissions blocked CloudWatch Logs, SNS and ECR, so open-source monitoring, ntfy and GHCR replace them. No VM IAM role or OIDC role is in place.
