# tracker #106: CANDIDATE ONLY, NOT APPLIED to the worktree (the head's call, as bookkeeping under W-066, as for
# pins_candidate.py). It re-pins the register snapshot after the review fixes to TC-029 (review.md findings 1, 3, 7).
#
# What changed and why: the review fixes edit four CURRENT-POSITION lines that the builder already refuses (each names
# a ruling inline or in its tag): 98 and 100 (pointers to the results moved to history removed), 273 (W-055's two
# sentences restored) and 277 (two clauses moved to history under W-051). A refused line's fingerprint is the sha256 of
# the row the builder would have minted there, so these four fingerprints and the differences hash change. Nothing else
# changes: 57 differences (0 statement, 0 status, 1 approval, 18 gone, 10 added, 28 refused), the same register file
# (3d7386ab...), the same committed map (c22b8420...) and rebuild map (63653029...), the same refused lines. No row of
# theory/CLAIMS.jsonl is edited; no statement, status or approval changes; no test's assertion changes.
#
# Usage: python3 -I pins_candidate_review_fixes.py <root>
import sys
from pathlib import Path

root = Path(sys.argv[1])
CP = "theory/CURRENT-POSITION.md"
SWAP = {  # line: (fingerprint at 1e1f32f, fingerprint after the review fixes)
    98: ("7ab604e40ee7a6c0273097fa8034fd8fad7b5f6b8dce523ee536026d6637a31a",
         "46115d28f25bec72978083768cc7eaf5ab45c57ada46c4a5b8d4982c47a3ec9b"),
    100: ("fce867d9a4275bf6299ec891eb616b0951a6011c7b68e91a30597b7d6cc7befc",
          "ae7072480ce7f4cc7ab98a2dd68d3f3c48f39bc806c0037cb5eea9101d2bfcb5"),
    273: ("a3132424ea4f9339349a5ad7a0aff062d22bc1e61eaf2bfbeda3b27510394f52",
          "420b8206314394d29df854949e45689ebc8a8178086f7b7ff4f7e9a1ffd8faab"),
    277: ("2011231c8096396f81fd8fc200b1fa71bce81671d63fe86b239ca12c9ed5efe3",
          "b4847bbfadfb03ce2cd4499c34b2ed1796e72331f018f0fb87a380fb9cdea3c9"),
}
OLD_DIFF = "d0e9235b12cd7aa3ceda434e0fa365246c8f51e2c11b682c35f35cc691778a23"
NEW_DIFF = "f84e5056a46a22c925a2b3da24e2d648d2b27455984a61698e6dbe654b85f163"


def edit(text, old, new):
    assert text.count(old) == 1, (old[:80], text.count(old))
    return text.replace(old, new)


path = root / ".github/scripts/test_claims_register.py"
t = path.read_text(encoding="utf-8")
for line, (old, new) in SWAP.items():
    t = edit(t, f"('refused', '{CP}:{line}', '-', '{old}'),", f"('refused', '{CP}:{line}', '-', '{new}'),")
t = edit(t, '# records/runs/20261029-clean-edition/RESULTS.md.\nKNOWN_REGISTER_SHA256',
         "# records/runs/20261029-clean-edition/RESULTS.md.\n"
         "# tracker #106, review fixes (review.md findings 1, 3, 7): the refused lines CP 98, 100, 273 and 277 changed\n"
         "# text, so their four fingerprints in KNOWN_ENTRIES are re-pinned; register file and both maps unchanged.\n"
         "KNOWN_REGISTER_SHA256")
path.write_text(t, encoding="utf-8")

path = root / ".github/scripts/check_all.py"
t = path.read_text(encoding="utf-8")
t = edit(t, f'    differences_sha256="{OLD_DIFF}",',
         "    # tracker #106, review fixes: the refused lines CP 98, 100, 273, 277 changed text; d0e9235b... -> "
         f"{NEW_DIFF[:8]}....\n"
         f'    differences_sha256="{NEW_DIFF}",')
path.write_text(t, encoding="utf-8")
print(f"re-pinned: four refused-line fingerprints (CP 98, 100, 273, 277); differences sha256 {NEW_DIFF}")
