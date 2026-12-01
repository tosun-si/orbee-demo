#!/usr/bin/env bash
# Someone grants editor on the project to an account outside the organization: basic role + external member.
source "$(dirname "$0")/_common.sh"
: "${DEMO_EXTERNAL_MEMBER:?set DEMO_EXTERNAL_MEMBER, e.g. user:someone@gmail.com}"

step "Granting roles/editor to $DEMO_EXTERNAL_MEMBER on $DEMO_PROJECT"
# Blocked by the iam.allowedPolicyMemberDomains organization policy, when set: Orbee then shows nothing to fix.
gcloud projects add-iam-policy-binding "$DEMO_PROJECT" --member="$DEMO_EXTERNAL_MEMBER" --role=roles/editor \
  --condition=None --quiet >/dev/null
echo "Granted. Cloud Asset Inventory indexes it within a few minutes."
