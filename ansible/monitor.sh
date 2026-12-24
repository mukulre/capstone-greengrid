#!/bin/bash
# runs every minute; notifies on change of state
cd /opt/greengrid; [[ -f current ]] || exit 0
now=UP; curl -fs -m 5 http://127.0.0.1/health >/dev/null || now=DOWN
last=$(cat state 2>/dev/null || echo UP)
echo "$(date -Is) $now" >> logs/health.log
if [[ $now != "$last" ]]; then curl -s -d "GreenGrid portal is $now at $(date -Is)" "https://ntfy.sh/$(cat topic)"; fi
echo $now > state
