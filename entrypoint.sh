#!/bin/sh
set -eu

TASK_ID="local"
AZ="local"

if [ -n "${ECS_CONTAINER_METADATA_URI_V4:-}" ]; then
  META_JSON=$(curl -fsS "${ECS_CONTAINER_METADATA_URI_V4}/task" || echo "{}")
  TASK_ARN=$(printf '%s' "$META_JSON" | jq -r '.TaskARN // empty')
  if [ -n "$TASK_ARN" ]; then
    TASK_ID="${TASK_ARN##*/}"
  fi
  AZ=$(printf '%s' "$META_JSON" | jq -r '.AvailabilityZone // "unknown"')
fi

cat <<EOF > /usr/share/nginx/html/meta.json
{
  "task_id": "${TASK_ID}",
  "availability_zone": "${AZ}",
  "course": "Computacion en la nube",
  "group": "601"
}
EOF

exec nginx -g 'daemon off;'
