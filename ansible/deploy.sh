#!/bin/bash
# usage: deploy.sh <tag|current|previous> [simulate_failure]   (image name is in ./image)
set -euo pipefail
cd /opt/greengrid
TAG=$1; FAIL=${2:-false}; IMAGE=${IMAGE:-$(cat image)}
PREV=$(cat current 2>/dev/null || true)
[[ $TAG == current || $TAG == previous ]] && TAG=$(cat "$TAG")
docker image inspect "$IMAGE:$TAG" >/dev/null 2>&1 || docker pull "$IMAGE:$TAG"
echo "$IMAGE" > image
run() {
  docker logs greengrid > "logs/$(date +%F-%H%M%S).log" 2>&1 || true
  docker rm -f greengrid >/dev/null 2>&1 || true
  docker run -d --name greengrid --restart unless-stopped -p 80:8000 -e APP_VERSION="$1" -e FAIL_MODE="$2" "$IMAGE:$1"
}
healthy() { for i in {1..10}; do curl -fsS http://127.0.0.1/health && return 0; sleep 3; done; return 1; }
run "$TAG" "$FAIL"
if healthy; then
  echo "$TAG" > current
  if [[ -n $PREV && $PREV != "$TAG" ]]; then echo "$PREV" > previous; fi
  exit 0
fi
if [[ $FAIL == true ]]; then echo "INCIDENT SIMULATION: recovery needs approval"
elif [[ -n $PREV ]]; then echo "AUTO ROLLBACK to $PREV"; run "$PREV" false; healthy; fi
exit 1
