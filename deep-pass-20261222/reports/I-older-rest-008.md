# I-older-rest-008: run records from the old obelisk-theory repo

## What this pack is

Engineering records from 27 October 2026, all from `archive/records/runs/`. Most of it is checks on checks: Lean axiom reports, test scripts, a documentation checker, long logs. Also one synthetic study of position blur, and one piece of advice on a protocol choice. Everything predates 26 November, so take it with a huge grain of salt. Almost all of it is AI-written.

## What it says about the algorithm

It states no procedure for Obelisk: no steps, loop, start condition or finish rule.

It does show the geometry in use at that date.

- The cone is a 45-degree self-dual cone running from the reference point A past a base. The bounded solid is a truncation of it (002).
- The "dual interior" of a state is the set of cone points that pair non-negatively with every cell's place (001). This construction adds no drawing rule and does not compute A from the cells (003).
- The "gap" is how much the convex hull grows when a cell is added, under three candidate drawings: tent, sweep and sector. A "reading" is the change in that gap between two records, positive when it shrank (019, 020, 021).
- The law that moves cells was declared synthetic, for test worlds only. The speed law and whether activation enters were unmade choices (018).

## Origins of later ideas

- **Cone.** Surface as fit, apex as the fixed reference, distance as clash (011). The surface is not the reference point, but distance from it can still be measured. These are Billy's words as quoted, ruling W-023, 22 October (009, 010).
- **Compatibility.** It is not entailment (012). Fully incompatible means unplaceable, not very far (014). The reference configuration is distinct from the present one and from A (013).
- **Language.** "Expression" was renamed to "cell" in the theory headings (004, 005, 007). A later change note is titled "expression outside quotation" (006). This is a dropped term worth tracing.
- **Force and motion.** Only the synthetic gradient law appears (018). One contract phrase still says a theory-level agent is "attractor-based" (008).
- **Charge, otherness, record test, recovery, memory, the 32 words:** nothing here.

## Changes and corrections

- TC-020 renamed headings, TC-022 fixed place(e) to place(c), and TC-023 added a qualification with one formula (004 to 006). TC-023 is the latest theory change seen in this pack.
- A blur-study review withdrew two overstatements. The tent drawing's upward bias is guaranteed only for unprojected blur (022). "All 72 places beyond 3 standard errors" was false for the sector (023).
- Whether the sector drawing beyond radius root two is the intended one was left open (024).
- Synthetic blur flips the sign of some readings (025). At blur 0.05 the reported rates were about 5 percent (tent), 9 percent (sector) and under 1 percent (sweep).

## Results claimed proved

- Lean built. The reports name only three standard logic axioms (027). Examples: only the slope-one round cone is self-dual (028), and an apex right-angle theorem (029).
- Limits, stated by the records themselves: an axiom report does not show the definitions mean what the theory intends (026). The proof checker is textual and does not compile Lean (030). A forged change citation would pass the checks (034).
- Seventeen hypotheses were unapproved: fifteen "proposed", one "refuted", one "insufficient-evidence" (031, 032). Rebuilding the register would retire all 17 rows. That decision was left to Will (033).

## Dropped or undecided ideas

- How to measure a request for change (size of change, or fit with the reference) was left to Will (015).
- "Leave requests off the distance measure" was offered and costed, not adopted (016).
- The readers-agreement test was expected not to pass either way; these were simulation figures only (017).

## Contradictions

- Run notes often still say "uncommitted" after the work was committed. Reviewers flagged this.
- The register check stayed red (stale) throughout, so the overall check exit code never showed new failures.

## Missing files (pointers)

`theory/THEORY.md`, `theory/CURRENT-POSITION.md`, `theory/APPROVALS.jsonl`, `theory/CLAIMS.jsonl`, `theory/changes/TC-020` to `TC-023`, the ratification-reader `PROTOCOL.md`, and the canonicle `experiments/register/` records (031). Some may be elsewhere in the collection; I did not look.

## What I did not read or settle

Every line of the pack was displayed. I skimmed the long numeric tables, repeated test logs, Lean build warnings, Python tracebacks and near-identical JSON output rows. I did not check any result, run Lean, or open files outside the pack, other than to verify quotes. Claim ids above are the last three digits of `I-older-rest-008-NNN`.
