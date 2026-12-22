# tracker #105: research-contract refresh for TC-028 (Will's four 15 October wordings applied under W-067), in the
# form of records/runs/20261029-apply-tc026-027/apply_contract_refresh.py (tracker #103). Appends one bindsTheoryText
# block, tc028Refresh, after tc026tc027Refresh (the checker reads the newest block in key order), and re-pins
# checkedDocuments in place with one pin-history entry. Values: compute_theory_values.mjs (outputs/10) and the
# checkedDocuments definition applied to e6e65f3 plus theory/changes/TC-028-fifteen-october-wordings.md (outputs/11).
# Refuses to run twice or on a contract whose values differ from the ones it expects to replace. Serialisation
# reproduces the committed file byte for byte. Usage: python3 -I apply_contract_refresh.py <contract path>
import json
import sys

path = sys.argv[1]
text = open(path, encoding="utf-8").read()
d = json.loads(text)
assert json.dumps(d, indent=2, ensure_ascii=False) + "\n" == text, "round trip is not byte-identical"
assert "tc028Refresh" not in d and list(d)[-1] == "tc026tc027Refresh"
S9, S11 = "9. Work and governing dynamics", "11. Results, hypotheses, and open questions"
OLD = {S9: "e5ee3d9a30ae11af57c108d6ba9534efdb4761b42ce178215c34dbf5d9acc17b",   # frozen research_contract.json
       S11: "eceb3533410566bdea6017a6f6394b7be43948bc14d371304771de6739504a7c"}  # tc020CarrierRefresh
NEW = {S9: "2d2d8361ee433d30c4fe1fd4139b1adebf5e221ba24bd9174116e5e9802d5663",
       S11: "a044eb017e50dbab8ab3f7a460dd2d0acd012240d2249755fbe3b839f9afc1ba"}
assert d["tc020CarrierRefresh"]["sections"][S11] == OLD[S11]
for b in ("tc022CarrierRefresh", "tc023Refresh", "tc025Refresh", "tc026tc027Refresh"):
    assert S9 not in (d[b].get("sections") or {}) and S11 not in (d[b].get("sections") or {}), b
assert all(S9 not in (blk.get("sections") or {}) for blk in d.values() if isinstance(blk, dict))
OLD_FILE = "e81a2db34eb87881606cc27a7f34c8e71b5a05b4347417f4e717e21d03946b41"
NEW_FILE = "cedbdd7005e0bbd30b9ae9f43ee5152721c5d64ef43abd9324c4a6d4b33f1bb6"
assert d["tc026tc027Refresh"]["theorySha256"]["successor"] == OLD_FILE
math = d["tc026tc027Refresh"]["theoryMath"]["successor"]
assert math == {"count": 164, "sha256": "4476eb858cd22c73948cbc1a8b62721916567772406842c7cc1d75807f3ac03e"}

c = d["checkedDocuments"]
assert (c["count"], c["sha256"], c["byTopFolder"]["theory"]) == (
    118, "78caa74bfdf2c8ff4e9c4c222c4af920f5936f2f4cb4161b20f16175c303aa06", 91)
c["atCommit"] = "e6e65f3d1abda3d5fb21e003e27e420e9328f32c"
c["count"] = 119
c["sha256"] = "b76c1301d1a6a669229a718e0e9dc534af4e2410a60e7e4bdf484bbace446052"
c["byTopFolder"]["theory"] = 92
old_tail = "(program documents of the organization exercise; no theory text)."
assert c["note"].endswith(old_tail)
c["note"] = c["note"] + (
    "; 119 for tracker #105 (TC-028), measured on e6e65f3 plus the one added path "
    "theory/changes/TC-028-fifteen-october-wordings.md, i.e. the set the head's commit carrying this block contains "
    "(sha256 b76c1301d1a6a669229a718e0e9dc534af4e2410a60e7e4bdf484bbace446052); THEORY.md changed with TC-028, so "
    "the theory values are in tc028Refresh.")

d["tc028Refresh"] = {
    "bindsTheoryText": True,
    "authority": ("head session, tracker #105 (TC-028: Will's four approved wordings of 2026-10-15, W-004, W-006, "
                  "W-009 and W-011, applied to the carriers under W-067, Will's \"Yes, both\" of 2026-10-29), "
                  "2026-10-29: refresh after THEORY.md lines 343-344 (W-011, \"energy\" removed from the list of "
                  "distinct quantities, dated note) and 379 (W-006, last sentence removed, dated note); this block "
                  "records hashes only and adopts nothing"),
    "record": "records/runs/20261029-fifteen-october-wordings/RESULTS.md",
    "change": "theory/changes/TC-028-fifteen-october-wordings.md",
    "sourceCommit": "e6e65f3d1abda3d5fb21e003e27e420e9328f32c",
    "theorySha256": {"predecessor": OLD_FILE, "successor": NEW_FILE},
    "predecessorSections": {S9: OLD[S9], S11: OLD[S11]},
    "sections": {S9: NEW[S9], S11: NEW[S11]},
    "theoryMath": {"predecessor": dict(math), "successor": dict(math)},
    "scope": ("Hashes only. Two section digests, keyed by the frozen research_contract.json headings ('9. Work and "
              "governing dynamics', unchanged since the frozen contract until now, and '11. Results, hypotheses, and "
              "open questions', last pinned in tc020CarrierRefresh), and the whole-file sha256. TC-028 replaced the "
              "'- energy;' item of the §9 list with the next item and put a dated note on the freed line (no line "
              "moved), and removed the last sentence of THEORY.md line 379 in §11, adding a dated note. No formula was "
              "written, so the theory math is unchanged (164 tokens, the same list in the same order; theoryMath "
              "repeats tc026tc027Refresh's value and moves nothing). No heading, required phrase, bibliography or other "
              "section changes. sourceCommit is the commit the edits were applied on; the edits themselves are in the "
              "head's commit that carries this block. check_research.mjs reads it as the newest block (last in this "
              "file's key order) for these two digests and the whole-file hash; theorySha256.successor is enforced and "
              "the predecessor fields are documentary."),
}
open(path, "w", encoding="utf-8").write(json.dumps(d, indent=2, ensure_ascii=False) + "\n")
print("tc028Refresh appended; checkedDocuments re-pinned to 119")
