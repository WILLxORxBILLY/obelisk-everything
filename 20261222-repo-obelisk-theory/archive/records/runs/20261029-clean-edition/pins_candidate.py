# tracker #106: CANDIDATE ONLY, NOT APPLIED to the worktree. It goes with register_fix_candidate.py and the TC-029
# index row: with all three in place, the statement check gives a complete snapshot again, and this script pins it in
# .github/scripts/test_claims_register.py and .github/scripts/check_all.py (tested on a scratch copy: RESULTS.md,
# "Register"). Without register_fix_candidate.py the check is INCOMPLETE and there is no snapshot to pin.
#
# What it changes, and why:
#   1. The pinned snapshot (both files): the register file sha256 (the three re-keyed rows), the committed and rebuild
#      map hashes, the 57 differences and their hash, and KNOWN_ENTRIES (read from a `check --statements` output).
#   2. test_claims_register.py's map of refused carrier lines (tracker #68). Those maps name CURRENT-POSITION lines and
#      the rows they hold, and the clean edition moved the dated notes out:
#      - no longer refused: CP 59, 110, 120, 122 and 271 (their rows CL-021, CL-039, CL-044, CL-045 and CL-203 match
#        again), CP 31 (now minted, see 4) and the hand-retired CP 25 (CL-006's words are in the history file);
#      - CL-198's line moved from CP 275 to CP 283 (old line 275 after old line 271 became five paragraphs);
#      - newly refused, as a group of their own: CP 25, 98, 140, 273, 275, 277 and 279, current sentences that carry a
#        ruling key inline or in their tag (the guard reads any W- key as a dated-note marker).
#      The total stays 27 carrier lines and 1 claim-map row.
#   3. test_marker_free_text_keeping_hand_retired_words_is_refused: its precondition that line 25 starts with CL-006's
#      words now names the clean edition's line 25; the test still plants CL-006's words there and expects the refusal.
#   4. test_scratch_rebuild_refuses_the_noted_lines, test_planted_dated_note_on_a_clean_line_is_refused and
#      test_reviewers_planted_notes_are_refused: one CL row is now minted, CL-210 at CP 31. Line 31 lost only its
#      dated aside ('; "expressions" before TC-020'), so it carries no marker and the builder mints it; its text is
#      CL-193's sentence with "cells" for "expressions", the reading TC-023 recorded on CL-193. This changes what the
#      test asserts ("no CL row is minted"), so it is the head's call, not only a pin.
# Usage: python3 -I pins_candidate.py <root> <check --statements output from that root>
import re
import sys
from pathlib import Path

root = Path(sys.argv[1])
out = Path(sys.argv[2]).read_text(encoding="utf-8")
entries = [tuple(l.split()) for l in out.split("Fingerprint (sha256")[1].split("committed map sha256")[0].splitlines()[1:]
           if l.strip()]
assert len(entries) == 57 and all(len(e) == 4 for e in entries), len(entries)
grab = lambda label: re.search(rf"^{label}: ([0-9a-f]{{64}})", out, re.M).group(1)
committed, rebuilt, differences = grab("committed map sha256"), grab("rebuild map sha256"), grab("differences sha256")
register = re.search(r"^register theory/CLAIMS.jsonl: \d+ rows, sha256 ([0-9a-f]{64})", out, re.M).group(1)
assert "FAIL: 57 differences (0 statement, 0 status, 1 approval, 18 gone, 0 returned, 10 added, 0 duplicate, " \
       "0 pointer_missing, 28 refused)" in out

OLD = dict(register="78381bdc3f8c8716473bcbfd99f414117861bfbee5f76916531fefe28aaa1579",
           committed="8289e40e49f77bbb06b08958fcc5bafdb281f5d13fcb56577404ccfe48cead88",
           rebuilt="46e3d877ab05e9bcd62f6bbc64d3c71ff2b50851ee7218414a5b02a6ec4518ae",
           differences="619261b7c3d94a535b986b9f7f5f2042cb0c4faef8ccd66fc42ae8b44179ff9c")


def edit(text, old, new, count=1):
    assert text.count(old) == count, (old[:80], text.count(old))
    return text.replace(old, new)


