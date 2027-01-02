#!/bin/sh
# tracker #83: negative controls for the tc025Refresh block, run in a clean clone (argument 1) that has
# contract-refresh-tc025.patch applied. Each case edits the clone, runs the CLI, and restores with git checkout.
# Needs OBELISK_NODE_MODULES and NODE_OPTIONS set as in RESULTS.md.
set -u
cd "$1" || exit 2
K=.github/scripts/research_contract.current-edition.json
grep -q tc025Refresh "$K" || { echo "patch not applied"; exit 2; }
SAVED=$(mktemp); cp "$K" "$SAVED"   # the patched contract; restore to it, not to HEAD (first version restored to HEAD: outputs/clean-clone-3cbf925/06a)
run() { echo "## $1"; node .github/scripts/check_research.mjs | python3 -c 'import json,sys; r=json.load(sys.stdin); print(r["status"], r["errors"])'; cp "$SAVED" "$K"; git checkout -q -- theory/THEORY.md; }
run "control: patch as applied"
python3 - "$K" <<'PY'
import json,sys; p=sys.argv[1]; d=json.load(open(p)); h=d['tc025Refresh']['sections']['8. The interior accounted for by expressions']
d['tc025Refresh']['sections']['8. The interior accounted for by expressions']=h[:-1]+('0' if h[-1]!='0' else '1'); open(p,'w').write(json.dumps(d,indent=2,ensure_ascii=False)+'\n')
PY
run "section 8 digest altered by one hex digit"
python3 - "$K" <<'PY'
import json,sys; p=sys.argv[1]; d=json.load(open(p)); h=d['tc025Refresh']['theorySha256']['successor']
d['tc025Refresh']['theorySha256']['successor']=h[:-1]+('0' if h[-1]!='0' else '1'); open(p,'w').write(json.dumps(d,indent=2,ensure_ascii=False)+'\n')
PY
run "whole-file sha256 altered by one hex digit"
python3 - "$K" <<'PY'
import json,sys; p=sys.argv[1]; d=json.load(open(p)); d['tc025Refresh']['bindsTheoryText']=False; open(p,'w').write(json.dumps(d,indent=2,ensure_ascii=False)+'\n')
PY
run "bindsTheoryText removed (false): the block must not be read"
python3 - <<'PY'
p='theory/THEORY.md'; t=open(p,encoding='utf-8').read(); old='No candidate is selected (W-031).'
assert t.count(old)==1; open(p,'w',encoding='utf-8').write(t.replace(old,'The sweep is selected (W-031).'))
PY
run "contract unedited, the TC-025 note on line 316 altered"
python3 - <<'PY'
p='theory/THEORY.md'; t=open(p,encoding='utf-8').read(); old='the straight-down cone being the slid cone'
assert t.count(old)==1; open(p,'w',encoding='utf-8').write(t.replace(old,'the straight-down cone ($c$) being the slid cone'))
PY
run "a formula inserted into the TC-025 note"
rm -f "$SAVED"
