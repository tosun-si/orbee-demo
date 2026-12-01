# shellcheck shell=bash disable=SC2034
# Sourced by every scenario: fails fast when the environment is not set (see .env.example).
set -euo pipefail
: "${DEMO_PROJECT:?set DEMO_PROJECT (see .env.example)}"
: "${DEMO_REGION:=europe-west1}"
SERVICE=checkout
DATASET=orbee_demo
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

step() { printf '\n\033[1m==> %s\033[0m\n' "$*"; }

service_url() {
  gcloud run services describe "$SERVICE" --project="$DEMO_PROJECT" --region="$DEMO_REGION" --format='value(status.url)'
}

traffic() {  # traffic <requests>: calls the service and prints how many answered with an error
  local url failed=0
  url="$(service_url)"
  for _ in $(seq "$1"); do
    curl -s -o /dev/null -w '%{http_code}\n' "$url/pay" | grep -q '^5' && failed=$((failed + 1))
  done
  echo "$failed of $1 requests failed"
}
