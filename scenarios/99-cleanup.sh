#!/usr/bin/env bash
# Removes everything the scenarios created. The audit log entries stay: they are the evidence.
source "$(dirname "$0")/_common.sh"

step "Deleting checkout"
gcloud run services delete "$SERVICE" --project="$DEMO_PROJECT" --region="$DEMO_REGION" --quiet || true

if [[ -n "${DEMO_EXTERNAL_MEMBER:-}" ]]; then
  step "Removing roles/editor from $DEMO_EXTERNAL_MEMBER"
  gcloud projects remove-iam-policy-binding "$DEMO_PROJECT" --member="$DEMO_EXTERNAL_MEMBER" --role=roles/editor \
    --condition=None --quiet >/dev/null || true
fi

step "Deleting the $DATASET dataset"
bq --project_id="$DEMO_PROJECT" rm -r -f --dataset "$DATASET" || true
