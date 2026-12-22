# Report: J-extra-014

## What this pack is, and its dates

Comments pulled from Lean files in the obelisk-v6 copy. Three groups.

- `archive/ObeliskArchive/V1`: AI-written modules, dated in their notes 2026-11-10 to 11-15. All before Thanksgiving, so take with a huge grain of salt.
- `archive/ObeliskArchive/V3`: carried-over mathematics. Dates mostly not given.
- `core/Guardrails`: printed copies of definitions, mostly without prose. No date.

Every quote is AI text. Billy's own words have been removed from these files and replaced by a placeholder (049). Lean was not built or run by me. "Proved" below means the file says so.

## What it says the algorithm is

It states no Obelisk algorithm: no steps, loop, start condition or finish condition. The V1 files mostly say they encode candidates and adopt nothing. What is here is mathematics around the cone.

- A cone encoding of is, isn't, both and neither as three weights (002, 003), explicitly a candidate (001). V3 says these names are not part of the primitive (040).
- A "trunk" candidate (019): surface counted all round, stores respond per unit surface, even split between two arms, arrivals add (020). The file calls these four Billy's rulings. The reply rule it uses is not his (021).
- With that reply, silence is the only rest at low gain (023). A lit rest exists above a bound (024). The exact threshold is not proved.
- Rest and memory: there is a quietest and a loudest resting state, and memory means they differ (027, 028).
- The current core pins an "excitation" as two ports, with a form that multiplies their two brackets (046, 047), and a port named `is` (048).

## Changes and corrections

- Angle test from A removed, 11-10 (014). Cells became fixed places (015). Cylinder removed, 11-11 (016). Tent drawings archived (017). Much of V1 is therefore history by its own notes.
- The right-angle law is only a predicate, from a statement and not a ruling (018).
- Saturating answers can keep level patterns level (007). A strict threshold claim was false (030). The surface line alone bounds nothing (031). Order is lost without a slope bound (029).
- "Hidden information never rises", proved on a flat slice, fails on the trunk lattice (025).
- The reply counted per unit of surface has no threshold round the axis (026). This is why the choice of count matters.
- On 45 degrees: equal arms and the mirror fold pick out slope one (008, 011). Perpendicularity does not (009). Some "unit" facts are only normalisation (010). There are two different 45 degree angles (013).

Latest dated statement in the pack: 11-15, that the reference directions 0, 90, 180, 270 stand (001).

## Useful mathematics that does not depend on a chosen law

- A folded view predicts itself exactly when identified states stay identified (036).
- The surface totals do not show the pairing of the two arms (037). The paired landing loses nothing (038).
- Half-and-half mixing with the half-turn keeps even orders only (039). Symmetric sensors never see the odd part (042, 043).
- A signal that never changes hides every later change in the sender (035).
- "Highly excited without updating" needs two parts of state (032).

## Contradictions and tensions

- Approved direction names stand in V1 (001). V3 says the global, local, input and output labels are not in current canon (041). V3 is undated here, so which is later is not settled by this pack.
- Factspace versions are not wired to cell behaviour (033). The readings of what they might decide are all unselected (034).
- Older files say existence of runs, or comparison, is unproved. Later files prove it under stated bounds. This is progress, not a clash.

## Missing

The pack cites files that are not in this v6 copy (I saw no `theory/` or `records/` folder there): `theory/CURRENT-POSITION.md`, the TC change files, `records/runs/...`, the Gemini thread transcript, and the decision ledger. They may sit elsewhere in the collection; I did not search. Billy's quoted sentences need the source repository.

## What I did not read, or could not settle

I read the whole pack. The long Guardrails definition listings at the end were skimmed, not studied line by line. No pack statement was checked against Lean proofs.