# ---------------------------------------------------------------- test_claims_register.py
path = root / ".github/scripts/test_claims_register.py"
t = path.read_text(encoding="utf-8")
note = (
    "# tracker #106 (TC-029, the clean edition of CURRENT-POSITION.md, W-067): the dated notes moved to\n"
    "# theory/history/CURRENT-POSITION-superseded.md; register_fix_candidate.py re-keyed CL-005, CL-022 and CL-038 to\n"
    "# their lines' current text (key field only): register sha256 78381bdc... -> " + register[:8] + "...; committed map\n"
    "# 8289e40e... -> " + committed[:8] + "...; rebuild map 46e3d877... -> " + rebuilt[:8] + "...; 59 -> 57 differences\n"
    "# (CL-021, CL-039, CL-203 match again; CL-210 is minted at CP 31; refused lines regrouped below).\n"
    "# records/runs/20261029-clean-edition/RESULTS.md.\n")
t = edit(t, f'KNOWN_REGISTER_SHA256 = "{OLD["register"]}"', note + f'KNOWN_REGISTER_SHA256 = "{register}"')
t = edit(t, f'KNOWN_COMMITTED_MAP = "{OLD["committed"]}"', f'KNOWN_COMMITTED_MAP = "{committed}"')
t = edit(t, f'KNOWN_REBUILD_MAP = "{OLD["rebuilt"]}"', f'KNOWN_REBUILD_MAP = "{rebuilt}"')
start = t.index("KNOWN_ENTRIES = [\n")
end = t.index("]\nKNOWN_ENTRIES = [tuple(e) for e in KNOWN_ENTRIES]")
t = t[:start] + "KNOWN_ENTRIES = [\n" + "".join(f"    {e!r},\n" for e in sorted(entries)) + t[end:]

old_maps = t[t.index("REFUSED_PAIRED = {"):t.index("REFUSED_LINES = ")]
new_maps = '''REFUSED_PAIRED = {  # the 16 lines whose register row a rebuild retires (the old rows stay approved)
    (CP, 27): "CL-007", (CP, 37): "CL-012", (CP, 49): "CL-016", (CP, 77): "CL-029",
    (CP, 91): "CL-034", (CP, 100): "CL-035", (RULES, 29): "CL-104", (RULES, 139): "CL-166",
    (RULES, 143): "CL-168", (RULES, 144): "CL-169", (RULES, 158): "CL-178", (RULES, 159): "CL-179",
    (CP, 35): "CL-194", (CP, 69): "CL-195", (CP, 283): "CL-198", (CP, 102): "CL-208",
}
REFUSED_SECOND_CARRIER = {}  # tracker #106: CP 120 and 122 hold their rows' words again (CL-044, CL-045 live)
REFUSED_HAND_RETIRED = {(RULES, 26): "CL-101", (RULES, 51): "CL-119", (RULES, 52): "CL-120"}
REFUSED_NOTE_ONLY = {(RULES, 162)}  # TC-020's locus note, carried as CL-180's tc_note
# tracker #106: current sentences of the clean edition that name a ruling inline or in their tag; no row is retired.
REFUSED_NEW_STATEMENTS = {(CP, 25), (CP, 98), (CP, 140), (CP, 273), (CP, 275), (CP, 277), (CP, 279)}
'''
t = edit(t, old_maps, new_maps)
t = edit(t, "REFUSED_LINES = set(REFUSED_PAIRED) | set(REFUSED_SECOND_CARRIER) | set(REFUSED_HAND_RETIRED) | REFUSED_NOTE_ONLY",
         "REFUSED_LINES = (set(REFUSED_PAIRED) | set(REFUSED_SECOND_CARRIER) | set(REFUSED_HAND_RETIRED) | REFUSED_NOTE_ONLY\n"
         "                 | REFUSED_NEW_STATEMENTS)")
t = edit(t, '''        self.assertEqual((len(REFUSED_PAIRED), len(REFUSED_SECOND_CARRIER), len(REFUSED_HAND_RETIRED),
                          len(REFUSED_NOTE_ONLY), len(REFUSED_LINES)), (20, 2, 4, 1, 27))''',
         '''        self.assertEqual((len(REFUSED_PAIRED), len(REFUSED_SECOND_CARRIER), len(REFUSED_HAND_RETIRED),
                          len(REFUSED_NOTE_ONLY), len(REFUSED_NEW_STATEMENTS), len(REFUSED_LINES)), (16, 0, 3, 1, 7, 27))''')
