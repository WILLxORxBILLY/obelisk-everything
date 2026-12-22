# tracker #60, review errata F3 and F4: reword two TC-024 hand notes (CL-203, CL-044).
# Exact string replacements inside each row's tc_applied only; every other byte of the line is kept.
import hashlib, json, sys
from pathlib import Path

REG = Path(sys.argv[1])

EDITS = {
 "CL-044": [
  ('"authority": {"tc": "TC-020", "approvals": ["W-019"]}',
   '"authority": {"tc": "TC-020", "approvals": []}'),
  ("The note opens a question and reverses nothing, so S44's statement stands as written until Will rules on D5 (TC-020, 'Left open'; tracker #9). W-019 (Will, 2026-10-22, \\\"activation is what L2 is measuring.\\\") does not decide it.",
   "The note opens a question and reverses nothing. No ruling decides it: the authority is TC-020's note recording D5 as open, so S44's statement stands as written until Will rules on D5 (TC-020, 'Left open'; tracker #9). W-019 (Will, 2026-10-22, \\\"activation is what L2 is measuring.\\\") is not the authority; its recorded scope says it does not decide D5."),
 ],
 "CL-203": [
  ("shadow, sector, Minkowski and fin remaining; none selected). The summary",
   "shadow, sector, Minkowski and fin remaining; none selected). That list is the carriers' (TC-020's notes). The register's own list differs: CL-166 and exterior-links name the shadow and reach rules as the candidates (after TC-021), and CL-035 says the shadow rule remains a candidate. No ruling says which list is right; Will has to settle it (question Q1 in records/runs/20261027-register-reconciliation/RECONCILIATION.md, tracker #60; his drawing decision is tracker #8). The summary"),
 ],
}

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
for cid, reps in EDITS.items():
    before = sha(REG)
    lines = REG.read_text(encoding="utf-8").split("\n")
    idx = [i for i, l in enumerate(lines) if l and json.loads(l)["id"] == cid]
    assert len(idx) == 1
    i = idx[0]; old = lines[i]; oldrow = json.loads(old)
    start = old.index(', "tc_applied": ')
    head, frag = old[:start], old[start:]
    for a, b in reps:
        assert frag.count(a) == 1, (cid, a[:60])
        frag = frag.replace(a, b)
    new = head + frag
    newrow = json.loads(new)
    assert {k: v for k, v in newrow.items() if k != "tc_applied"} == {k: v for k, v in oldrow.items() if k != "tc_applied"}
    assert list(newrow) == list(oldrow)
    lines[i] = new
    REG.write_text("\n".join(lines), encoding="utf-8")
    print(f"{cid} line {i+1}: sha256 before {before} after {sha(REG)}")
