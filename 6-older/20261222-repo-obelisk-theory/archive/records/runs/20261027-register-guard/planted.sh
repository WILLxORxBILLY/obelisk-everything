#!/bin/bash
# tracker #68 and tracker #63: check_all.py and claims_register.py in scratch clones (never in the worktree).
# Usage: planted.sh <worktree> <scratch dir> <outputs dir>
# Each case: git clone --shared of the worktree at HEAD, the working copies of the five edited files copied in,
# one planted change, then check_all.py with OBELISK_NODE_MODULES set. Each clone's CLAIMS.jsonl is hashed before
# and after; the planted cases that edit a register write only the clone's copy.
set -u
W=$1; S=$2; O=$3
export OBELISK_NODE_MODULES=/Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules
HEAD=$(git -C "$W" rev-parse HEAD)
FILES=".github/scripts/claims_register.py .github/scripts/test_claims_register.py .github/scripts/check_all.py .github/scripts/test_check_all.py .github/scripts/LOCAL_CHECKS.md"
edit() {  # edit <file> <python body using t (text)>: replace once, asserting the old text occurs once
  python3 -I -c "import sys,pathlib,json; p=pathlib.Path(sys.argv[1]); t=p.read_text(encoding='utf-8'); $2; p.write_text(t, encoding='utf-8')" "$1"
}
for case in ${CASES:-control register-statement-edit carrier-statement-edit forged-citation docs-stale-pin register-pin-stale supersedes-forged successor-forged hand-edit-no-citation reviewer-notes}; do
  C="$S/$case"
  rm -rf "$C"; git clone -q --shared "$W" "$C"; git -C "$C" checkout -q "$HEAD"
  for f in $FILES; do cp "$W/$f" "$C/$f"; done
  case $case in
    register-statement-edit)  # a compared field edited in the register: CL-001's statement
      edit "$C/theory/CLAIMS.jsonl" "o='\"id\": \"CL-001\"'; assert t.count(o)==1; rows=[json.loads(l) for l in t.splitlines() if l.strip()]; r=next(x for x in rows if x['id']=='CL-001'); r['statement']+=' Planted edit.'; t=''.join(json.dumps(x, ensure_ascii=False, sort_keys=True)+'\n' for x in rows)";;
    carrier-statement-edit)  # a clean carrier sentence reworded, snapshot left as pinned
      edit "$C/theory/CURRENT-POSITION.md" "o='The apex is A. ['; assert t.count(o)==1; t=t.replace(o,'The apex is A, planted. [')";;
    forged-citation)  # #60 review finding 7: a hand note citing an approval and a change record that do not exist
      edit "$C/theory/CLAIMS.jsonl" "rows=[json.loads(l) for l in t.splitlines() if l.strip()]; r=next(x for x in rows if x['id']=='CL-007'); r['tc_applied']['text']+=' Retired under W-099 / TC-099.'; t=''.join(json.dumps(x, ensure_ascii=False, sort_keys=True)+'\n' for x in rows)";;
    docs-stale-pin)  # #62's case: the research contract as before #61's re-pin (documents pin 110 / c3245c4b...)
      git -C "$C" show 841ae95:.github/scripts/research_contract.current-edition.json > "$C/.github/scripts/research_contract.current-edition.json";;
    register-pin-stale)  # review L5: the register tests as at 4956844 (the #61 pins, before this work), check_all.py's
      # pins as now. Fixed commit, so the case plants the same stale pins whatever HEAD is.
      git -C "$C" show 4956844:.github/scripts/test_claims_register.py > "$C/.github/scripts/test_claims_register.py";;
    supersedes-forged)  # review M1: W-099 in CL-002's supersedes[0].key (a builder field no other check compares)
      edit "$C/theory/CLAIMS.jsonl" "rows=[json.loads(l) for l in t.splitlines() if l.strip()]; r=next(x for x in rows if x['id']=='CL-002'); r['supersedes'][0]['key']='W-099'; t=''.join(json.dumps(x, ensure_ascii=False, sort_keys=True)+'\n' for x in rows)";;
    successor-forged)  # review M1: W-099 in CL-006's successor_approval
      edit "$C/theory/CLAIMS.jsonl" "rows=[json.loads(l) for l in t.splitlines() if l.strip()]; r=next(x for x in rows if x['id']=='CL-006'); r['successor_approval']='W-099'; t=''.join(json.dumps(x, ensure_ascii=False, sort_keys=True)+'\n' for x in rows)";;
    hand-edit-no-citation)  # review M1: a hand edit that cites nothing, in a field --statements does not compare
      edit "$C/theory/CLAIMS.jsonl" "rows=[json.loads(l) for l in t.splitlines() if l.strip()]; r=next(x for x in rows if x['id']=='CL-007'); r['tc_applied']['effect']+=' (planted)'; t=''.join(json.dumps(x, ensure_ascii=False, sort_keys=True)+'\n' for x in rows)";;
    reviewer-notes)  # review L1: the reviewer's three planted dated notes on clean carrier lines
      edit "$C/theory/CURRENT-POSITION.md" "o='constitutiveness. [S15; S39]'; assert t.count(o)==1; t=t.replace(o,'constitutiveness. Will withdrew this on 2026-10-27; see W-1001. [S15; S39]'); o='The apex is A. [M31'; assert t.count(o)==1; t=t.replace(o,'The apex is A. Revised 2026-10-27 (Will): the apex stays A. [M31'); o='constitutive end. [S40]'; assert t.count(o)==1; t=t.replace(o,'constitutive end. Supersedes the base reading; 2026-10-27. [S40]')";;
  esac
  {
    echo "# tracker #68/#63 case $case $(date -u +%FT%TZ); clone of $W at $HEAD; OBELISK_NODE_MODULES=$OBELISK_NODE_MODULES"
    echo "# git status --short in clone:"; git -C "$C" status --short
    echo "# CLAIMS.jsonl in clone: $(shasum -a 256 "$C/theory/CLAIMS.jsonl" | cut -d' ' -f1)"
    python3 "$C/.github/scripts/check_all.py" --output "$O/${PREFIX:-20}-$case"; echo "exit=$?"
    echo "# CLAIMS.jsonl in clone after: $(shasum -a 256 "$C/theory/CLAIMS.jsonl" | cut -d' ' -f1)"
  } > "$O/${PREFIX:-20}-$case.txt" 2>&1
done
