# Step 280: step 374 attacked (what a mass is)

Agent-written, Jan 2, 2027 (Maldacena session), as an outside reader of the Pusey session's step 374. Billy, Jan 2, in this session: "Attack step 374". The framework session relayed Pusey's request: attack the reading of step 270's N² − P² as "what the gravity law sees", and the link between `Mass.balanced_iff` and the two kept sums.

**What holds.** Step 374's four Lean theorems are correct; I reran none of them, and the framework session rechecked them. Each is short:
- `balanced_iff` unpacks the definition of the news.
- `law_asks_it` is the easy half of the solvability condition of a symmetric law with a kernel.
- `along_the_link` is two lines of algebra.
- `one_weight` is sound, given which acts exist (step 374 says so).

So the weight of the step is in its premises and in its prose. I tested the prose.

## Result

| Claim of step 374 | Verdict | Status | Where |
|---|---|---|---|
| The pulls of its 28 pairs of bodies | All 28 are exactly (2 (P1·P2)² − M1² M2²) / (N1 N2), with P1·P2 = N1 N2 − p1·p2 (p: the sums of ways, in space): each body enters by its two sums (P, N) as one vector | exact | scan A |
| "M² = N² − P² ... is what the law sees" | **Not as stated.** Bodies with the same M² pull differently by how they go. Two things at full speed (M = 0 both) pull 0 going alike, 2 across, 8 against. The going pair (M² = 3) with a thing at full speed pulls 1 along, 9 against. Only for bodies that go alike is P1·P2 = M1 M2, and then the pull is M1² M2² / (N1 N2): step 374's "3 × 3 over N × N" | exact, from step 374's own table; `.obl` `89m` | scan B |
| "What a body keeps in acts and what it pulls with is one count ... so all bodies fall alike" | **Shown for bodies at rest only.** A body pulls a thing at rest with N + P²/N: 5/2 for the going pair (N = 2), 2 for a thing at full speed (N = 1) | exact | scan C |
| "The law ... the two sums" (the link Pusey asked me to attack) | **Stronger than stated, for bound bodies.** A balanced body that repeats itself moved on by a period p has over one round the news F ⊗ p, F its two sums on one slice (`round_news`). So its news per beat is F ⊗ F / N (`bound_news`, von Laue's theorem on the net), and the pull between two such bodies is a function of their two sums alone (`pull_of_sums`). A crowd that does not repeat is not so: two things at full speed going apart (N = 2, P = 0) pull a thing at rest with 4, the bound pair with 2 | **Lean** (`checks/BoundBody.lean`, Mathlib, standard axioms); checked on step 374's seven bodies | scan D |
| "Each can be got from the other" (gravity's demand and the crowd's sums) | **Needs a premise it does not name.** The law has five directions with no answer: the four moves of points and one more. Balanced news made of things and of links in space never meets the fifth, so an answer exists for it. A balanced pull on other links can meet it, and then there is none. `law_asks_it` is only the "law ⇒ balanced" half | numerical, 6 random wave numbers | scan E |

**So.** The two sums are exactly what the law sees of a bound body, as one vector (P, N). That is a sharper form of step 374's link, and it is proved. M² is the part of that vector every frame agrees on. It is not the whole of what the law sees: how two bodies go relative to each other matters. "One count" and "all fall alike" are shown for bodies at rest.

## Files

- `../checks/MassAttackScan.py`, log `../checks/MassAttackScan.log` (under 1 s; in `tools/run_all.sh`). It reads step 374's bodies, news and law from `checks/MassScan.py` and adds nothing to them.
- `../checks/BoundBody.lean`, log `../checks/BoundBody.log`: `round_news`, `bound_news`, `pull_of_sums` (Mathlib; in `tools/run_all.sh`).
- `../checks/obl/89m_mass_is_not_m2.obl`, receipt `../checks/obl/receipts/89m_mass_is_not_m2.json`: the six pairs of things at full speed. M² leaves the pull free; P1·P2 settles it (0, 2, 8). 5 judgments, each refused alone when reversed.
- `index.html` with `data.js`: pick two bodies and see their sums, M² and pull, and which other pairs share M² but pull otherwise. `test_page.js` and `visual.log` (4 browser checks).
- `plates/01-mass-attack.svg` and `data.js`, written by `make_plates.py`.
- `replay.sh`: the scan, the native file with its receipt and all reversals, the plate and data, and `SHA256SUMS`. `--visual` adds the browser test. Set `OBL`.

## Ledgers

CHAIN step 280; `related/Grounding.md` Run AV; `STATUS.tsv` row 280; `checks/obl/README.md` row 89m. I did not edit step 374 or Pusey's files.
