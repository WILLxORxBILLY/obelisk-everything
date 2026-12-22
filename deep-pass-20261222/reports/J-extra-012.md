# J-extra-012 report

## What this pack is
- Text pulled from Lean files in the obelisk-v6 repository copy. It is mostly comments and printed definitions that appear nowhere else.
- Three parts: v6 "Substrate", scattering and transport modules; the archive's guard files (long printed definitions from v1 and v3); and v1 module headers and docstrings.
- The file headers carry no archive date. Notes inside run from 2026-10-22 to 2026-11-15. All of it predates Thanksgiving, so take it with a large grain of salt.
- Almost everything is AI-written. Billy's quoted words were replaced by a marker (002). Only a few fragments survive (011, 012).

## What it says about the algorithm
This pack states no Obelisk algorithm, loop or finishing condition.
- The v1 modules call their definitions agent encodings that adopt nothing (003).
- The archive is not stated on the live primitives, and the live libraries do not import it (001).
- The cone-dynamics law is "a hypothesis under test" (015). Its specification is not in this pack (052).
- In the attraction module, the only motion law named is a synthetic one for test worlds, and it is not encoded (009).

Candidate pieces that look like steps of a mechanism:
- A gated step: update persuadability, then slide each element by a product gate (037).
- The persuadability update: fatigue decay, relax to a resting gate, open by excitation (019).
- Held versions change only through persuasion by a linked element (035, 036).
- A switch: a self-sustained state exists exactly when gain × share returned × largest round-trip value exceeds one (004).
- A window reading: absent, inoperative, unsigned, or L2 times L3 (038).

## What it adds, changes or corrects
Model changes recorded in the notes, latest first:
- 11-13: the surface adds what arrives by the two arms, reported as Billy's answer (024). ConeDynamics left the build (017).
- 11-11: a cell is a fixed place; turning or moving cells is withdrawn (010, 011). The cylinder is no longer part of the model (013).
- 11-10: the angle test from the apex left the theory (007). The tent and drawing rules were archived (008). "Nothing inside the cone" was withdrawn (014).

Corrections to claims:
- A review found 17 of 70 cone-dynamics theorems rest on ruled-out bases (016). Some are true by construction (018).
- Briefs were wrong on lossy media (005), small smearing lattices (006) and a continuous-time floor (051).
- A UNIFIED gate condition admits a negative gate (020).
- A candidate "gain strictly below one" is false as worded (049).
- Mirror theorems hold only at zero chirality, not the Python default (021). The code accepts inputs that push persuadability out of range (022). A zero-persuadability cell still affects neighbours (023).

Results with their limits:
- Cone facts: arms are equal only at 45 degrees (034).
- What fixed places can know of the cone's inside is only a weighted resultant (026). This rests on the retired angle test. Back-action is open (027).
- Half-turn collapse erases at most one bit per unit at a pair (030, 031). The module says none of Billy's "charge" sentences is proved as he wrote it (032).
- Shared information never rises under an independent two-walker law (025).
- v6: probing only "compatible or not" needs 2^n − 1 questions; coordinate probes need n (040, 042). This is not a win over classical arithmetic (041).
- v6 square law and spin factor use added structure (043, 044). Volumes and tunnelling are declared readings (045, 046).

## Contradictions and tensions
- Cells could turn and move (10-22 answers), then were fixed (11-10). Many Lean results still move them (010).
- Cylinder: a ruling on 11-10, removed 11-11 (013).
- The drawing rule was "not selected" between shadow and sector (033). The drawings were later archived (008).
- Older docstrings attribute a distance-from-A ruling to Billy. A later note says that wording was an agent's paraphrase.

## Pointers to files not here
`theory/APPROVALS.jsonl`, `theory/changes/TC-020, TC-032, TC-035, TC-036, TC-037`, `records/runs/...`, `PROVED-archive.md`, the Python `IntegratedField`, and the dynamics specification (052). Some may exist elsewhere in the collection; I did not check.

## What I did not read or could not settle
- I read the whole pack. The long printed-definition blocks (mostly ArchiveGuardrails V1) were read quickly, as similar rows. I did not study each definition.
- I ran no Lean and checked no proof. "Proved" means only that the comment says so.
- I could not recover Billy's redacted words.
