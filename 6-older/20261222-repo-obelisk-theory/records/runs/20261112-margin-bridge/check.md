This is an independent check by a general agent (a subagent run for the session `58aa4fb9`). It is not the project reviewer's (starscream's) review, which is still held until a commit (`review.md`).

# Check: margin bridge, first and second pass (tracker #196)

Agent-written 2026-11-12, tracker #196. I did not write any of the work checked here. Nothing here adopts or rules on anything. The files are uncommitted; what I checked is pinned by the hashes at the end.

## Verdict

**Sound with corrections.** Every saved output reproduces byte for byte, the closed forms are right, the Python cone model matches C-058's `coneSys`, and the Lean file checks cleanly and says what the record says it does. But one stated condition is false (finding 1 below), one regime boundary is wrong and one result left out (finding 2), and findings 6 and 7 of `RESULTS-2.md` claim more than one encoding at one lattice size can carry (finding 3).

## Findings, most serious first

**1. The "immunity" condition in RESULTS-2.md finding 3 is false.** The sentence: "the six patches tested split exactly as γ > 1 + κ/k predicts: those above are never tipped up to intensity 200, those at or below are". It matches the 18 cells only because of the grid. For wear κ = 0.25 and 1, every patch tested (γ ≥ 2.8) is above 1 + κ, so 12 of the 18 cells test nothing. The κ = 3 column brackets the boundary only between γ = 4 and γ = 5. Patches the condition calls immune do tip, at every intensity and hold time I tried (probe `dyn1.py`, `dyn1b.py`; intensities 50, 200, 2000, 20000; holds 400 and 4000; release up to 4000):

    gam 4.05 kap 3 (predicted immune): TIPPED at every setting
    gam 4.2  kap 3 (predicted immune): TIPPED at every setting
    gam 3.2  kap 2 (predicted immune): TIPPED at every setting
    gam 3.35 kap 2 (predicted immune): TIPPED;  gam 4.3, 4.4, 4.5 kap 3 and gam 3.5 kap 2: survive

The mechanism: the session's own argument is right that the place keeps sending under the attack (for γ = 4.2, κ = 3 the attacked state is share 0.250, sending 0.200). But that state lies below the divide of the unattacked patch (share 0.2535, sending 0.2546), so the patch goes silent once the attack stops. The derivation looks only at the state during the attack and not at which side of the divide it leaves the patch. The true boundary is between γ = 4.2 and 4.3 for κ = 3, and between 3.35 and 3.5 for κ = 2. *Correction needed:* drop "exactly as … predicts" and "agrees with all eighteen cells". Say that γ > 1 + κ/k is necessary for the place to keep sending under an unbounded opposing light, and that surviving the release also needs the attacked limit (share k/(k+κ), sending γ − (k+κ)/k) to lie in the unattacked lit basin. Qualify the heading "cannot tip a settled patch at any intensity", and the row "one form makes settled patches immune" in "Where the limits now stand", the same way.

**2. RESULTS-2.md finding 6 has a regime boundary wrong and leaves out a result.** (a) "Below gain 8 nothing stays lit" was never tested: the saved run starts at gain 8 for q = 0.2. My probe (`dyn2.py`, `dyn3.py`) finds a lit state at q = 0.2 and gains 7.5, 7.75 and 7.9, with a dark stretch that stays at each. There is no lit state at 7.0 or 7.25. Fronts stay from 7.5 to 8.75 and every hole heals at 9.0. So "at gain 8 to 8.5" should read "about 7.5 to 8.75 (grid 0.25)", and "below gain 8" should read "below about 7.5". (b) The saved `pass3_local.out` shows that at q = 0.5 no setting tried held a front: there is no lit state up to gain 9.2, and everything heals from 9.5. The record does not mention this. My probe finds a front at q = 0.5 only at gain 9.3: there is no lit state at 9.25, and the cone heals at 9.35. *Correction needed:* state both points, and say that the band of gains where damage lasts narrows sharply as q grows.

**3. Findings 6 and 7 of RESULTS-2.md overreach.** The persistent dark stretch behaves like the known pinning of fronts on a discrete bistable lattice ("propagation failure"). That phenomenon is in the literature I recall, Keener 1987 and Erneux and Nicolis 1993; I recalled these and did not check them, and `SOURCES.md` does not name them. On that reading the band should shrink as coupling reaches across more cells, and it does (`dyn3.py`):

