# Runbook: portal unavailable
1. Confirm: `curl -i http://<IP>/health` and the CloudWatch alarm.
2. Open ticket.
3. Logs Insights: `fields @timestamp, request_id, status, message, version | filter status >= 500 or event = "error" | sort @timestamp desc | limit 30`
4. On VM (SSM session): `sudo docker ps -a; sudo docker logs --tail 50 greengrid`
5. Get approval (name, time).
6. GitHub > Actions > rollback > target `current`.
7. Verify /health 200, version, alarm OK. Update ticket.
Escalate to the Solution Architect if rollback fails.
