#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
bash ../report-15/verify.sh
bash local.sh "$@"