| lattice | q | band of gains where an 8-cell (one third) dark stretch stays |
|---|---|---|
| 24 cells | 0.1 | at least 7.0 to 9.0 (every gain tried) |
| 24 cells | 0.2 | 7.5 to 8.75 |
| 24 cells | 0.5 | about 9.3 only |
| 36 cells, same loss per unit length (q = 0.2^(2/3) = 0.342) | 0.342 | 8.75 (9.0 not healed to 1e-3 after 3000, nothing dark; 8.5 no lit state; 9.5 heals) |

So on a finer lattice the regime where "damage is local and lasting" sits in a narrower band just above where a lit state first exists. Whether it survives further refinement is open. One point in the finding's favour: at gain 8 and q = 0.2 the front also stays at an uneven split (p = 0.6 and p = 0.7). Three more points. (i) "Will's statement of 2026-11-12 therefore favours loss that grows with distance out, or a medium that lands casts on nearby cells" goes beyond the evidence and leans on an open choice of the theory (C-042, C-054, C-067). At most it is compatible with one encoding, in a band of gains that narrows as the lattice is refined. (ii) "Will's own words for the idea" over-attributes. His turn 8 (ledger row `dec-20261110-12-gemini-thread-his-statements`) is about the work it takes "to counteract diffusion before the light reaches the surface". The construction also weakens what a place hears back, and that part is the agent's own. (iii) "'opposition chips away at the adjacent space first' … are what the lattice does": the lowest single-cell threshold is at the slice's end cell (0.145), not beside the dark stretch (0.219), and repeated attacks moving outward were not run. *Correction needed:* replace "favours" with that statement of compatibility, credit the attenuated hearing to the agent, and add the pinning prior art and the refinement result. *Cheapest test that could overturn findings 6 and 7:* refine further at fixed loss per unit length (48 cells, q = 0.2^(1/2)), scan the gain in steps of 0.05, and see whether the band closes. Then run one smearing medium.

**4. RESULTS-2.md finding 2's heading overstates.** The heading: "The margin does not depend on how opposition is written." What holds is the ordering. The threshold divided by m runs 0.34 to 0.54 (removal), 0.36 to 0.62 (drowning) and 0.48 to 0.85 (light at wear 3), and the ratio changes with m (`pass2_tests.out`, part B). The six patches differ only in γ, so ordering by m is the same as ordering by γ, and any quantity that rises with γ passes this test. *Correction needed:* reword the heading as "the order of patches by their margin survives every encoding that can tip".

**5. RESULTS-2.md finding 4's second half is fixed by construction.** The sentence: "Committing to the most built patch, it tips none at any of those budgets." The most built patch has margin 3.25, and every budget is 2 or less. The loop also stops after the first commitment that fails (`pass2_tests.py` line 121). Given a > m, no other outcome was possible. *Correction needed:* say that this outcome follows from the budgets chosen.

**6. Known results are stated more strongly than `SOURCES.md` allows.** In `RESULTS.md` ("What is new") and `RESULTS-2.md`, the sentence reads: "Ritchie and Sieber … give an inverse-square law … from which a least effort near twice the threshold follows for small excess." `SOURCES.md` finding 1 says that this arithmetic is its own, not the source's. It also says the law "holds only for small R and slow forcing, so it does not reach R of order m", and the optimum is at R = m, so "follows for small excess" contradicts the source check. The quotation came through the fetch tool and is not guaranteed verbatim. `SOURCES.md` also notes that for nerve stimulation the record's effort measure (intensity × time) is least at infinitely short pulses, so there is no interior optimum. And "The margin is what the nerve literature calls the rheobase" goes further than `SOURCES.md`'s "different in kind". *Correction needed:* say "is analogous to the rheobase", and "extrapolating that law past its range would put the least effort at twice the threshold".

**7. The in-place corrections in `RESULTS.md` do not cover everything `SOURCES.md` found.**
- The "Persists" row (Mori et al., wave-pinning) is not marked narrower. `SOURCES.md` row 5b says it has one chemical pool and no opposing sides, and that "neither side can carry it" is the record's own reading. Pass 3's lasting stretch also comes from a different mechanism (lattice pinning; the model has no conserved pool).
- Miller and Krosnick: `RESULTS.md` says "abstract read" and states a two-sided result ("the opportunity raised returned postcards and the threat did not"). `SOURCES.md` row 6 could read only excerpts of the abstract, and it verified the threat-contributions half, not the postcard half.
- Goentoro et al.: `SOURCES.md` records a conduct lapse and asks that the row be treated as secondary until the head decides. `RESULTS.md` cites it without a note.
- `RESULTS.md` line 91 still gives Riker in the session's recalled words ("both abandon it"), next to the corrected wording at line 55.
- The source list still says "Abstract read" for Konrad–Kovenock and Sootla et al., both now read in full by `SOURCES.md`.

