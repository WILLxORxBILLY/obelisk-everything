# W4 attack on C06: "The erasure law and the sign law that A10 gives it"

**Status: PROPOSED research review. Nothing here is Obelisk theory.** Attacker did not build the finalist. Files attacked: `W3/C06.md`, `lean-test/Obelisk/Deep/F2.lean`. The finalist's files were not edited.

**Verdict: REPAIRABLE. Score after attack: 5/10.**

---

## 0. In plain words

The Lean is sound. It builds, has no `sorry`, uses only the three allowed axioms, and its statements say what the dossier says.

The mathematics is shallow, though.
- The "erasure law" and the two-sided certificate just say that a rule which never shrinks when given more also never shrinks the volume when given more. That is the definition of a closure operator, read off.
- The sign law under hull and shadow is short. DomResp is defined to be exactly the property the proof needs, and A10 supplies the rest.
- The reach rule is the causal past of 2+1 Minkowski space (PW4; L07 says so itself). The dossier's prior-art table leaves this out.

The fork is the most interesting item. Its "observable" claim is overstated. Given the places, anyone can compute both rules' gaps, so no observation separates them. A test exists only if a system has an envelope measured independently, and that is an ADDED mapping.

Several assumptions are used but not labelled ADDED. The most important: the same drawing rule draws both records, and content identity is tracked across records.

---

## 1. Ruling conflicts

| # | Finding | Severity |
|---|---|---|
| R1 | **No drawing rule, n, driving law or measurement is selected.** The closure class, the DomResp class, shadow and reach are labelled as classes or candidates. Every result quantifies over all `Normalization`s. Nothing computes or sets A (S41). | none |
| R2 | **Internal motion (S34).** Consequence 5 says "no content moves in height or direction, so any motion of the aggregate ... is carried by turnover". That rests on the A10-across-moments reading, which the dossier itself flags as unconfirmed. If Will confirms it, S34's "directional circulation" cannot be carried by any single content. That is a substantive narrowing of an open conjecture. It must be put to Will as a **conflict risk**, not listed as a consequence. | medium |
| R3 | **"Same two records" (fork, plain text).** Under S44/G16/G13, a record shows *a* gap. The same two records cannot show a reach gap and a hull gap at once. What is meant is "the same two states (sets of places)". The wording conflates the record (instance, S25/S26) with the state (S47). | low |
| R4 | **S46/G04.** `Sedimentary` is indexed by ℕ (step-by-step moments). S46 lets each application choose continuous or step-by-step moments. The window result only needs `Encloses` between the two end states, so it should be stated over any ordered moments. | low |
| R5 | **§12/S50 admissibility.** `gapOf Dr` is called a gap for *every* `ClosureOperator (Set Point)`. A general closure need not keep the state space in the slab (A7), measurable, or finite (A8). For such a Dr, `gapOf` is not a residual volume in the sense of D3/S50. The theorems stay true, but "every closure-type rule" should read "every closure-type rule whose drawn sets are admissible state spaces". | low |

No conflict with S10–S52 wording, the approved text or CANON §0 rules 1, 2, 4, 5 or 6 was found beyond these.

## 2. Hidden laws and unlabelled assumptions

1. **The same drawing rule at both records.** The certificate, `two_routes_window` and the fork all set `gapStart = gapOf Dr (…S₀)` and `gapStop = gapOf Dr (…S₁)` with **one** Dr. No ruling says the drawing rule is fixed across the moments of an invocation. ADDED item 8 covers "the records show the drawn gaps", but not "with the same rule at both ends". **Not labelled.**
2. **Content identity across records.** Ceased, Appeared, Persists, Inward and Outward all assume that an expression at t′ and one at t can be recognised as expressing the *same* content. The encoding has one `Content` type, but no ruling says content identity across moments is given. S47 makes even agent persistence empirical. The falsifier mentions "accurate content identities", but the ADDED list does not. **Should be ADDED and declared by each application.**
3. **The state space depends only on places** (ADDED 2, labelled). It is worth noting that this rules out drawing rules that depend on which content an expression belongs to, or on history (for example, hysteresis). That narrows §12 further than the word "class" suggests.
4. **An independently measured residual** (hypothesis). In the theory, the residual *is* the volume of the drawn state space. An "independently observed" residual (for example, "the enclosed volume of a physical envelope") is a second, ADDED mapping. The whole testable content of HY-C06 rests on it, and it is not labelled.
5. **The "outermost departure" gloss of `Inward`** is stated, not proved (the dossier admits this). It is harmless, but the plain-language "moved closer to the surface" relies on it.

