#!/usr/bin/env bash
set -euo pipefail

branch="${1:-main}"
mkdir -p dist

case "$branch" in
  main)
    env_name="PROD"
    env_class="prod"
    ;;
  stg)
    env_name="STG"
    env_class="stg"
    ;;
  dev)
    env_name="DEV"
    env_class="dev"
    ;;
  *)
    env_name="PREVIEW"
    env_class="dev"
    ;;
esac

sed \
  -e "s/__ENV_NAME__/$env_name/g" \
  -e "s/__ENV_CLASS__/$env_class/g" \
  -e "s/__BRANCH__/$branch/g" \
  index.html > dist/index.html
