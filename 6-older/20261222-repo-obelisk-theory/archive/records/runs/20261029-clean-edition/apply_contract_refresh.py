# tracker #106: research-contract re-pin for TC-029 (the clean edition of CURRENT-POSITION.md under W-067), in the form
# of records/runs/20261029-fifteen-october-wordings/apply_contract_refresh.py (tracker #105). Only checkedDocuments
# changes: TC-029 adds two pinned Markdown paths (theory/changes/TC-029-clean-edition.md and
# theory/history/CURRENT-POSITION-superseded.md). THEORY.md is not touched, so no theory block is added, and
# CURRENT-POSITION.md is excluded from the research checker (program_scope.json), so its edits change no pin here.
# Value: check_research.mjs's pinnedDocuments on a scratch git copy of 1b25041 plus the edition's three files
# (outputs/30-document-pin.txt). Refuses to run twice or on a contract whose values differ from the ones it expects to
# replace. Serialisation reproduces the committed file byte for byte. Usage: python3 -I apply_contract_refresh.py <path>
import json
import sys

path = sys.argv[1]
text = open(path, encoding="utf-8").read()
d = json.loads(text)
assert json.dumps(d, indent=2, ensure_ascii=False) + "\n" == text, "round trip is not byte-identical"
assert list(d)[-1] == "tc028Refresh" and "tc029" not in text

c = d["checkedDocuments"]
assert (c["count"], c["sha256"], c["byTopFolder"]["theory"]) == (
    119, "b76c1301d1a6a669229a718e0e9dc534af4e2410a60e7e4bdf484bbace446052", 92)
c["atCommit"] = "1b2504149110723d1c25275c20bf64f3aeb21770"
c["count"] = 121
c["sha256"] = "21239f43ca452ced566d5f250f8f5afa3ff77f782dee8e2c33a9d811ab395f49"
c["byTopFolder"]["theory"] = 94
old_tail = "so the theory values are in tc028Refresh."
assert c["note"].endswith(old_tail)
c["note"] = c["note"] + (
    " 121 for tracker #106 (TC-029, the clean edition of CURRENT-POSITION.md), measured on 1b25041 plus the two added "
    "paths theory/changes/TC-029-clean-edition.md and theory/history/CURRENT-POSITION-superseded.md, i.e. the set the "
    "head's commit carrying this re-pin contains (sha256 "
    "21239f43ca452ced566d5f250f8f5afa3ff77f782dee8e2c33a9d811ab395f49); THEORY.md is unchanged and CURRENT-POSITION.md "
    "is excluded from the checker, so no theory block is added.")
open(path, "w", encoding="utf-8").write(json.dumps(d, indent=2, ensure_ascii=False) + "\n")
print("checkedDocuments re-pinned to 121")
