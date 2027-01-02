# Results: the whole system at rest, many places and many patches (tracker #166)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Brief: `brief.md` in this folder. Reviewer named in the brief: starscream (not yet run). Nothing here is adopted. No law is chosen. Nothing is read as activation or measures it, and no held item is given a meaning. The tables, the store law, the response, the drive and the places' relaxation law are assumptions of the encoding and are labelled as such. None of this comes from Canonicle or any other application.

Lean: `theory/proofs/lean/Obelisk/WholeSystem.lean` (960 lines, new, outside the core build). Header: "ADDED candidate encoding, adopts nothing". It imports `SurfaceBook`, `SurfaceLoop`, `InteriorStore` and `CoupledMemory` and changes none of them. Axiom report: `theory/proofs/lean/check/WholeSystemAxioms.lean`. No existing file was edited and nothing was committed.

## The picture first

**Before (C-049).** One place and one patch. The place sends; the patch sends a share back and takes in the rest; what it takes in fills its store; the store sets the share. That pair has three resting states: silent, a divide, and lit.

**After.** Now there are many places and many patches. Any place's sending can reach any patch, and any patch's return can reach any place. Two conditions are enough to fix the shape of the resting states, whatever the wiring:

- every patch only hardens (its share never falls as its store grows);
- every place answers more when more comes back.

Under those two conditions the resting states of the whole stack up in order. There is always a quietest one and a loudest one, and every other resting state lies between them, place by place. Start with no sending and keep applying "what would each place send, given what comes back at rest": you climb to the quietest resting state. Start with the most sending and you descend to the loudest. The whole remembers (one supply, two lasting outcomes) exactly when the quietest and the loudest are different.

When no place's sending crosses into another direction, nothing couples the directions. A resting state of the whole is then any free choice of one resting state per direction, so the surface can hold a different history in each direction. With C-049's pair in each of m directions there are 3^m resting states. In 2^m of them every direction sits at silent or lit.

What changes in the surviving shape: before, there was one pair with three rest points. After, the set of rest points of the whole is an ordered stack with a bottom and a top, and under the direction condition it is a grid, the product of the directions' sets. This is a statement about the shape of the set, not about any volume readout.

## The encoding (assumptions, all stated as hypotheses)

