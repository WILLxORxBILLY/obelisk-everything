#!/usr/bin/env bash
set -euo pipefail
pin() {
  local ref p
  ref=$(git rev-parse "$1^{commit}")
  shift
  for p;do printf '%s:%s ' "$ref" "$p";git show "$ref:$p" |sha256sum |cut -d' ' -f1;done
}
pin 986a078b new/joint-acquisition-frontier/{GUARDED-SUBSET-KERNEL-20270101.md,guarded-subset-kernel.cjs}
pin 347f9d2e new/entropy-geometric-frontier-20261228/{service/native/service.py,centre/hinge/hinge.json,gate/centre.json}
pin 5916a44c algorithm-20261223/{checks/obl_eval2.py,ALGORITHM.md}
