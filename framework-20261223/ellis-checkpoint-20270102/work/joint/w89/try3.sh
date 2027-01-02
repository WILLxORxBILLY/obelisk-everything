#!/bin/bash
# the proofs in two halves, side by side, to find the slow step
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w89" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
perl -0pi -e 's/rcases this with r \| r \| r \| r <;> subst r <;> revert h <;> decide/rcases this with r | r | r | r <;> subst r <;> simp [waves] at h/; s/refine ⟨by decide, fun D h => \?_, by decide, by decide, by decide, by decide⟩/refine ⟨by norm_num [laws, metrics, Nat.choose], fun D h => ?_, by norm_num [laws, Nat.choose], by norm_num [metrics], by norm_num [laws, Nat.choose], by norm_num [metrics]⟩/; s/rcases this with r \| r \| r \| r <;> subst r <;> decide/rcases this with r | r | r | r <;> subst r <;> norm_num [laws, metrics, Nat.choose]/' Four.lean
awk '/^\/-! ## Size/{exit} !/^#print/{print} ' Four.lean > A.lean; echo "end Four" >> A.lean
awk '/^namespace Four/{print; skip=1; next} /^\/-! ## Size/{skip=0} !skip{print}' Four.lean | grep -v "^#print" > B.lean
LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
(timeout 80 lean -Dprofiler=true -Dprofiler.threshold=3000 A.lean < /dev/null; echo "exit $?") > A.log 2>&1 &
(timeout 80 lean -Dprofiler=true -Dprofiler.threshold=3000 B.lean < /dev/null; echo "exit $?") > B.log 2>&1 &
wait
echo A; cut -c1-500 A.log | head -40; echo B; cut -c1-500 B.log | head -40