- Finite places `X` and patches `S`. `K x s ≥ 0` is how much of place x's sending reaches patch s. `R s x ≥ 0` is how much of what patch s sends back reaches place x.
- Each patch has C-045's store law with loss, `InteriorStore.storeRate k I λ r σ = k(1 − r σ) I − λ σ`, with `k ≥ 0`, `λ > 0`, and `r` continuous with values in [0, 1] (structure `Patch`). "Hardens" means `r` is non-decreasing.
- Each place has a response `g x`: non-decreasing, with `0 ≤ g x y ≤ G x` for every real `y` (structure `System.Hyp`). The brief did not assume C-044's falling ratio, and neither does this. The bound `g ≥ 0` for every argument is stronger than `SurfaceLoop.Response`, which gives it only for non-negative arguments. A response of that class can be replaced by `y ↦ g(max y 0)`, which changes nothing at non-negative arguments. Because of this bound the drive `f` needs no sign.
- Places move by C-049's law, `e' = τ (g(return + f) − e)` (`placeRateW`). That law is the research session's addition and is used only for "at rest" and in statement 5.
- Encoding tools, not claims:
  - Inside the map, arrivals below zero count as zero (`max I 0`). Only non-negative sendings occur at rest, because `g ≥ 0`.
  - A patch's resting store is chosen with `Classical.choose` from C-045's existence theorem `storeRest_exists`. Under hardening it is shown to be the only resting store (`Patch.restStore_unique`).

The map on sendings is `sendMap e x = g x (Σ_s R s x · ρ*_s(I_s(e)) · I_s(e) + f x)`, where `I_s(e) = Σ_x K x s · e x` and `ρ*_s(I) = r_s(σ*_s(I))`.

## Per statement

Small cases came first (`small_cases.py`, output `small_cases.out`):

- C-049's map, in exact rationals, has the fixed points 0, 1/2 and 3/2.
- Iteration from 0 gives 0. Iteration from the top gives 3/2.
- A random system with 3 places, 4 hardening patches and gain 4: no monotonicity violation in 300 ordered pairs. Iteration gives least 0 and a distinct greatest.

Nothing in the brief was false, with two exceptions: the count in statement 6 needed correcting, and statement 5 is only partly proved.

**1. The rests of the whole are the fixed points of one map: TRUE (under hardening).** `System.rest_iff`. Hypotheses:

- `K ≥ 0`;
- every patch hardens;
- `g x y ≥ 0` for every `y`;
- `τ x ≠ 0` for every place.

Under these, a state (sendings `e`, stores `σ`) is at rest (`AtRest`: every `storeRateW` and every `placeRateW` is zero) exactly when every store equals `restStore` of what arrives at it and `sendMap e = e`.

"At rest" for the places means `placeRateW = 0`, which for `τ ≠ 0` is `e = g(...)`. C-049's relaxation law is used for this and is named as used.

Not covered: patches that soften. Under a softening patch one arrival level can have several resting stores (C-045 item 3), so the reduction to sendings alone needs a choice of resting store per patch. That case is not done.

**2. For hardening patches the map is order-preserving: TRUE.** C-045 item 2 is cited through `InteriorStore.storeRest_mono_light`. The resulting chain:

- `Patch.restStore_mono`: more arrivals give a resting store at least as large;
- `Patch.restShare_mono`: the resting share never falls;
- `Patch.sentBack_mono`: what is sent back never falls;
- `System.returnAt_mono`: more sending gives at least as much return at every place;
- `System.sendMap_mono`: the map is order-preserving.

Hypotheses: `K ≥ 0`, `R ≥ 0`, hardening, responses non-decreasing (for the map).

**3. Least and greatest resting states, reached by iteration: TRUE.** These live on the box `0 ≤ e ≤ G`.

- `System.least_greatest`: the least and the greatest are fixed points, and every fixed point lies between them. Hypothesis: `Hyp G`. No continuity is needed for existence.
- `System.fixed_in_box`: every fixed point is in the box.
- `System.iterate_to_least` and `System.iterate_to_greatest`: `sendMap^[n] 0` converges to the least and `sendMap^[n] G` to the greatest. Hypotheses: `Hyp G`, and every `g x` continuous.

Exactly what is assumed for the iteration: only the continuity of the responses. The continuity of the resting share in the arrivals is proved, not assumed. `Patch.restStore_lip` shows the resting store moves by at most `k/λ` times the change in arrivals, under hardening. `Patch.restStore_continuous`, `Patch.sentBack_continuous` and `System.sendMap_continuous` follow from it.

`System.least_eq_zero`: with no drive (`f = 0`) and responses silent at zero (`g x 0 = 0`), the least is silence.

The general order facts used here are proved by hand: `gfpBox_spec` and `lfpBox_spec` (Knaster–Tarski on a box), and `iterate_bottom_tendsto` and `iterate_top_tendsto` (Kleene on finitely many real coordinates).

**4. Memory of the whole, exactly: TRUE, with the usable form.**

- `System.memory_iff`: two different resting sending patterns exist exactly when least ≠ greatest.
- `System.memory_iff_rests`: the same for whole states (sendings and stores); extra hypothesis `τ ≠ 0`.
- `System.greatest_ne_zero_iff`, the usable form: the greatest is not silence exactly when some non-negative, non-zero pattern `v` has `v ≤ sendMap v`, that is, is returned at least as large as itself.
- `System.memory_iff_undriven`: with no drive and responses silent at zero, memory holds exactly when such a `v` exists.

Hypothesis for all four: `Hyp G`.

**5. Runs keep order: PARTLY PROVED.** The joined two-timescale system is order-preserving in the needed sense. No counterexample exists, because the system is cooperative on non-negative sendings. Proved:

- `System.kamke_store`: with the store at s held equal, more sending never lowers that store's rate. Hypothesis: `K ≥ 0`.
- `System.kamke_place`: with the sending at x held equal, more sending elsewhere and larger stores never lower x's rate. Hypotheses: `K, R ≥ 0`, hardening, responses non-decreasing, `e ≥ 0`, `τ x ≥ 0`.
- `System.bottom_pushed_up`: at no sending and empty stores every rate is ≥ 0.
- `System.top_pushed_down`: at the sending bound `G` with stores `k I(G)/λ` (`topStore`) every rate is ≤ 0.

**NOT PROVED.** The comparison theorem for cooperative systems (Kamke–Müller) is not proved. It is what would turn the facts above into "a run that starts below another stays below it". So these are not proved either:

- a run from the bottom rises to the least rest;
- a run from the top falls to the greatest rest;
- runs that start between the bottom and the least rest converge to it.

These are classical consequences given Lipschitz responses and shares, cited from memory and not checked here. Existence of runs is also not proved.

**6. Directions decouple: TRUE, with a CORRECTED count.** Proved:

- `System.RespectsDirections` and `System.sub` (one direction's subsystem);
- `System.sendMap_sub`: the map is a product over directions;
- `System.fixed_iff_sub`: a pattern is a rest exactly when each direction's restriction is;
- `System.restsEquiv`: an explicit one-to-one correspondence between the rests of the whole and the combinations of each direction's rests;
- `System.card_rests`: the number of rests is the product of the directions' numbers;
- `System.card_rests_pow`: with n rests per direction there are n^m.

Hypothesis: the tables respect directions. A place's sending reaches only patches of its own direction, and a patch returns only to places of its own direction.

**Correction.** "Each direction having two resting states gives 2^m" holds as stated for n = 2. But C-049's pair has three resting states (silent, divide, lit), so m copies of it give 3^m resting states. The 2^m figure counts only the combinations in which each direction is silent or lit. That those 2^m are the lasting ones in the whole is not proved, even though each direction's silent and lit attract within C-049.

**Caveat on C-041 item 5.** That item says strips in different directions meet at most at A, and then only for places at the height of A. A patch at A seen from several directions breaks the hypothesis. The decoupling applies only where the surface away from A carries the patches.

**7. The ledger balances: TRUE for the surface and the stores; the places need an addition.**

- `System.book` builds a `SurfaceBook.Book` from the joined system without changing `SurfaceBook`.
- `book_arriving`, `book_surfaceLine`, `book_returned` and `book_storeRate` show that it fits the surface and the stores. The store is booked in the units `σ/k`, with loss `λσ/k`, for `k > 0`. The book's store rate is then the joined store law divided by `k`.
- `System.book_balances`: the totals balance (`SurfaceBook.book_balance`).
- `System.rest_supply_eq_losses`: at a rest of the whole every store is still in the book. If the places' holdings are still too, supply equals losses.

**What has to be added.** The book's place holds an amount and is charged for what it sends, while C-049's place is a sending that relaxes toward an answer. The encoding has no law for what a place holds (its supply and its dissipation). In `book` they are free inputs, and "the places' holdings are still" is an extra hypothesis of `rest_supply_eq_losses`.

**8. C-049's example is the one-place, one-patch case: TRUE.** `memSystem` has one place and one patch, `K = R = 1`, patch `κ = 1`, `λ = 3/4`, share = store, place `answer 3`, no drive. The share is clamped to [0, 1] by `clamp01`, a tool that changes nothing on [0, 1].

- `memHyp`: it meets `Hyp (fun _ => 3)`.
- `memPatch_restStore`: its resting store is `plainRest 1 I (3/4)`.
- `mem_laws`: for a share in [0, 1], the joined laws are exactly `CoupledMemory.patchE` and `CoupledMemory.placeRate`.
- `mem_fixed_iff`: the map's fixed points are exactly 0, 1/2 and 3/2.
- `mem_rest_iff`: the rests of the whole are exactly C-049's three, for any `τ ≠ 0`.
- `mem_least`: the least is silent.
- `mem_greatest`: the greatest is lit (3/2).
- `mem_memory`: the whole remembers.

## Build receipt

- Host: macOS arm64, main checkout `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD `c2a9ea2e92ae182f13f659b474896ab0d7a53133`, with the new files uncommitted.
- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`); Lake 5.0.0-src+293d5d0. Mathlib was already built locally. Nothing was downloaded, `lake exe cache get` was not run, and `OBELISK_FETCH_CACHE` was not set.
- Commands, from `theory/proofs/lean`:
  - `lake build Obelisk.WholeSystem`: `Build completed successfully (8928 jobs)`.
  - `lake env lean Obelisk/WholeSystem.lean`: exit 0, no messages, so no warnings.
  - `lake env lean check/WholeSystemAxioms.lean`: exit 0.
- Axiom report: 183 declarations, from an environment scan of every constant the module adds (proof auxiliaries and equation lemmas included, code-generation auxiliaries left out). Two of them are equation lemmas generated here for other modules' definitions: `InteriorStore.plainRest.eq_1` and `SurfaceBook.Book.totalRate.eq_1`.
  - 163 depend on `propext`, `Classical.choice`, `Quot.sound`;
  - 1 on `propext`, `Quot.sound`;
  - 8 on `propext`;
  - 11 on no axioms.
  - No report names `sorryAx`. The module has no `sorry`, no `admit` and no `axiom` declaration.
- Wall time 2026-11-12T05:21:53Z to 05:22:07Z (module already compiled).
- Log: `build.log` in this folder, SHA-256 `bd3a018e9cc6b383c73448459ddd26217825377384282f3ce6a6ae6dd8fa2831`.
- File hashes (SHA-256):
  - `Obelisk/WholeSystem.lean`: `783c05a95ad2557d5ff828896086af5361fe5bd88fd5c1c96d42906748840496`
  - `check/WholeSystemAxioms.lean`: `d1730bdf0288f5ac0a2249ce7e52f30397ed9f89982e848acba1a71ec6ece702`

## How to check

From `theory/proofs/lean`: run `lake build Obelisk.WholeSystem`, then `lake env lean check/WholeSystemAxioms.lean`, and confirm that every line names only `propext`, `Classical.choice` and `Quot.sound`, or nothing. The small cases: `python3 small_cases.py` in this folder.

Proposed step for `theory/proofs/reproduce.sh`. It is not added, because the brief forbids editing existing files:

```sh
echo "project-build: compiling out-of-root module WholeSystem (tracker #166)"
lake build Obelisk.WholeSystem
echo "axiom-report: check/WholeSystemAxioms.lean"
lake env lean check/WholeSystemAxioms.lean
```

## What this does not establish (not done)

- **Statement 5's run comparison** (Kamke–Müller) and the convergence of runs from the bottom and the top. Only the cooperative condition, the bottom pushed up and the top pushed down are proved.
- **Stability** of any rest of the whole, including whether the 2^m silent/lit combinations are the lasting ones.
- **Existence of runs.**
- **Softening patches.** Statement 1 assumes hardening, and so does everything that uses `sendMap`'s order.
- **Least and greatest under decoupling.** That the whole's least and greatest are the combinations of the directions' least and greatest follows from `restsEquiv` preserving order, but it is not stated as a theorem.
- **The concrete 3^m count** for m copies of C-049 is not computed in Lean; only the product formula is.
- **The places' holdings in the ledger**: see statement 7.
- **The `reproduce.sh` step**: not added.
- **Review**: not done. No independent review has been run.

STATUS: done, not run: Kamke–Müller run comparison (statement 5 proved only as the cooperative condition), independent review, reproduce.sh step (existing file, not edited)
