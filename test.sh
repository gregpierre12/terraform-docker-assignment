#!/usr/bin/env bash
set -euo pipefail
body=$(docker exec test-client wget -T 5 -qO- http://web/)
printf '%s\n' "$body"
if [[ "$body" != *"Infrastructure check passed - pierre19"* ]]; then
  echo "FAIL: Nginx did not serve the custom page" >&2
  exit 1
fi
echo "PASS: Alpine reached Nginx by name and received the bind-mounted page"
