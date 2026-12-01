#!/usr/bin/env bash
# A report query on a table that requires a partition filter: BigQuery refuses the job.
source "$(dirname "$0")/_common.sh"

step "Creating $DATASET.orders, partitioned by day, partition filter required"
bq --project_id="$DEMO_PROJECT" --location=EU mk --force --dataset "$DATASET" >/dev/null
bq --project_id="$DEMO_PROJECT" mk --force --table --time_partitioning_field=d --time_partitioning_type=DAY \
  --require_partition_filter=true "$DATASET.orders" "d:DATE,order_id:STRING,amount:NUMERIC" >/dev/null

step "Running the daily report without a filter on d"
bq --project_id="$DEMO_PROJECT" query --nouse_legacy_sql \
  "SELECT SUM(amount) FROM \`$DEMO_PROJECT.$DATASET.orders\`" || echo "Refused, as staged."
