#!/usr/bin/env bash
set -u

TIMESTAMP=$(date -u +%Y%m%dT%H%M%SZ)
OUTPUT_DIR="week-11/evidence/$TIMESTAMP"

mkdir -p "$OUTPUT_DIR"

capture() {
    local name="$1"
    shift
    {
        echo "\$ $*"
        "$@"
    } > "$OUTPUT_DIR/$name.txt" 2>&1 || true
}

capture nodes kubectl get nodes -o wide
capture pods kubectl get pods -A -o wide
capture deployments kubectl get deployments -A
capture services kubectl get services -A
capture network-policies kubectl get networkpolicies -A
capture pvc kubectl get pvc -A
capture hpa kubectl get hpa -A
capture pdb kubectl get pdb -A
capture events kubectl get events -A --sort-by=.lastTimestamp
capture resource-usage kubectl top nodes

{
    echo "Evidence collected: $TIMESTAMP"
    echo
    echo "Tool versions"
    for tool in kubectl k3d helm k6 tofu docker jq curl dig; do
        if command -v "$tool" >/dev/null 2>&1; then
            printf '%s: ' "$tool"
            case "$tool" in
                k3d) k3d version ;;
                kubectl) kubectl version --client 2>&1 | head -n 1 ;;
                helm) helm version --short 2>&1 ;;
                k6) k6 version 2>&1 ;;
                tofu) tofu version 2>&1 | head -n 1 ;;
                docker) docker --version 2>&1 ;;
                jq) jq --version 2>&1 ;;
                curl) curl --version 2>&1 | head -n 1 ;;
                dig) dig -v 2>&1 | head -n 1 ;;
            esac
        else
            printf '%s: NOT INSTALLED\n' "$tool"
        fi
    done
} > "$OUTPUT_DIR/tool-versions.txt"

echo "Evidence saved to $OUTPUT_DIR"
