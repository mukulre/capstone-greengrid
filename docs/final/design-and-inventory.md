# Design, network and inventory (simplified CMDB)
| Item | Value | Resource ID | Owner |
|---|---|---|---|
| VPC | 10.20.0.0/16 | | |
| Subnet (public) | 10.20.1.0/24 | | |
| Internet gateway and route 0.0.0.0/0 | gg-p24-igw | | |
| Security group | TCP 22 and 80 from admin /32 | | |
| EC2 | t3.small, Ubuntu 24.04, 10 GB gp3 encrypted | | |
| S3 artifacts | versioned, encrypted, private | | |
| S3 state bucket (manual bootstrap) | versioned, locked | | |

Naming: gg-<team>-<resource>. Tags: Project, Team, Environment, ManagedBy.

| AWS | Azure equivalent |
|---|---|
| VPC, Security Group | VNet, NSG |
| EC2, EBS | Virtual Machine, Managed Disk |
| S3 | Blob Storage |
| IAM role | Managed identity |
| CloudWatch, SNS | Azure Monitor, Action Groups |

SLI: successful health checks / all health checks. SLO: 99.5% over 30 days. Error budget: 216 minutes; if spent, pause feature releases.

Risks: single VM and AZ, HTTP only, self-hosted runner on a public repo, monitoring on the same VM as the app (it fails with the VM), no VM IAM role.
