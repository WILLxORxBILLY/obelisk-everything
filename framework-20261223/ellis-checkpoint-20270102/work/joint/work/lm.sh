#!/bin/bash
# lm.sh FILE: compile with Mathlib
S=/tmp/claude-0/s/918595366302/scratchpad; export PATH=$S/lean/lean-4.15.0-linux/bin:$PATH; export LEAN_PATH=$(cd $S/lean/mathlib; lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g"); timeout 110 lean "$1" 2>&1; echo "exit $?"
