# Runbook: portal unavailable
1. Confirm: curl -i http://IP/health, ntfy, Prometheus /alerts.
2. Open the ticket and send update 1.
3. ssh to the server: docker ps -a; docker logs --tail 50 greengrid; journalctl -u docker -n 50
4. Get approval (name and time).
5. Run workflow "rollback" with target current.
6. Verify /health 200, version, alert cleared. Send update 2 and write the RCA.
