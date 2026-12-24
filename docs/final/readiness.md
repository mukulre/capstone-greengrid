# Security and production readiness (tick only what you checked)
- [ ] Ports 22 and 80 limited to one IP
- [ ] IMDSv2, encrypted EBS and S3, S3 public access blocked
- [ ] No keys, tfvars or state in Git
- [ ] Pipeline uses the short-lived GITHUB_TOKEN; no AWS keys in GitHub
- [ ] Runner: approval required for external contributors
- [ ] Container runs as non-root
- [ ] Backup and restore proven
- [ ] Monitoring and notification tested
Gaps: no VM IAM role or OIDC (lab permissions), no TLS, no HA or DR. Grafana allows anonymous viewing, on localhost only.
