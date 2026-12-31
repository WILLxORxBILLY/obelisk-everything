#!/usr/bin/env bash
set -euo pipefail
dst=${1:?Supply a new absolute path for mathlib}
[[ "$dst" == /* && ! -e "$dst" ]]
git init -q "$dst"
cd "$dst"
git remote add origin https://github.com/leanprover-community/mathlib4.git
git fetch --depth=1 origin fc4f59e577feb1a4956671bc04ac18aaaf8cd842
git checkout -q --detach FETCH_HEAD
lake exe cache get Mathlib.Algebra.Order.BigOperators.Ring.Finset Mathlib.Algebra.BigOperators.Group.Finset.Piecewise Mathlib.Data.Fintype.Prod Mathlib.Tactic.Linarith Mathlib.Tactic.Ring
