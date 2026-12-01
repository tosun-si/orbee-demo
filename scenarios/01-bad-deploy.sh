#!/usr/bin/env bash
# A release that breaks checkout: an UpdateService change, then 5xx right after it.
source "$(dirname "$0")/_common.sh"

step "Releasing checkout v2 (60% of the payments time out)"
gcloud run services update "$SERVICE" --project="$DEMO_PROJECT" --region="$DEMO_REGION" \
  --update-env-vars=FAIL_RATE=0.6,VERSION=v2 --quiet

step "Customer traffic"
traffic 150
echo "Logs reach Cloud Logging within a minute: ask the agent after that."
