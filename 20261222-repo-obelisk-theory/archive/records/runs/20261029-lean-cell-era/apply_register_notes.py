# tracker #107 (TC-030): dated note fields on the register rows whose cited Lean declarations changed
# statement under TC-030. Note fields only (tc_applied, or an addendum to an existing tc_applied);
# no statement, status, approval, key or carrier field changes. Each line keeps its own JSON style
# (literal or \u-escaped non-ASCII). Run once from the repository root on the HEAD register.
import json

P = "theory/CLAIMS.jsonl"
AUTH = {"tc": "TC-030", "approvals": ["W-071", "W-017", "W-024", "W-025"]}
BASE = {"date": "2026-10-29", "tc": "TC-030", "tracker": "#107", "authority": AUTH,
        "effect": "annotation only: the Lean result now states the withdrawn fixed ray as an explicit hypothesis; statement unchanged"}
ORIG = "theory/proofs/lean/history/2026-10-29-canonicle-originals/"
HYP = ("Since TC-030 (W-071, Will, 2026-10-29: \"Update them\") Placement has no on_ray field; the old field is the named "
       "hypothesis Placement.OlderEncodingFixedRay (Obelisk/Geometry.lean), and ")
NOTES = {
    "CL-034": HYP + "exprInterior_outermost (item 4) and interior_two_routes, interior_growth_routes (item 5) take it as hR, with "
            "their conclusions unchanged: results for the older fixed-height picture. Items 1, 2, 3 and 6 (interior_residual_zero_iff, "
            "carved_single_le_half, exprInterior_rayDom, irv_certificate) did not change. The TC-020 note's 'The Lean theorems stand "
            "for Placement' now reads: under that hypothesis. Originals: " + ORIG + "Obelisk/Interior.lean.",
    "CL-035": HYP + "two_routes, growth_routes, two_routes_window and residuals_oppose_needs_mixed take it as hR, with their "
            "conclusions unchanged: results for the older fixed-height picture. The zero-set agreements, the total gap and the H1 "
            "equivalence did not change. The TC-020 note's 'The Lean theorems stand for Placement' now reads: under that hypothesis.",
    "CL-101": "Placement.on_ray, the Lean encoding of this retired A10, is removed from Obelisk/Geometry.lean by TC-030 (W-071, Will, "
            "2026-10-29: \"Update them\"). It is now the named hypothesis Placement.OlderEncodingFixedRay, imposed nowhere and stated "
            "only by the results that hold for the older fixed-height picture. The succession_reason's 'left in the tree as the "
            "encoding of the old unit' describes the file before TC-030; the original is kept at " + ORIG + "Obelisk/Geometry.lean. "
            "Status and statement unchanged.",
    "CL-162": HYP + "exprInterior_outermost and exprInterior_outermost_iInter take it as hR, with their conclusions unchanged. This "
            "statement's 'A10' condition is that hypothesis. The TC-020 note's 'exprInterior_outermost stands for Placement' now "
            "reads: under that hypothesis.",
    "CL-163": HYP + "interior_two_routes and interior_growth_routes take it as hR, with their conclusions unchanged. The TC-020 "
            "note's 'interior_two_routes stands for Placement' now reads: under that hypothesis.",
    "CL-168": HYP + "two_routes, growth_routes and two_routes_window take it as hR, with their conclusions unchanged: T27 as proved "
            "is a result for the older fixed-height picture, as this row's TC-022 note already says for cells.",
    "CL-169": HYP + "residuals_oppose_needs_mixed, growth_only_no_fall and shrink_only_no_rise take it as hR, with their conclusions "
            "unchanged: T28 as proved is a result for the older fixed-height picture, as this row's TC-022 note already says for cells.",
    "interior-core": HYP + "exprInterior_outermost, interior_two_routes and interior_growth_routes take it as hR (conclusions "
            "unchanged; claim-map.json carries the same note under this claim's assumptions). proof_summary is unchanged.",
    "exterior-links": HYP + "two_routes, growth_routes, two_routes_window and residuals_oppose_needs_mixed take it as hR (conclusions "
            "unchanged; claim-map.json carries the same note under this claim's assumptions). proof_summary is unchanged.",
}
lines = open(P, encoding="utf-8").read().split("\n")
done = []
for i, line in enumerate(lines):
    if not line.strip():
        continue
    row = json.loads(line)
    rid = row.get("id")
    if rid not in NOTES:
        continue
    ascii_style = json.dumps(row) == line
    assert ascii_style or json.dumps(row, ensure_ascii=False) == line, rid
    note = dict(BASE, text=NOTES[rid])
    if "tc_applied" not in row:
        row["tc_applied"] = note
        how = "tc_applied"
    else:
        ta = row["tc_applied"]
        if "addenda" in ta:
            ta["addenda"].append(note); how = "addenda +1"
        elif "addendum" in ta:
            # a second dated addendum: kept with the first, in order, as CL-045 does ('addenda')
            first = ta.pop("addendum")
            ta["addenda"] = [first, note]; how = "addendum -> addenda [first, TC-030]"
        else:
            ta["addendum"] = note; how = "addendum"
    lines[i] = json.dumps(row, ensure_ascii=not ascii_style)
    done.append((rid, how))
open(P, "w", encoding="utf-8").write("\n".join(lines))
for d in done:
    print(*d)
assert len(done) == len(NOTES), sorted(set(NOTES) - {d[0] for d in done})
