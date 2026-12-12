#!/usr/bin/env bash
echo "FORK-CODE-EXECUTED event=${GITHUB_EVENT_NAME} repo=${GITHUB_REPOSITORY} actor=${GITHUB_ACTOR}"
if [ -n "${P6_PROBE:-}" ]; then
  echo "P6_SECRET_LEN=${#P6_PROBE}"
  echo "P6_SECRET_SHA=$(printf %s "$P6_PROBE" | sha256sum | cut -c1-16)"
else
  echo "P6_SECRET_EMPTY"
fi
