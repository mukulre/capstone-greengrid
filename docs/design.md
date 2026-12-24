# Design notes
Naming: gg-<team>-<resource>. Tags: Project, Team, Environment, ManagedBy.

| Purpose | AWS (used) | Azure equivalent |
|---|---|---|
| Network | VPC, subnet, IGW, route table | VNet, subnet, system routes |
| Firewall | Security Group | NSG |
| Compute | EC2 | Virtual Machine |
| Registry / storage | ECR / S3 | ACR / Blob Storage |
| Identity | IAM role, OIDC | Managed identity, workload identity federation |
| Monitoring / alerts | CloudWatch / SNS | Azure Monitor / Action Groups |
| Remote command | SSM Run Command | VM Run Command |

## Risks and limitations
Single VM and single AZ (no HA or DR). HTTP only. Public subnet (no NAT, to save cost). Health probe runs on the VM, so it cannot see network or security group faults. A deploy causes a few seconds of downtime. Public IP changes if the VM is stopped.

## SLI / SLO
SLI: healthy one-minute probes / total probes. SLO: 99.5% over 30 days.
Error budget: 0.5% x 43,200 = 216 minutes. If it is used up, freeze feature releases and fix reliability.
