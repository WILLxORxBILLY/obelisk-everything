# tracker #107 (TC-030): write THEOREMS.md, the ledger of every declaration of the seven original
# modules, from outputs/20-ledger-raw.tsv (ledger.py) and the classification rules below.
# Usage: python3 theorems_md.py <run folder>
import csv, re, sys
from pathlib import Path
run = Path(sys.argv[1])
rows = list(csv.DictReader(open(run / "outputs/20-ledger-raw.tsv", encoding="utf-8"), delimiter="\t"))
new_src = {}
root = run.parents[2] / "theory/proofs/lean/Obelisk"
for m in ["Core", "StateLaw", "Geometry", "Residual", "Model", "Coverage", "Interior"]:
    new_src[m] = (root / f"{m}.lean").read_text(encoding="utf-8")

GENERALISED = {  # text unchanged; Placement no longer imposes the fixed ray, so these now hold for every placement
    "slab_placesOf", "growth_iff_shrink_swap", "outerLE_of_no_shrink", "placesOf_subset_cone_iff",
    "exists_pos_dep_iff", "interior_residual_zero_iff", "irv_eq_zero_iff", "irv_pos_iff", "exists_outermost",
    "zero_sets_agree_hull_vol", "zero_sets_agree_shadow_vol", "placesOf_finite", "gap_eq_zero_iff_of_P3",
    "gap_pos_iff_of_P3", "gap_eq_zero_iff_hull", "gap_eq_zero_iff_shadow", "gap_pos_iff_hull",
    "gap_pos_iff_shadow", "zero_sets_agree_hull", "zero_sets_agree_shadow", "H1_iff_interior_hull",
    "H1_iff_interior_shadow"}
OLDER_UNIT_DEFS = {"pt", "placesOf", "ExpressedIn", "Ceased", "Appeared", "Persists", "Inward", "Outward",
                   "ShrinkEvent", "GrowthEvent", "OuterLE", "Outermost"}
NOTES = {
    "Obelisk.Agents": ("restated (W-054)", "Fields `cluster : Agent → Set Content` and `cluster_nonempty` removed (an agent as a cluster of content, 2026-10-11). Now `Agents (M Agent Pattern)` with `target : Agent → M → Pattern` (the reference configuration, a separate role, per moment with no law), `nestedIn` and `GoalDirected` (moves cells toward the target and back when disturbed; primitive, no test). No theorem used it, before or after."),
    "Obelisk.Placement": ("generalised (structure)", "Fields `ray` and `on_ray` removed (A10, withdrawn by W-017, W-024, W-025). Fields kept: `expresses`, `place`, `outside` (A13, W-016). Every placement of the old kind is still a placement; a placement may now put two expressions of one content at different heights and directions."),
    "Obelisk.Placement.OlderEncodingFixedRay": ("new", "The old `on_ray` field as a named proposition: some ray per content carries every expression of that content. Imposed nowhere; used only as a hypothesis."),
    "Obelisk.Placement.same_content_place_eq_iff": ("restated (older-encoding hypothesis)", "Gains `(hR : P.OlderEncodingFixedRay)`; conclusion unchanged. False without it: one content, two expressions at different heights with equal departure."),
    "Obelisk.Interior.no_migration": ("restated (older-encoding hypothesis)", "Gains `hR`; this is the old field restated pairwise. False without it for the same reason."),
    "Obelisk.Interior.MA": ("unchanged in content", "Same one-expression model at `plA`; the removed fields `ray` and `on_ray` are no longer given."),
    "Obelisk.Interior.MB": ("unchanged in content", "Same one-expression model at `plB`; the removed fields are no longer given."),
    "Obelisk.Interior.MA_olderEncodingFixedRay": ("new", "The model satisfies the older assumption (one expression, trivially), so the older results still apply to it."),
    "Obelisk.Interior.MB_olderEncodingFixedRay": ("new", "As for MA."),
}
RESTATED_NOTE = ("Gains `(hR : P.OlderEncodingFixedRay)`; conclusion unchanged. A result for the older fixed-height picture; "
                 "without hR it is not proved. For T24, T27 and T28 TC-020 recorded cell witnesses showing the claim fails for cells; "
                 "T23 is vacuous for cells (one place per cell per moment).")