The first-pass sentences that rest on unread sources are already hedged in the text ("not opened", "recollection … not checked"). The spiral of silence is cited as not opened, and Hillygus and Shields as not checked; neither carries a claim.

**8. Smaller errors in RESULTS-2.md finding 6 and in `pass3_local.py`.**
- "at four or eight cells in, none up to intensity 400" counts from the script's "edge", cell 6, whose share is 0.003. The same bullet counts from "the first fully lit cell", cell 8. Counted from cell 8, the cells meant are 2 and 6 in.
- "Two or more neighbouring cells wiped stay down as a hole" and "one cell at the end … does not come back": those cells settle near share 0.1 and are not dark (the output prints "0 dark").
- The `pass3_local.py` docstring no longer matches the code. Part c's question was rescored (the printed header says so; the docstring does not). Part e does something different from what the docstring says. Part f is not in the docstring.

**9. Small errors in `RESULTS.md` finding 1 and in the numbers.**
- "Lit states exist exactly when m ≥ 0" needs γ > 1, which the Lean theorem assumes. Counterexample: k = 4, λ = 3/4, γ = 1/10 gives m = 3/50 > 0, yet both roots in e are negative (exact check, `exact.py`). This does not matter at the record's k = 1. At m = 0 the two states are one double root.
- "undone to within 1e-12": the saved value at γ = 2.8, T = 50 is 2.2e-12.
- "m to within 1 per cent": the saved ratio is 1.0100.
- The second-pass run times ("about ten minutes", "about five minutes") were 17 s and 32 s here, with all four scripts run at once on 10 cores. `margin_test.py`'s docstring says "about a minute"; it took 12 s.
- "it moves most under a small push" (p = 0.7, low end): the largest value is at cell 3 (0.371), not cell 0 (0.357). The pattern still holds loosely.
- Two output labels are cut off: "wear 0.2" means 0.25, and the pass-3 gains printed 9.2 and 9.8 are 9.25 and 9.75.

**10. Standing (question 6): mostly in order.** Nothing is presented as adopted. Will's typed words are treated as statements, not rulings. The Lean note keeps what is proved apart from what is numerical. The law that effort goes where it changes the outcome most is called a hypothesis with tests (`RESULTS.md` line 66). The exceptions are those named in findings 1 (a false derivation presented as agreeing with everything) and 3 (the "favours" sentence and the attribution to turn 8).

## What I reran or checked, and what matched

- **All four scripts, rerun to a scratch folder** with `package/.venv/bin/python -I -B -u`. I added `-B` so that no `__pycache__` is written. With `diff`, all four outputs are identical to the saved `.out` files. No `__pycache__` folder exists in the run folder before or after my runs. `review.md`'s point 3 refers to one that is not there now.
- **Closed forms, in exact arithmetic** (`exact.py`, with `fractions` and 60-digit `decimal`):
  - the discriminant identity k²(γ+1)² − 4k(kγ+λ+a) = 4k(m − a) holds on a rational grid, so real roots exist exactly when a ≤ m;
  - at γ = 3, k = 1, λ = 3/4 the roots are 2/5 and 2/3, with sendings 1/2 and 3/2, and m = 1/4;
  - the shift per unit push (1/(2√m) + ρ)/(γ + λ) at k = 1 matches a high-precision difference to 1e-34 at six values of γ (and I derived it by hand).
- **Every number** in the "Findings first" sections of both RESULTS files was compared with the saved outputs. Apart from findings 2, 8 and 9 above, they match:
  - T1 to T4;
  - part B ratios;
  - share 0.854 against 0.844;
  - part A budgets and probe displacements;
  - 0.2503;
  - 1 of 8 and 2 of 12 come back, 3 of 12 do not;
  - 3, 7, 10, 12 for E2;
  - 52 and 20 per cent;
  - E3 (a) to (c);
  - pass 3's 0.145, 0.219, 0.32 to 0.35, 0.0098, 0.0115 and 0.0084.
