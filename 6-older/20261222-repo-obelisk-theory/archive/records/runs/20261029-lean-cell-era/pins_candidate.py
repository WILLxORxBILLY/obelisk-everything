# tracker #107 (TC-030): CANDIDATE ONLY, NOT APPLIED to the worktree. Re-pins what TC-030 moves:
#   1. the register file's sha256 (note fields on nine rows; statements, statuses, approvals and keys unchanged):
#      3d7386ab... -> 1a0eda34..., in check_all.py REGISTER_SNAPSHOT and test_claims_register.py
#      KNOWN_REGISTER_SHA256 (the two must agree; test_check_all.py asserts it). Both map hashes, the 56 differences
#      and their hash are unchanged (measured: outputs/30-statements-after.txt and the scratch run).
#   2. the research contract's checkedDocuments. TC-030 adds two pinned Markdown paths outside the run folders
#      (theory/changes/TC-030-oldest-proofs-into-the-cell-era.md and
#      theory/proofs/lean/history/2026-10-29-canonicle-originals/README.md). The head's commits 37b2778..66a4d52 added
#      two more (records/WILLS-WORDS.md, records/hermes-comments/LOG.md) without a re-pin, so measured on 66a4d52 plus
#      TC-030 the set is 125 (theory 94 -> 96, records 4 -> 6). count and byTopFolder are recomputed here from the
#      contract's definition (git ls-files at <root>, which must have the new files tracked) and must equal the count
#      check_research.mjs reports; its sha256 is given on the command line.
# It goes with the TC-030 index row (index-row.txt, added to theory/changes/README.md by the head); without that row the
# statement check reports INCOMPLETE ("TC-030 missing from index").
# Usage: python3 -I pins_candidate.py <root> <pinned documents sha256> [<commit the pin is measured on>]
import json
import sys
from pathlib import Path

root = Path(sys.argv[1])
doc_sha = sys.argv[2]
at = sys.argv[3] if len(sys.argv) > 3 else None
OLD_REG = "3d7386ab2f81d1e9adc3b2b82df1f027688a5f91ea1e076eae6a382224213151"
NEW_REG = "1a0eda347efeca6ae34ee2a8aa3f488b753925ca20d8fb27ea91b82595919b30"


def edit(path, old, new):
    text = path.read_text(encoding="utf-8")
    assert text.count(old) == 1, (path, old[:80], text.count(old))
    path.write_text(text.replace(old, new), encoding="utf-8")


edit(root / ".github/scripts/check_all.py", f'    register_sha256="{OLD_REG}",',
     "    # tracker #107 (TC-030, W-071): note fields on CL-034, CL-035, CL-101, CL-162, CL-163, CL-168, CL-169,\n"
     "    # interior-core, exterior-links; register 3d7386ab... -> 1a0eda34...; maps and differences unchanged.\n"
     f'    register_sha256="{NEW_REG}",')
edit(root / ".github/scripts/test_claims_register.py", f'KNOWN_REGISTER_SHA256 = "{OLD_REG}"',
     "# tracker #107 (TC-030, the seven oldest Lean modules updated under W-071): note fields only (tc_applied on CL-034,\n"
     "# CL-101, CL-162, CL-163, interior-core; addendum on CL-168, CL-169, exterior-links; CL-035's addendum becomes\n"
     "# 'addenda' with the TC-030 note second); register sha256 3d7386ab... -> 1a0eda34...; both maps, KNOWN_ENTRIES and\n"
     "# the 56 differences unchanged. records/runs/20261029-lean-cell-era/RESULTS.md.\n"
     f'KNOWN_REGISTER_SHA256 = "{NEW_REG}"')

path = root / ".github/scripts/research_contract.current-edition.json"
text = path.read_text(encoding="utf-8")
d = json.loads(text)
assert json.dumps(d, indent=2, ensure_ascii=False) + "\n" == text, "round trip is not byte-identical"
c = d["checkedDocuments"]
assert (c["count"], c["sha256"], c["byTopFolder"]["theory"]) == (
    121, "21239f43ca452ced566d5f250f8f5afa3ff77f782dee8e2c33a9d811ab395f49", 94), "unexpected contract values"
if at:
    c["atCommit"] = at
import collections, hashlib, subprocess
scope = json.loads((root / ".github/scripts/program_scope.json").read_text(encoding="utf-8"))
reading = json.loads((root / ".github/scripts/research_contract.json").read_text(encoding="utf-8"))["readingFiles"]
listed = subprocess.run(["git", "ls-files"], cwd=root, capture_output=True, text=True, check=True).stdout.split("\n")
names = {n for n in listed if n.endswith(".md")} | {n for n in reading if n.endswith(".md")}
checked = [n for n in names if any(n.startswith(p) for p in scope["included"])
           or not any(n == p or n.startswith(p) for p in scope["excluded"])]
pinned = sorted(n for n in checked if not (n.startswith("records/runs/") and len(n.split("/")) > 3))
for need in ("theory/changes/TC-030-oldest-proofs-into-the-cell-era.md",
             "theory/proofs/lean/history/2026-10-29-canonicle-originals/README.md"):
    assert need in pinned, f"{need} is not tracked at {root}"
own = hashlib.sha256("".join(f"{n}\n" for n in pinned).encode()).hexdigest()  # Python sort may differ from JS sort
by = collections.Counter(n.split("/")[0] for n in pinned)
for k in c["byTopFolder"]:
    c["byTopFolder"][k] = by.get(k, 0)
for k in sorted(set(by) - set(c["byTopFolder"])):
    c["byTopFolder"][k] = by[k]
c["count"] = len(pinned)
c["sha256"] = doc_sha
print("pinned", len(pinned), "own sha (python order)", own[:8], "given", doc_sha[:8])
c["note"] = c["note"] + (
    f" {len(pinned)} for tracker #107 (TC-030, the seven oldest Lean modules updated under W-071), measured on "
    "66a4d52 plus the two added paths theory/changes/TC-030-oldest-proofs-into-the-cell-era.md and "
    "theory/proofs/lean/history/2026-10-29-canonicle-originals/README.md; the count also takes in "
    "records/WILLS-WORDS.md and records/hermes-comments/LOG.md, added by the head's commits 6ef0e7c and 1f763b2 "
    f"without a re-pin (sha256 {doc_sha}); THEORY.md is unchanged, so no theory block is added.")
path.write_text(json.dumps(d, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
print("re-pinned: register", NEW_REG[:8], "documents", c["count"], doc_sha[:8])
