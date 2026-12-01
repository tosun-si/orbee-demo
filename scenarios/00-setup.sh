#!/usr/bin/env bash
# Deploys a healthy, public checkout service: the starting point of every scenario. Run it once, ~10 minutes before.
source "$(dirname "$0")/_common.sh"

step "Enabling the APIs on $DEMO_PROJECT"
gcloud services enable run.googleapis.com cloudbuild.googleapis.com artifactregistry.googleapis.com \
  bigquery.googleapis.com --project="$DEMO_PROJECT"

step "Deploying checkout v1 (healthy, public)"
# --allow-unauthenticated grants allUsers roles/run.invoker: what `orbee access --risky` reports as public.
# An organization policy restricting member domains blocks it; the scenarios still work without it.
gcloud run deploy "$SERVICE" --source="$REPO_ROOT/app" --project="$DEMO_PROJECT" --region="$DEMO_REGION" \
  --set-env-vars=FAIL_RATE=0,VERSION=v1 --allow-unauthenticated --quiet

step "Warm-up traffic"
traffic 20
