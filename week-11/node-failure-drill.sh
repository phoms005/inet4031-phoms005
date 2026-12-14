#!/usr/bin/env bash
set -euo pipefail

CONTAINER="k3d-inet4031-agent-0"
RESULTS="week-11/evidence/node-failure-drill"

mkdir -p "$RESULTS"

restart_node() {
  sg docker -c "docker start $CONTAINER" || true
}

trap restart_node EXIT INT TERM

sg docker -c "docker stop $CONTAINER"

k6 run \
  --summary-export "$RESULTS/k6-summary.json" \
  week-11/load-tests/node-failure.js \
  | tee "$RESULTS/k6-output.txt"

restart_node
trap - EXIT INT TERM
