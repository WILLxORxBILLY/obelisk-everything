# tracker #106: CANDIDATE ONLY, NOT APPLIED to the worktree (the head's call, as bookkeeping, as for pins_candidate.py
# and pins_candidate_review_fixes.py). It re-pins the register snapshot after the W-069 changes to TC-029.
#
# W-069 (Will, 2026-10-29: "i approve the organizational cleanup separately from any changed mathematical claims."):
# the results for the fixed-ray encoding stand again in CURRENT-POSITION §2a (lines 96, 97 and 100, marked), line 77
# keeps "except where a bullet is marked inapplicable to cells", and line 35 keeps "Nothing here says how cells move
# (W-050) or whether agents persist across moments.". Every one of these lines was already refused by the builder.
# The §2a list returns to its old layout (bullets 96, 97, 98 in the one block that starts at line 91), so line 98 is no
# longer a block of its own: it is refused as part of line 91's block, as before TC-029. Hence:
#   - KNOWN_ENTRIES: the fingerprints of the refused lines CP 35, 77, 91 and 100 change; the entry for CP 98 goes;
#   - REFUSED_NEW_STATEMENTS loses (CP, 98): 7 -> 6 lines, 27 -> 26 refused carrier lines in all (the count is also
#     asserted in test_scratch_rebuild_refuses_the_noted_lines and in the output test_build_refuses_and_writes_nothing
#     expects from a build in a temporary scratch copy);
#   - check_all.py: 57 -> 56 differences, differences sha256 f84e5056... -> 8b8ba0e4....
# Nothing else changes: 0 statement, 0 status, 1 approval (CL-206 as before), 18 gone, 10 added, 27 refused (26
# carrier lines + the claim-map row); the register file (3d7386ab...) and both maps (c22b8420..., 63653029...) are
# unchanged. No row of theory/CLAIMS.jsonl is edited; no statement, status or approval changes.
#
# Usage: python3 -I pins_candidate_w069.py <root>
import sys
from pathlib import Path

root = Path(sys.argv[1])
CP = "theory/CURRENT-POSITION.md"
SWAP = {  # line: (fingerprint after the review fixes, fingerprint after W-069)
    35: ("3f0a39e826f2f52cc8036c060d77431f20a4feedf633de683bcd602b7be0d1bc",
         "d2fb161a76d9890d753dd8048bb72396857787fbacf1e495ce55a1b390d59d8d"),
    77: ("a66ea798bbb2f01d13e3981e38b74720f49c33edeaced4411ddb9ab883c9174d",
         "beb13bff416481d4930adcc1a9d14e8aefb855d36f0555018c5fcbc310fa4385"),
    91: ("0fc1bfe2e77dc59a003b9180cb24cc9b9f23a205859bf6711aff306296c309ba",
         "06753492b549a51cc200b3c405f421bf05e00a6532fff941bce2c7c509c67613"),
    100: ("ae7072480ce7f4cc7ab98a2dd68d3f3c48f39bc806c0037cb5eea9101d2bfcb5",
          "ae93a3f3a92cc3a4cf674476c9da01574d960b28fb9c71b68373c2c36cce0746"),
}
GONE_98 = "46115d28f25bec72978083768cc7eaf5ab45c57ada46c4a5b8d4982c47a3ec9b"
OLD_DIFF = "f84e5056a46a22c925a2b3da24e2d648d2b27455984a61698e6dbe654b85f163"
NEW_DIFF = "8b8ba0e46d0ded9d5e168f6888b5af797d01feb1008ceb30340ed9019006fadb"


def edit(text, old, new):
    assert text.count(old) == 1, (old[:80], text.count(old))
    return text.replace(old, new)


path = root / ".github/scripts/test_claims_register.py"
t = path.read_text(encoding="utf-8")
for line, (old, new) in SWAP.items():
    t = edit(t, f"('refused', '{CP}:{line}', '-', '{old}'),", f"('refused', '{CP}:{line}', '-', '{new}'),")
t = edit(t, f"    ('refused', '{CP}:98', '-', '{GONE_98}'),\n", "")
t = edit(t, "REFUSED_NEW_STATEMENTS = {(CP, 25), (CP, 98), (CP, 140),",
         "# tracker #106, W-069: CP 98 is again part of line 91's refused block (the §2a list in its old layout).\n"
         "REFUSED_NEW_STATEMENTS = {(CP, 25), (CP, 140),")
t = edit(t, "len(REFUSED_NOTE_ONLY), len(REFUSED_NEW_STATEMENTS), len(REFUSED_LINES)), (16, 0, 3, 1, 7, 27))",
         "len(REFUSED_NOTE_ONLY), len(REFUSED_NEW_STATEMENTS), len(REFUSED_LINES)), (16, 0, 3, 1, 6, 26))")
t = edit(t, "mints a new row at every one of the 27 lines", "mints a new row at every one of the 26 lines")
t = edit(t, 'self.assertIn("Refused (tracker #68): 27 carrier lines and 1 claim-map rows", out)',
         'self.assertIn("Refused (tracker #68): 26 carrier lines and 1 claim-map rows", out)')
t = edit(t, "# text, so their four fingerprints in KNOWN_ENTRIES are re-pinned; register file and both maps unchanged.\n"
            "KNOWN_REGISTER_SHA256",
         "# text, so their four fingerprints in KNOWN_ENTRIES are re-pinned; register file and both maps unchanged.\n"
         "# tracker #106, W-069 (the fixed-ray results restored, marked; line 35's scope sentence kept): the refused lines\n"
         "# CP 35, 77, 91 and 100 changed text (four fingerprints re-pinned) and CP 98 rejoined line 91's block (its entry\n"
         "# removed); 57 -> 56 differences; register file and both maps unchanged.\n"
         "KNOWN_REGISTER_SHA256")
path.write_text(t, encoding="utf-8")

path = root / ".github/scripts/check_all.py"
t = path.read_text(encoding="utf-8")
t = edit(t, "    differences=57,\n", "    # tracker #106, W-069: CP 98 rejoined line 91's refused block; 57 -> 56 differences.\n    differences=56,\n")
t = edit(t, f'    differences_sha256="{OLD_DIFF}",',
         "    # tracker #106, W-069: the refused lines CP 35, 77, 91, 100 changed text; f84e5056... -> "
         f"{NEW_DIFF[:8]}....\n"
         f'    differences_sha256="{NEW_DIFF}",')
path.write_text(t, encoding="utf-8")
print(f"re-pinned: CP 35, 77, 91, 100 fingerprints; CP 98 entry removed; 56 differences, sha256 {NEW_DIFF}")
