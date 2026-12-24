#!/bin/bash
# run from the repo root; saves text evidence to docs/evidence
cd "$(dirname "$0")/.."; o=docs/evidence; mkdir -p $o
IP=$(terraform -chdir=terraform output -raw public_ip) || exit 1
S="ssh -i $HOME/.ssh/greengrid ubuntu@$IP"
{ date -Is; terraform -chdir=terraform state list; terraform -chdir=terraform output; } > $o/01-terraform.txt 2>&1
terraform -chdir=terraform plan -no-color > $o/02-terraform-plan.txt 2>&1
{ date -Is; curl -i -m 5 http://$IP/health; echo; curl -i -m 5 http://$IP/api/facilities; } > $o/03-health.txt 2>&1
$S 'docker ps -a; echo; docker logs --tail 100 greengrid; echo; grep -h . /opt/greengrid/logs/health.log | tail -40' > $o/04-app-logs.txt 2>&1
$S 'uptime; free -h; df -h /; sudo journalctl -u docker -n 40 --no-pager' > $o/05-system.txt 2>&1
$S 'curl -s "http://localhost:9090/api/v1/query" --data-urlencode "query=100-avg(rate(node_cpu_seconds_total{mode=\"idle\"}[30m]))*100"; echo; curl -s http://localhost:9090/api/v1/alerts' > $o/06-metrics.txt 2>&1
{ gh run list -L 20; gh pr list --state all; git log --oneline -20; } > $o/07-pipeline.txt 2>&1
echo "Saved in $o. Read and remove anything sensitive before committing."