WHICH = {
    "dominated_of_outerLE": "W9 support", "exprInterior_outerLE": "W9 support", "exprInterior_eq_of_outerLE": "W9 (T23)",
    "outermost_place_unique": "G24 Q20c line 2", "exprInterior_outermost": "W9 (T23)", "exprInterior_outermost_iInter": "W9 (T23)",
    "irv_le_of_outerLE": "W10 support", "interior_two_routes": "W10 (T24)", "interior_growth_routes": "W10 (T24)",
    "erased_place_route": "W12 support", "two_routes": "W12 (T27)", "growth_routes": "W12 (T27)",
    "two_routes_window": "W12 (T27)", "residuals_oppose_needs_mixed": "W13 (T28)", "growth_only_no_fall": "HY-W (a)",
    "shrink_only_no_rise": "HY-W (a)"}

def classify(r):
    full, kind = r["declaration"], r["kind"]
    short = full.split(".")[-1]
    if full in NOTES:
        return NOTES[full]
    if r["signature"] == "CHANGED":
        return ("restated (older-encoding hypothesis)", f"{WHICH.get(short, '')}. " + RESTATED_NOTE)
    if r["signature"] == "same" and r["body"] == "same":
        if short in GENERALISED:
            return ("generalised", "Text unchanged; it never used the fixed ray, and `Placement` no longer imposes it, so it now holds for every placement, fixed ray or not. Where a cell form exists it is in Obelisk/Cells.lean.")
        if short in OLDER_UNIT_DEFS:
            return ("unchanged (older-unit bookkeeping)", "Definition unchanged; it now applies to every placement. Content and expression are older units (W-018).")
        return ("unchanged", "")
    raise SystemExit(f"unclassified {full}: {r}")

out = []
counts = {}
for r in rows:
    cat, note = classify(r)
    counts[cat] = counts.get(cat, 0) + 1
    out.append((r["module"], r["declaration"], r["kind"], cat, note))

order = ["new", "restated (older-encoding hypothesis)", "restated (W-054)", "generalised (structure)", "generalised",
         "unchanged in content", "unchanged (older-unit bookkeeping)", "unchanged"]
assert set(counts) <= set(order), counts
lines = ["# Theorem ledger: the seven original modules after TC-030", "",
         "tracker #107 · TC-030 · W-071. Every declaration of `Core`, `StateLaw`, `Geometry`, `Residual`, `Model`, `Coverage` and `Interior` (the declaration index of `.github/scripts/check_proofs.py`, namespace-qualified), compared with the dated copy `theory/proofs/lean/history/2026-10-29-canonicle-originals/`. Generated by `theorems_md.py` from `outputs/20-ledger-raw.tsv` (`ledger.py`: signature = the text from the keyword to the first `:=` or `where`, comments stripped, whitespace collapsed; body = the rest).", "",
         "Categories: **unchanged** (same statement and proof); **restated** (same conclusion under an explicit hypothesis named for what it is, the older-encoding assumption, or a structure restated to a later ruling); **generalised** (same text, but it now holds for more objects because the structure it is about no longer imposes the fixed ray: with free height and direction it holds for any placement, including one made from cells' places at a moment, a construction this record does not define in Lean; `Obelisk/Cells.lean` restates the main ones for cells directly); **removed** (none: no declaration was removed; four structure fields were, listed under their structures); **new**.", "",
         "## Counts", "", "| category | count |", "|---|---|"]
for c in order:
    if c in counts:
        lines.append(f"| {c} | {counts[c]} |")
lines += [f"| **total** | **{sum(counts.values())}** |", "| removed | 0 declarations (fields removed: `Placement.ray`, `Placement.on_ray`, `Agents.cluster`, `Agents.cluster_nonempty`) |", "",
          "Theorem/lemma totals: before " + str(sum(1 for r in rows if r['kind'] in ('theorem','lemma') and r['signature']!='NEW')) +
          ", after " + str(sum(1 for r in rows if r['kind'] in ('theorem','lemma'))) + ".", "",
          "## Every declaration that is not plainly unchanged", "", "| module | declaration | kind | category | note |", "|---|---|---|---|---|"]
for m, d, k, c, n in out:
    if c != "unchanged":
        lines.append(f"| {m} | `{d}` | {k} | {c} | {n} |")
lines += ["", "## Unchanged declarations, by module", "",
          "Same statement and same proof text as the original. Some carry a changed docstring (marked in the module): `Configurations`, `HasState` and `stateless_of_unexpressed` (Core; older units), `Applicable` (Geometry; no referent for cells), and the module headers.", ""]
for m in ["Core", "StateLaw", "Geometry", "Residual", "Model", "Coverage", "Interior"]:
    names = [d for mm, d, k, c, n in out if mm == m and c == "unchanged"]
    lines.append(f"**{m}** ({len(names)}): " + ", ".join(f"`{x}`" for x in names) + ".")
    lines.append("")
(run / "THEOREMS.md").write_text("\n".join(lines), encoding="utf-8")
print(counts, sum(counts.values()))
