#!/usr/bin/env bash
set -u

NAMESPACE=default
POD=network-policy-denied-test

cleanup() {
  kubectl delete pod "$POD" -n "$NAMESPACE" --ignore-not-found --wait=false >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "Checking Nginx to Flask connectivity..."
kubectl exec -n "$NAMESPACE" deployment/nginx -- \
  wget -q -T 5 -O /dev/null http://web:5000/

echo "Checking Flask to PostgreSQL connectivity..."
kubectl exec -n "$NAMESPACE" deployment/web -- \
  python -c "import socket; s=socket.create_connection(('db',5432),timeout=5); s.close()"

echo "Checking that an unauthorized pod cannot reach PostgreSQL..."
kubectl run "$POD" -n "$NAMESPACE" \
  --image=busybox:1.36 \
  --restart=Never \
  --command -- sh -c 'nc -z -w 5 db 5432'

RESULT=$?

if [ "$RESULT" -eq 0 ]; then
  echo "ERROR: Unauthorized database connection was allowed."
  exit 1
else
  echo "Unauthorized database connection was blocked."
fi
