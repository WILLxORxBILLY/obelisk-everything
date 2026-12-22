#!/bin/bash
# tracker #62: planted-defect runs of the new check_all.py lanes in scratch clones (never in the worktree).
# Usage: planted.sh <worktree> <scratch dir> <outputs dir>
# Each case: git clone --shared of the worktree at HEAD, the working copies of check_all.py and test_check_all.py
# copied in, one planted change, then check_all.py run with OBELISK_NODE_MODULES set.
set -u
W=$1; S=$2; O=$3
export OBELISK_NODE_MODULES=/Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules
HEAD=$(git -C "$W" rev-parse HEAD)
for case in ${CASES:-control stale-pin claim-map-rewording claim-map-rewording-with-carrier pin-test-renamed}; do
  C="$S/$case"
  rm -rf "$C"; git clone -q --shared "$W" "$C"; git -C "$C" checkout -q "$HEAD"
  cp "$W/.github/scripts/check_all.py" "$W/.github/scripts/test_check_all.py" "$C/.github/scripts/"
  case $case in
    stale-pin)  # the contract as it stood before #61's re-pin (documents pin 110 / c3245c4b...)
      git -C "$C" show 841ae95:.github/scripts/research_contract.current-edition.json > "$C/.github/scripts/research_contract.current-edition.json";;
    claim-map-rewording)  # one word of week-facts' summary, snapshot left as pinned
      python3 -I -c "import sys,pathlib; p=pathlib.Path(sys.argv[1]); t=p.read_text(); o='Candidate-rule facts about three'; assert t.count(o)==1; p.write_text(t.replace(o,'Candidate-rule facts concerning three'))" "$C/theory/proofs/claim-map.json";;
    claim-map-rewording-with-carrier)  # the same word changed in claim-map.json and CLAIM-MAP.md, as a deliberate
      # rewording would (dc43f74-style), so check_proofs is satisfied and only the snapshot can see it
      for f in theory/proofs/claim-map.json theory/proofs/CLAIM-MAP.md; do
        python3 -I -c "import sys,pathlib; p=pathlib.Path(sys.argv[1]); t=p.read_text(); o='Candidate-rule facts about three'; assert t.count(o)==1; p.write_text(t.replace(o,'Candidate-rule facts concerning three'))" "$C/$f"
      done;;
    pin-test-renamed)  # #62 review F1: the #57 pin test renamed to a non-test; its class still runs other tests
      python3 -I -c "import sys,pathlib; p=pathlib.Path(sys.argv[1]); t=p.read_text(); o='def test_current_repository_matches_the_pinned_snapshot('; assert t.count(o)==1; p.write_text(t.replace(o,'def renamed_current_repository_matches_the_pinned_snapshot('))" "$C/.github/scripts/test_claims_register.py";;
  esac
  {
    echo "# tracker #62 case $case $(date -u +%FT%TZ); clone of $W at $HEAD; OBELISK_NODE_MODULES=$OBELISK_NODE_MODULES"
    echo "# git status --short in clone:"; git -C "$C" status --short
    echo "# CLAIMS.jsonl in clone: $(shasum -a 256 "$C/theory/CLAIMS.jsonl" | cut -d' ' -f1)"
    python3 "$C/.github/scripts/check_all.py" --output "$O/${PREFIX:-04}-$case"; echo "exit=$?"
    echo "# CLAIMS.jsonl in clone after: $(shasum -a 256 "$C/theory/CLAIMS.jsonl" | cut -d' ' -f1)"
  } > "$O/${PREFIX:-04}-$case.txt" 2>&1
done