- **Fragility probes**, all held:
  - 3 of 12 is the critical set at hold 600 and 3000 and release 1500 and 6000; 2 of 12 come back, also under sustained attacks of 0.5 and 2 for 3000;
  - p = 0.7: 8 low-end cells come back and 3 high-end cells bring the cone down, at hold 3000 and release 8000;
  - pass 3's thresholds: 0.2187 becomes 0.2179 and 0.1450 becomes 0.1442 with a five times longer hold, and they do not change with release 8000;
  - interior cells 10 and 14: at 400, held 2000 and released 8000, the lasting change is 2e-16 (undone at a 1e-4 tolerance too);
  - the front, the 2-cell hole and the end-cell loss change by less than 1e-15 over a further 30000.

  The cone model is monotone (cooperative), so the bisections are valid.
- **Model match (question 2).** `Cone` agrees with `coneSys` in `ConeWithStores.lean` term by term:
  - places (i, j) with j ≤ i (`Place n`);
  - weight 1 or 1/2 (`tri`);
  - p to the down cell i and 1 − p to the across cell j (`castK`);
  - return weight `coneK/(sc·n)`;
  - uptake `kap = keff/(sc·n)`, so `kEff = sc·n·κ = 1`.

  Gain 6 is γ' = 3 by C-058 item 3. "Rim" for the high-index end at p > 1/2 is supported by C-062 item 4 and by `mid n k = (k + 1/2)/n`, which rises with k. C-062 is about the loop without stores; with stores the lean is shown numerically only.

  `LocalCone` does what its docstring's model paragraph says. Its normalisation N = (1+q)/(1−q) is the attenuated count of places landing on an interior cell, and with level sending it gives κL = e/2 as in pass 2. But the hearing is attenuated too, so the actual lit state is not level, and an interior cell does not see what it saw in pass 2. Pass-3 gains therefore cannot be compared with pass-2 margins. The normalisation also makes the end cells weaker, since they have neighbours on one side only. It rescales the gain and does not by itself create locality. It does not bias the conclusions beyond that, except that "at a boundary" mixes the slice's two ends with the edge of a dark stretch.
