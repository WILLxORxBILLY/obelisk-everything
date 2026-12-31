#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
bash ../report-13/verify.sh
bash local.sh "$@"
