# tracker #107 (TC-030): textual edits to theory/proofs/claim-map.json, keeping its formatting.
# Run from the repository root on the HEAD version of the file. Statuses are not changed; summaries
# are not changed except header-status (a fact about file headers, with no register row).
import json, sys
sys.path.insert(0, ".github/scripts")
from check_proofs import declaration_counts

P = "theory/proofs/claim-map.json"
s = open(P, encoding="utf-8").read()
J = lambda x: json.dumps(x, ensure_ascii=False)

def rep(old, new):
    global s
    assert s.count(old) == 1, old[:80]
    s = s.replace(old, new)

L = "theory/proofs/lean/"
for m in ["Core", "StateLaw", "Geometry", "Residual", "Model", "Coverage", "Interior"]:
    f = f"Obelisk/{m}.lean"
    old_counts = json.loads(s)["inventory"][f]
    new_counts = declaration_counts(open(L + f, encoding="utf-8").read())
    if new_counts != old_counts:
        old_line = f'    "{f}": {J(old_counts)},'.replace('": ', '": ', 1)
        old_line = f'    "{f}": ' + ", ".join(f'"{k}": {v}' for k, v in old_counts.items()).join("{}") + ","
        new_line = f'    "{f}": ' + ", ".join(f'"{k}": {new_counts.get(k, 0)}' for k in old_counts).join("{}") + ","
        assert set(new_counts) == set(old_counts)
        rep(old_line, new_line)
        print("inventory", f, old_counts, "->", new_counts)

rep('''    "check/ReachInSweepAxioms.lean"
  ],''', '''    "check/ReachInSweepAxioms.lean",
    "check/CellEraUpdateAxioms.lean"
  ],''')
rep('''    "check/ReachInSweepAxioms.lean": {}
  },''', '''    "check/ReachInSweepAxioms.lean": {},
    "check/CellEraUpdateAxioms.lean": {}
  },''')

man = json.load(open("theory/proofs/upstream/SOURCE-MANIFEST.json"))
RUL = ("W-071 (Will, 2026-10-29, \"Update them\"; TC-030, tracker #107): updated to encode Will's later rulings "
       "W-016, W-017, W-018, W-024, W-025, W-054 (and W-055 where L2 appears); no claim beyond them")
WHAT = {
    "Obelisk.lean": "the one build root, importing every module",
    "Obelisk/Core.lean": "Agents restated in W-054's reading (no cluster field); older units marked (W-018); header status (S52); W-055 noted",
    "Obelisk/StateLaw.lean": "header status only (S52); W-055 noted; no declaration changed",
    "Obelisk/Geometry.lean": "Placement without the fixed ray (W-017, W-024, W-025), which becomes the named hypothesis OlderEncodingFixedRay; W-016 and W-018 noted; header status (S52)",
    "Obelisk/Residual.lean": "header status only (S52); no declaration changed",
    "Obelisk/Model.lean": "header status only (S52); no declaration changed",
    "Obelisk/Interior.lean": "the seventeen results that used the fixed ray take OlderEncodingFixedRay as an explicit hypothesis (W-017, W-024, W-025); two model lemmas added; header note",
}
upd = []
for f in ["Obelisk.lean", "Obelisk/Core.lean", "Obelisk/StateLaw.lean", "Obelisk/Geometry.lean",
          "Obelisk/Residual.lean", "Obelisk/Model.lean", "Obelisk/Interior.lean"]:
    ruling = "W-071 (Will, 2026-10-29, \"Update them\"; TC-030, tracker #107): " + WHAT[f]
    meta = {"ruling": ruling, "original": "history/2026-10-29-canonicle-originals/" + f,
            "original_sha256": man["files"]["lean/" + f]["sha256"]}
    upd.append(f"    {J(f)}: {J(meta)}")
added_line = ('    "check/CellEraUpdateAxioms.lean": ' + J({
    "ruling": "Axiom report for the seven original modules updated under W-071 (TC-030, tracker #107).",
    "note": "Prints the kernel axioms of every declaration of Core, StateLaw, Geometry, Residual, Model, Coverage and Interior (346 declarations)."}))
rep('''  },
  "source_must_not_contain": [''', ''',
''' + added_line + '''
  },
  "updated_files": {
''' + ",\n".join(upd) + '''
  },
  "source_must_not_contain": [''')
# the previous last added_files entry lost its line end comma handling: fix the join
rep('''(8 declarations)."}
,
''', '''(8 declarations)."},
''')

def add_assumption(claim_id, last_decl_name, text):
    global s
    anchor = f'"id": "{claim_id}",'
    i = s.index(anchor)
    j = s.index(f'"name": "{last_decl_name}",', i)
    k = s.index("\n      ]", j)  # end of the declarations array
    end = k + len("\n      ]")
    if s[end] == ",":  # the claim already has fields after declarations
        raise SystemExit(f"{claim_id}: unexpected field after declarations")
    s = s[:end] + ",\n      \"assumptions\": [\n        " + J(text) + "\n      ]" + s[end:]

add_assumption("reference-geometry", "residualVolume_eq",
    "TC-030 (2026-10-29, W-071, tracker #107): no declaration of this claim changed statement. "
    "stateless_of_unexpressed and applicable_of_height are kept as the encoding of the older units (content and expression; W-018); "
    "Place.Outside and Place.not_apex encode W-016 as before; the module headers now say the encoding is approved (S52).")
add_assumption("interior-core", "interior_growth_routes",
    "TC-030 (2026-10-29, W-071, tracker #107): Placement no longer carries the fixed ray (A10, withdrawn by W-017, W-024, W-025). "
    "exprInterior_outermost, interior_two_routes and interior_growth_routes now take hR : P.OlderEncodingFixedRay as an explicit hypothesis: "
    "results for the older fixed-height picture, with the same conclusions as before. pair, fromA, Opp, exprInterior, irv, iota, "
    "interior_residual_zero_iff, carved_single_le_half, exprInterior_rayDom and irv_certificate are unchanged and take no such hypothesis. "
    "The summary is kept as written (it is the register's statement for this claim); its outermost-expression and route clauses hold under hR.")
add_assumption("exterior-links", "cyl_iota_one",
    "TC-030 (2026-10-29, W-071, tracker #107): two_routes, growth_routes, two_routes_window and residuals_oppose_needs_mixed now take "
    "hR : P.OlderEncodingFixedRay (the withdrawn A10) as an explicit hypothesis: results for the older fixed-height picture, as TC-020 recorded. "
    "hull_domResp, shadow_domResp, the zero-set agreements, reach_not_domResp, H1_not_imp_exprReading and cyl_iota_one are unchanged. "
    "The summary is kept as written (it is the register's statement for this claim).")
rep('"summary": "Core, StateLaw, Geometry, Residual, and Model still say PROPOSED in their preserved headers. Those headers are historical labels. They are not rewritten, and they do not retract the adopted interior or the approved State Law encoding.",',
    '"summary": ' + J(HEADER := "The 2026-10-20 originals of Core, StateLaw, Geometry, Residual, and Model say PROPOSED in their headers; those headers are kept in the dated copy history/2026-10-29-canonicle-originals. Since TC-030 (W-071) the live headers say the encoding is approved, not ratified (S52), and name the later rulings applied. Neither retracts the adopted interior or the approved State Law encoding.") + ",")
json.loads(s)
open(P, "w", encoding="utf-8").write(s)
print("ok")