- **Lean (question 4).** `lake env lean …/lean/MarginFacts.lean` from `theory/proofs/lean`: exit 0, 18.7 s, no errors or warnings. 37 `#print axioms` lines, each exactly `[propext, Classical.choice, Quot.sound]`. No `sorry`, `admit`, `native_decide` or `axiom`.

  `s1_exists_iff`, `s2_chain` and `s3_attacked_lit_returns` state what RESULTS-2.md finding 1 says (S3 only at the record's values, about any given run). The record says plainly that the attacked dynamics are numerical, and that this is a scratch check outside the build.

  One small point: `lean-RESULTS.md`'s "Existence of runs is not proved" is local to `CoupledMemory`. C-049 records that runs of the worked example exist (C-060 item 8, C-063 item 6).

## What I did not check

- Any source itself: no network was used. Source claims were compared only with `SOURCES.md`, and the two pinning references in finding 3 are from memory.
- The arXiv and OpenAlex searches.
- C-042, C-054 and C-067 beyond their titles.
- The Gemini transcript beyond the ledger row's quoted turns 8 and 41 to 43.
- Whether the probes' new boundaries hold on finer gain grids, or beyond 36 cells.
- The tracker.

The probe scripts and their outputs are outside the repository:

- `/private/tmp/claude-501/-Users-will--claude-spares-spare-Bbvwqs/58aa4fb9-809d-41b4-8004-f02b14393fd5/scratchpad/check/probes/exact.py`
- `/private/tmp/claude-501/-Users-will--claude-spares-spare-Bbvwqs/58aa4fb9-809d-41b4-8004-f02b14393fd5/scratchpad/check/probes/dyn1.py`
- `/private/tmp/claude-501/-Users-will--claude-spares-spare-Bbvwqs/58aa4fb9-809d-41b4-8004-f02b14393fd5/scratchpad/check/probes/dyn1b.py`
- `/private/tmp/claude-501/-Users-will--claude-spares-spare-Bbvwqs/58aa4fb9-809d-41b4-8004-f02b14393fd5/scratchpad/check/probes/dyn2.py`
- `/private/tmp/claude-501/-Users-will--claude-spares-spare-Bbvwqs/58aa4fb9-809d-41b4-8004-f02b14393fd5/scratchpad/check/probes/dyn3.py`
- `/private/tmp/claude-501/-Users-will--claude-spares-spare-Bbvwqs/58aa4fb9-809d-41b4-8004-f02b14393fd5/scratchpad/check/probes/dyn4.py`

## Files read (SHA-256)

    fa5d30db6f7f8016e2d824c343767f2346b444e46bf8d452b3aa4d0be7db544f  records/runs/20261112-margin-bridge/RESULTS.md
    917ebf19c4a3fc48af136f195a7ae9a498ad7b49b87303581b6850efd2115d8c  records/runs/20261112-margin-bridge/RESULTS-2.md
    8af4e0010ccac52f29d8aa7163074e7db2ab5796615e039869ccd276f12a13ed  records/runs/20261112-margin-bridge/SOURCES.md
    e6274fd05f8bbac4dc4ea61c1b59b64ef8030a194359e5f44260bf409f092c43  records/runs/20261112-margin-bridge/margin_test.py
    df6b65ad220a25c525f6f2052e8504df169c2a8b192b8ca87ea95963da454a91  records/runs/20261112-margin-bridge/margin_test.out
    048dc87f06e8a186ed1724a9bab160387d87a258f6618d45331b4701d252b6fc  records/runs/20261112-margin-bridge/pass2_tests.py
    6b1ce474e7b8f27c7521b42bca6df9fcad2ad9ef868f103d8457c5144f5b93fa  records/runs/20261112-margin-bridge/pass2_tests.out
    5fa7e7aba926324e8baa4cad3cfbd546c6385385184c384fdd4be9b61b62dcf2  records/runs/20261112-margin-bridge/pass2b_cone.py
    cd632763e9f36a4f60c11a4adeb2d8a5e7b3d2f48320f523d874e7230a674792  records/runs/20261112-margin-bridge/pass2b_cone.out
    0583043d87cba4e4a5abadc05a66ba69f4745fc72e54af0f6a26b9ed106c55b6  records/runs/20261112-margin-bridge/pass3_local.py
    a7f7add3adee186c8305934ed8597b4c13f4b043dacb152ff720df8247c870f2  records/runs/20261112-margin-bridge/pass3_local.out
    94798a1caeee7df60920508b473601f3e7faf5c6b0af4d6665b490b612428306  records/runs/20261112-margin-bridge/lean/MarginFacts.lean
    21767692953bcc3a6de2dc1609f26a2f8fc2a323b8248fa26331ce548d188ae3  records/runs/20261112-margin-bridge/lean/lean-RESULTS.md
    f91d62b66c9da02996308406640baf7d266014f66d7083077ad955270460cdc8  records/runs/20261112-margin-bridge/review.md
    8e56d58500cc4fa3b51bcb07de0892edffaf584b639f0fcce318d292ba0f1f2b  theory/conjectures/C-049-memory-from-the-loop.md
    70d30f6b3d50045d022dea378e98d633005cb7fb8154cf37af3bb9e003b76db0  theory/conjectures/C-051-sharpenings-of-the-records.md
    e1a78120670ffadad716cc243e4ee21e21c0803acec1cab5e8dfe993351e8295  theory/conjectures/C-058-the-cone-with-its-stores.md
    754d6ba5fd25eed1c13b1b98e83e59e3824f5f4dec73946b16f400f0b4fded13  theory/conjectures/C-062-the-cones-lit-state.md
    3f832550299ff2bb1032e661f8d595fb3194fc162dc643dbd7a10f6004678800  theory/proofs/lean/Obelisk/CoupledMemory.lean
    c52ea0c54f9de0a181648be1bc5229957f552bc57d5e7ef4dd230b1e00d2ad14  theory/proofs/lean/Obelisk/ConeSwitch.lean
    8ade5a84e1be29cd9fcafc4bf58a1aabba720d207af7258f416348b1f883e99b  theory/proofs/lean/Obelisk/ConeWithStores.lean
    2dc53368f7e4ea866ac9d1299ab7e31569f22a33f25f6f15c6af87d976ff9d66  theory/proofs/lean/Obelisk/WholeSystem.lean
    23d5b4fe65cde4eadbe0fbcd29cdee493ea1ddad392c4e5745a6bcdebfb438e5  research/history/decisions.jsonl

The `RESULTS-2.md` and `lean-RESULTS.md` hashes differ from those in `review.md`'s snapshot (5e28… and 76c9…): both changed after the reviewer looked. `WholeSystem.lean` was hashed but only its role through `ConeWithStores.lean` was read.

STATUS: check done, sound with corrections; not run: any source, finer gain grids, lattices beyond 36 cells, a smearing medium; not the project reviewer's review (tracker #196)