## 3. Language

- No "feedback". No people, who, someone, text or corpus in theory statements (checked by grep).
- "Building more never shrinks the gap" (§0) and "a history that only builds" use a verb with a constructional flavour. "Deposition" or "adding places" extends better to any system.
- "Observed" (in the hypothesis, the falsifier and the fork's "observable split") collides with S25/S26, where an instance is a point-in-time observation of state, i.e. a record. Under Will's newest words (CANON §3), expressions are the "observations". Use "measured" for the independent envelope.
- The test-system list ("robot teams", "termite-like builders") is application vocabulary, used as examples only. Acceptable.

## 4. Triviality

| Part | Assessment |
|---|---|
| Erasure law, `shrink_needs_erasure`, the certificate, sedimentary | **Trivial.** Extensive, monotone and idempotent give `X ⊆ cl Y ⇒ cl X ⊆ cl Y`, and the measure is monotone. "Building more never shrinks the gap" restates monotonicity, which was assumed. "For every admissible n" is trivial too: n is strictly increasing with n(0) = 0, so it keeps signs. For the hull rule, the erasure law is the textbook fact that removing a non-extreme point leaves the hull unchanged. |
| `shrink_le_erased` | Elementary (subadditivity). |
| `drawn_shadow_eq`, `reachCl`, `mem_drawn_reach_iff` | Honest formalization work, not new mathematics. reachCl is the causal-past closure J⁻ cut at h ≥ 0. |
| `erased_place_route` / `two_routes` / `growth_routes` | **Near-definitional.** DomResp is defined as "a farther place on a ray covers a nearer one". A10 puts every expression of a content on one horizontal ray. A13 keeps it off the axis. The proof is a case split of a few lines. It is not a tautology, because it ties a *volume sign* to *content events*, and that tie is the one real idea in the cluster. But the depth is low. |
| `reach_not_domResp`, `Model.fork` | Simple, but it does real work. It shows that being a closure operator is not enough, and it separates two §12 candidates. This is the best item in the cluster. |

Overall it is **not a tautology, and largely a relabelling of closure-operator monotonicity**. It has one modest non-trivial observation: under ray-dominance-respecting rules, A10 converts the sign of L3 into a statement about content events.

## 5. Lean audit

- Re-ran `deep-pass/tools/leancheck.sh Obelisk/Deep/F2.lean`: **EXIT_STATUS=0**, no errors. Two deprecation warnings (`push_neg`), which are harmless.
- `sorry` count in the file: **0**.
- `#print axioms`: all 22 key theorems depend only on `[propext, Classical.choice, Quot.sound]`. **OK.**
- **The statements match the dossier:**
  - `shrink_needs_erasure`, `shrink_le_erased` and `certificate_L3_*` say what the dossier says, on `WindowData`, for every `Normalization`.
  - `erased_place_route` matches the dossier's form.
  - `two_routes_window` matches, with finiteness only on the end state.
  - `Model.fork` is stated on `n.toFun` of raw differences, not on `WindowData`. That is equivalent through `L3_of_gaps`.
  - `reach_outward_positive` matches.
  - I checked the model numerically. c₁'s start place (0.8, h = 0.4) lies at horizontal distance 0.2 from c₂'s place, which exceeds c₂'s reach of 0.1 at that height. c₁'s end place (1, 0.4) lies inside c₂'s reach. So the reach gap does fall. Correct.
- **Satisfiability / vacuity.**
  - The certificate hypotheses are satisfiable trivially (X = Y).
  - The DomResp class is inhabited (`hull_domResp`, `shadow_domResp`).
  - The Placement hypotheses are inhabited (`Pm`).
  - **Gap: the positive branch of `two_routes_window` under a DomResp rule (y > 0) is never exhibited in Lean.** No model shows a strict shrink under hull or shadow. Mathematically it is clearly satisfiable: let one expression with positive departure cease, with S₀ = {e} and S₁ = ∅. Then conv({p} ∪ cone) strictly exceeds the cone in volume. So the theorem is **not vacuous**, but its non-vacuity is not machine-checked. This is the main Lean repair.
  - `Inward ⇔ outermost departure fell` is not formalised.
- Measurability is not required, because `volume` is the outer measure, and finiteness hypotheses guard against `toReal ⊤ = 0`. Sound.

## 6. Prior art (3 web searches used, plus PW4 and L07 in-pass)

| Source | Verified | Overlap |
|---|---|---|
| Closure operators: convex hull is extensive, non-decreasing and idempotent (Wikipedia "Convex hull"). Removing a non-extreme point leaves the hull unchanged; removing a vertex shrinks it. | yes (search) | **This is the hull instance of the erasure law, in full.** "Uncovered place" = an extreme point of the start hull lost from the end hull. |
| Edelman & Jamison (1985), convex geometries / anti-exchange closures; a convex set equals the closure of its extreme points (Björner, Edelman–Jamison, Korte–Lovász characterisation) | yes (secondhand: arXiv:1406.3721, OG2018 lecture notes) | The closure framework of Part A. The dossier names it correctly. |
| **Causal past J⁻ in Minkowski space; Zeeman (1964); Kronheimer & Penrose (1967), "On the structure of causal spaces"** | Zeeman verified in PW4. Kronheimer–Penrose abstract seen (search); closure-operator wording not verified | **The reach rule is the causal-past closure of 2+1 Minkowski space with c = 1, cut at h ≥ 0.** L07 states this. **C06's prior-art table omits it.** The fork is "Euclidean volume of a causal past" against "convex closure". That the causal order makes each level an antichain (the reason DomResp fails) is standard causal-order structure. |
| Matheron/Serra morphology (closings) | yes (per dossier) | The reach rule is a dilation by a cone; correctly named. |
| Martini & Wenzel, "extreme points modulo K" and visibility closures (Beiträge Alg. Geom. 44 (2003) 441–449) | partly (abstract listing only) | Extreme points of S *relative to a fixed set K*. This is close in spirit to "places uncovered relative to the cone". |
| Price equation, ant colony optimization evaporation, Werfel et al. 2014 | per dossier | Thematic only, as the dossier says. |

**Novelty after attack.** Parts A and B: none, as mathematics. The reach-versus-hull fork is a small new observation about two candidate rules against a fixed reference cone. The DomResp/A10 sign law is a modest new link between content events and the sign of L3. The novelty claim "(i)–(iii)" in C06 §6 overstates (i).

## 7. The hypothesis

- Under a *declared* rule, HY-C06's first bullet is a **theorem**, so it cannot be falsified. Only the identification "this system's residual is the one drawn by rule R" can fail.
- That identification needs an independently measured envelope (hidden assumption 4).
- So HY-C06 tests an application's measurement mapping, not anything in the theory or the extension. The honest-assessment paragraph half-concedes this ("a consistency check"). The plain claim "observed windows can tell the two families apart" overstates it, because from places alone the two families are computed, not observed.
- The deposition-only prediction (L3 ≤ 0 until something is removed) is likewise a theorem for any closure rule, given that the declared state is sedimentary.

## 8. Required repairs

1. **Label as ADDED:** (a) one drawing rule draws both records of a window; (b) content identity across records, declared by each application; (c) the independently measured residual / envelope that HY-C06 needs.
2. **Prior art:** add the causal past J⁻ (Zeeman 1964 / PW4; Kronheimer–Penrose 1967) as the nearest prior work for the reach rule, and the extreme-point fact as the hull instance of the erasure law. Withdraw novelty claim (i). Keep (ii) and (iii) as modest.
3. **Restate the fork's testability:** "same two states", not "same two records". "Distinguishable only against an independently measured envelope (ADDED)", not "observed windows can tell the families apart".
4. **Move consequence 5 (internal motion via turnover)** into a FLAG for Will. If A10 holds across moments, no content can circulate around the axis, which narrows S34's "directional circulation". This is a conflict risk, not a result.
5. **Lean, non-vacuity of the main branch:** exhibit a strict positive reading under hull or shadow (simplest: a single expression with positive departure ceases). Optionally prove `Inward ⇔ outermost departure fell` for finite states.
6. **Admissibility:** restrict "every closure-type rule" to rules whose drawn sets satisfy A5–A8 (slab, measurable, finite), or add that predicate.
7. **Moments:** restate `Sedimentary`/`sedimentary_window_L3_nonpos` for any linearly ordered moments (S46), not only ℕ.
8. **Language:** "building" → "deposition / adding places"; "observed" → "measured" (S25/S26 collision).

## 9. Score

| Test (CANON §1) | Result |
|---|---|
| Fits | yes, with unlabelled assumptions (repair 1) |
| Moves the theory | weakly. Classifies §12 candidates; links L3's sign to content events under one class. Closes W2 targets. |
| General | yes |
| Testable | only through an ADDED envelope mapping |
| New | partly. Parts A and B are known; the fork and the DomResp sign law are modest. |

**5 / 10. Repairable.**