t = edit(t, '''        # Only the nine unapproved claim-map ids (seven at ec4d19c, attraction at 2686827, reach-in-sweep under #80) are new; no CL row is minted.
        minted = [r for r in rebuilt if r["id"] not in old]
        self.assertEqual(sorted(r["id"] for r in minted), sorted(["cells", "cell-rules", "week-facts", "heredity",
                         "never-raises-instances", "cell-admissibility", "wedges", "attraction", "reach-in-sweep"]))
        self.assertEqual({r["kind"] for r in minted}, {"claim-map"})
        self.assertEqual([r["id"] for r in rebuilt if r["id"].startswith("CL-") and r["id"] not in old], [])''',
         '''        # The nine unapproved claim-map ids (seven at ec4d19c, attraction at 2686827, reach-in-sweep under #80) are new.
        # tracker #106: one CL row is minted, CL-210 at CP 31: CL-193's sentence with "cells" for "expressions"
        # (TC-023's reading), whose line lost only its dated aside in the clean edition.
        minted = [r for r in rebuilt if r["id"] not in old]
        self.assertEqual(sorted(r["id"] for r in minted), sorted(["cells", "cell-rules", "week-facts", "heredity",
                         "never-raises-instances", "cell-admissibility", "wedges", "attraction", "reach-in-sweep",
                         "CL-210"]))
        self.assertEqual({r["kind"] for r in minted}, {"claim-map", "carrier"})
        self.assertEqual([(r["id"], cr.carrier_refs(r)) for r in rebuilt if r["id"].startswith("CL-") and r["id"] not in old],
                         [("CL-210", [(CP, 31)])])''')
t = edit(t, '''        # Without the guard the same rebuild mints a new row at every one of the 27 lines.
        _, _, _, unguarded, errors = statement_result(cr.OBELISK, guard=False)
        self.assertEqual(errors, [])
        new_at = {ref for r in unguarded if r["id"] not in old for ref in cr.carrier_refs(r)}
        self.assertEqual(new_at, REFUSED_LINES)''',
         '''        # Without the guard the same rebuild mints a new row at every one of the 27 lines (and at CP 31, as guarded).
        _, _, _, unguarded, errors = statement_result(cr.OBELISK, guard=False)
        self.assertEqual(errors, [])
        new_at = {ref for r in unguarded if r["id"] not in old for ref in cr.carrier_refs(r)}
        self.assertEqual(new_at, REFUSED_LINES | {(CP, 31)})''')
t = edit(t, "                self.assertTrue(lines[24].startswith(retired))",
         "                # tracker #106: CL-006's words are in the history file; line 25 holds the clean edition's sentence.\n"
         "                self.assertTrue(lines[24].startswith(\"A cell is both what persists and what is placed\"))")
t = edit(t, '        self.assertEqual([r["id"] for r in rebuilt if r["id"] not in old and r["id"].startswith("CL-")], [])',
         '        # tracker #106: CL-210 (CP 31) is minted in the unplanted baseline too; the plants mint no further CL row.\n'
         '        self.assertEqual([r["id"] for r in rebuilt if r["id"] not in old and r["id"].startswith("CL-")], ["CL-210"])',
         count=2)
path.write_text(t, encoding="utf-8")

# ---------------------------------------------------------------- check_all.py
path = root / ".github/scripts/check_all.py"
t = path.read_text(encoding="utf-8")
t = edit(t, f'    register_sha256="{OLD["register"]}",',
         "    # tracker #106 (TC-029, clean edition; register_fix_candidate.py re-keyed CL-005, CL-022, CL-038): register\n"
         f"    # 78381bdc... -> {register[:8]}..., maps re-pinned, 59 -> 57 differences (records/runs/20261029-clean-edition/).\n"
         f'    register_sha256="{register}",')
t = edit(t, "    differences=59,", "    differences=57,")
t = edit(t, f'    differences_sha256="{OLD["differences"]}",', f'    differences_sha256="{differences}",')
t = edit(t, f'    committed_map_sha256="{OLD["committed"]}",', f'    committed_map_sha256="{committed}",')
t = edit(t, f'    rebuild_map_sha256="{OLD["rebuilt"]}",', f'    rebuild_map_sha256="{rebuilt}",')
path.write_text(t, encoding="utf-8")
print(f"pinned: register {register}, committed map {committed}, rebuild map {rebuilt}, 57 differences {differences}")
