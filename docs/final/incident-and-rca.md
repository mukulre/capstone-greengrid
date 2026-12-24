# INC-001 Portal unavailable | Priority: High | Environment: training
| Time (IST) | Event | Evidence |
|---|---|---|
| | Faulty release deployed (FAIL_MODE) | |
| | ntfy DOWN and Prometheus alert firing | |
| | Ticket opened, stakeholders informed | |
| | Logs collected | |
| | Recovery approved by: | |
| | Rollback run | |
| | Health 200, ntfy UP | |

Root cause: release deployed with FAIL_MODE enabled (injected for the exercise).
Contributing: the simulate input skips automatic rollback.
Preventive actions (owner, date):

Update 1: The portal is unavailable since __. Investigating; next update at __.
Update 2: Restored at __ by rollback to __.
