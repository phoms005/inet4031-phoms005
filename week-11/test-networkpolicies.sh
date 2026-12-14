#!/usr/bin/env bash
set -euo pipefail

RESULTS="week-11/evidence/network-policy"
mkdir -p "$RESULTS"

echo "NetworkPolicy validation"
echo "========================"

echo "1. Nginx to Flask: expected allowed"
kubectl exec deployment/nginx -- \
  wget -qO- --timeout=5 http://web:5000/ \
  > "$RESULTS/nginx-to-web.txt"

echo "2. Flask to PostgreSQL: expected allowed"
kubectl exec deployment/web -- \
  python -c "import socket; s=socket.create_connection(('db',5432),5); s.close()" \
  > "$RESULTS/web-to-db.txt"

echo "3. PostgreSQL access from an unauthorized pod: expected denied"
kubectl run network-policy-denied-test \
  --image=busybox:1.36 \
  --restart=Never \
  --command -- sh -c "nc -z -w 5 db 5432"

echo "Record the unauthorized connection result in the QA report."
