# W4 / C10 attack: "The reference gap, and H1 read in full"

**Status: ATTACK ONLY. Nothing here is Obelisk theory.** This file is a Wave 4 critique of the finalist dossier `deep-pass/W3/C10.md` and its Lean file `lean-test/Obelisk/Deep/F3.lean`. The attack's own Lean file is `lean-test/Obelisk/Deep/C10Attack.lean`. It is PROPOSED/attack only; every definition in it is ADDED or copied verbatim from F3.

**Verdict: REPAIRABLE. Score after attack: 4 / 10.**

- The Lean is sound. It rebuilds with 0 sorry and only standard axioms.
- Two of the dossier's framing claims are wrong:
  - "union form, which excludes the hull rule": the union form excludes nothing.
  - "H1-full = approached": H1-full only says the gap comes close again and again. It allows a gap that keeps returning to π.
- One testability claim fails: H1-full is impossible on any run with a last moment.
- Most of the mathematics is near-definitional. The real content is the shadow-rule P3 lemma, together with the decision question it puts to Will about H1's encoding.

---

## 1. Lean audit

| Check | Result |
|---|---|
| `leancheck.sh Obelisk/Deep/F3.lean`, re-run by me | `EXIT_STATUS=0`, no errors, no warnings |
| `sorry` count | 0 |
| `#print axioms` (25 lines) | all `[propext, Classical.choice, Quot.sound]` |
| Hypotheses satisfiable | Yes for the `UnionRun` level: `asymRun`, `floorRun`, `arrRun`. Yes for `H1Full_iff_surfaceAnchored`: `asymRun_H1Full_via_shadow` meets every hypothesis. |
| Attack file `C10Attack.lean` | `EXIT_STATUS=0`, 0 sorry, 6 `#print axioms` lines, all standard. It has only deprecation and linter warnings. |

**Where the Lean statements do not say what the dossier says.**

1. **Union form is not encoded.**
   - `UnionRun` lets `region i s` be an arbitrary set. The F3 docstring itself says locality is "the point of the rule, though the structure does not need it".
   - `C10Attack.oneAgent` turns *any* pair of state-space sequences into a one-agent `UnionRun` whose region is the whole state space.
   - So every F3 theorem holds for every drawing rule: hull rule, alpha shapes, anything satisfying A5, A7 and A8.
   - In the one-agent reading, `disp` is exactly `vol(S Δ Sref)` (`oneAgent_disp`). Bound 1 is then literally `Obelisk.Research.gap_change_le`.
   - The dossier's claims "excludes the hull rule" and "a non-local drawing rule" (as a cause of sustained late readings) are therefore not supported by the Lean.
2. **"Exactly one of three" is not proved.**
   - `trichotomy` is a disjunction only. The three branches are in fact exclusive (floor has some c_g > 0; asymptotic has gap > 0 everywhere; arrival has gap = 0 somewhere), but the Lean does not prove exclusivity.
3. **`SurfaceAnchored` does not exclude the apex.**
   - pdep(apex) = 0 − (1 − 1) = 0, and the apex satisfies `hslab`.
   - The gloss "never at the apex (S49, A13)" is not encoded. This is harmless, because adding A13 only strengthens the hypotheses, but the gloss overstates the formal statement.
4. **`FixedRefRes` fixes only reference *residuals*, not reference regions.** The dossier says this ("read through their residuals"), but its plain text keeps saying "fixed references".
5. **The models contain no expressions.**
   - No `Configurations`, no A6, A9, A10 or A13 instance: the regions are widened cones.
   - So non-vacuity is shown for the `UnionRun` abstraction, not for the full theory with expressions. The dossier says this in its honest limits.
6. **`late_window_L3_small`** is correct. It assumes the records show the run's gaps (T11), and its `rfl` step agrees with `StateLaw.WindowData.L3`.

## 2. Hidden laws and unlabelled assumptions

1. **H1-full needs a run with no last moment.** This is unlabelled and decisive for testability.
   - `C10Attack.not_H1Full_of_top`: on any order of moments with a greatest element, no positive gap is H1-full.
   - Every finite record, and every step-by-step application with a last step (S46 allows that), makes H1-full false by construction.
   - The dossier's ADDED item 5 ("moments nonempty, linearly ordered") is not enough. H1-full silently needs `NoMaxOrder`.
   - Under a last moment, `Settles` also degenerates to "δ_g = 0 at the last moment".
2. **A finite set of top-level agents.**
   - `agents : Finset ι` is mentioned in the definitions table but missing from the ADDED list.
   - S48 lets agents nest with no smallest unit. With infinitely many agents, Σ_g δ_g can diverge, and each δ_g → 0 does not give Σ δ_g → 0 without uniformity.
   - This should be labelled ADDED.
3. **"S48 already fixes its kind" (consequence 1)** presents the ADDED reading (`Settles` in the δ distance) as if a ruling supplied it.
   - S48 says the pattern "tends toward" and "returns". It names no distance, no convergence mode, and no absence of later disturbance.
4. **"Lyapunov-type" (consequence 6)** claims more than the argument gives. The argument shows positive definiteness about the reference only. Nothing shows res_g decreasing along a run, which is what "Lyapunov" means in the source literature.
5. **The H1-full reading itself picks one of at least two readings without saying so.** See §4.

## 3. Ruling conflicts

There is **no hard conflict.**
- No driving law, normalization, drawing rule or measurement is selected as theory. Each is labelled a candidate (S27, §12, S45).
- No A is computed or set (S41).
- L2 is untouched (S44, S48).

Soft points:
- **G25/S50 and S52.** H1-full proposes to change the encoding approved in S52 (H1 as "the gap is never zero"). The dossier correctly routes this to Will. It must also show him the competing reading (§4) and the finite-run problem (§2.1). Otherwise he would be choosing between two options when there are at least three.
- **§2 (approved text).** "The record does not establish that every trajectory approaches it [the surface]." H1-full, read as a hypothesis about every run, is compatible with this only because it stays a hypothesis (T17). The dossier keeps it one. That is fine.
- **The consequences read like theory.** Phrases such as "The open part shrinks to how references move" and "late windows read the references" are stated without their conditions. They hold only under union form, settling in δ, full agency and finite agents, all ADDED. Each needs "under the ADDED setting" attached (CANON rule 1).
- **Language (S28 item 5).** I found no use of "feedback" in either file. The theory-level terms ("settle", "disturbance", "relax", "anchored", "reference", "region") extend to any system. "Misidentified agent" and "identified agents" are about measurement, not theory; acceptable. "Will's H1 words" appears only in plain and context text, never in a theory statement.

## 4. The H1-full reading is itself partial

The dossier's main decision point is: H1Enc ("never zero") keeps "never reached" and loses "approached", as the floor model shows. The same attack applies to H1-full itself.

- H1Full's tail clause, `∀ε>0 ∀T ∃s≥T, gap s < ε`, is exactly **liminf gap = 0** ("frequently below every bound"). It is not **gap → 0**.
- `C10Attack.oscRun` is a settling one-agent run in which the reference moves with the agent (E8).
  - Its gap is never zero.
  - It comes below every bound in every tail: **H1-full holds** (`oscRun_H1Full`).
  - Yet it equals **π at every odd moment** and does not tend to 0 (`oscRun_not_tendsto`).
- Is a gap that keeps jumping back to π "an asymptotic limit"? In the ordinary mathematical sense of asymptote, no.
- So there are at least two ADDED readings of Will's words:
  - **(a) H1-frequent:** never zero, and liminf = 0. This is the dossier's H1Full.
  - **(b) H1-limit:** never zero, and gap → 0.
- With fixed references and settling agents, (a) and (b) coincide. F3's `gap_tendsto_zero_of_anchored` gives that, so the trichotomy is unaffected.
- With moving references, (a) and (b) differ. `H1Full_iff` characterizes only (a). The convergent analogue is equally elementary (Settles ⇒ (gap → 0 ⇔ Σ_g resRef_g → 0)), but it is not stated.

## 5. Triviality

Most of the package is a relabelling of elementary facts:

| Result | What it is |
|---|---|
| Bound 1, `gap_sub_Gref_le` | Union bound plus `gap_change_le` (already in Research.lean). With one agent it *is* `gap_change_le`. |
| `gap_sub_Gref_tendsto`, `late_raw_tracks`, `late_L3_*` | A squeeze lemma, plus continuity of n. |
| `H1Full_iff_anchored` | "A sequence converging to c comes arbitrarily close to 0 infinitely often ⇔ c = 0", plus "never zero". |
| `trichotomy` | A case split on (∃ c_g > 0) and on (∀s, gap > 0), plus the floor lemma. |
| `floorRun_H1_not_H1Full` | A constant positive gap is never zero and never small. |
| `jumpNorm` | A strictly increasing bounded function need not be continuous. This is standard, but a useful question for Will. |
| `vol_shadow_diff_pos`, `shadow_P3` | **Genuine but standard.** A convex set with interior that contains a point outside a closed set has positive measure outside it. F7.lean uses the same technique. |

`C10Attack.hull_P3` shows that **P3 for the hull rule** follows from the shadow lemma in about 10 lines, because each shadow lies inside the hull. So the dossier's "the hull rule is not covered" undersells its own lemma. It also means the shadow rule is not special for P3.

Under the setting, "H1 splits into anchoring and no-arrival" amounts to this: the gap tends to the reference gap; the reference gap is 0 iff every reference expression sits on the surface (P3); and H1 adds "never 0". That is a correct and readable decomposition. Mathematically it is close to tautological. The new content is (i) P3 for the shadow and hull rules and (ii) the observation that H1's encoding is a decision Will has not made. It is not a new law.

## 6. Testability

- **HY-C10 (i)**, late windows reading ΔGref, is testable in principle. But its "non-local drawing rule" escape clause is wrong (see §1.1).
  - Under the hull rule, when expression points converge, the hull converges in the Hausdorff metric.
  - Volume is continuous on convex bodies in that metric (standard, e.g. Schneider).
  - So the gap converges to the reference gap under the hull rule too.
  - The real condition is that the whole state space settles in δ, not locality.
- **HY-C10 (ii)'s falsifier** ("the declared gap comes below every bound in late windows while…") cannot be observed in finite records. By A1, H1-full cannot even hold on a run with a last moment. Only the **floor** half is observable: a sustained late gap ≥ c_g/2 together with an independently measured off-surface reference.
- **Repair:** state (ii) as a resolution-indexed claim. For example: "for the declared resolution r, late windows reach gap < r iff every identified reference has departure < f(r)", with f supplied by the shadow geometry. Or test only the floor direction.

## 7. Prior art (3 web searches used of 10)

| Source | Verified | Overlap |
|---|---|---|
| H. R. Thieme, "Convergence results and a Poincaré–Bendixson trichotomy for asymptotically autonomous differential equations", *J. Math. Biol.* 30 (1992) 755–763, doi:10.1007/BF00173267 | YES (bibliographic record and abstract via ASU Pure/Springer; full text not read) | The closest analogue of "gap settles on reference gap". C10's convergence is unconditional only because it is a squeeze on a 1-Lipschitz functional; Thieme's problem is harder. |
| J. Hofbauer, "A unified approach to persistence", *Acta Appl. Math.* 14 (1989) 11–22, doi:10.1007/BF00046670 | YES (author's page and DOI). The paper shows that most persistence theorems (Butler, Freedman–Waltman, Fonda, Hutson) follow from Ura–Kimura. Text not read. | Same shape as floor versus approach-to-boundary. The dossier listed this source as unverified; it is now verified bibliographically. |
| Fonda, PAMS 1988, uniformly persistent semidynamical systems; Hofbauer & So, PAMS 107 (1989) | Seen in search results (bibliographic) | Same as above. |
| Continuity of volume on convex bodies in the Hausdorff metric (Schneider, *Convex Bodies: The Brunn–Minkowski Theory*; arXiv 2208.13927 restates it) | PARTLY (stated in search results; theorem number not confirmed) | **Refutes** the dossier's claim that a non-local (hull) rule is a source of sustained late readings. |
| Liminf / "frequently" versus limit (standard analysis; Mathlib's `Filter.Frequently`) | Standard (no search needed) | H1Full's tail clause is exactly `∀ε, ∃ᶠ s in atTop, gap s < ε`, i.e. liminf = 0. This is a relabelling. |
| Fréchet–Nikodym symmetric-difference metric (PW11) | As in the dossier | Bound 1. |

## 8. Required repairs

1. **Union form.** Either encode locality (each region is a fixed rule applied to that agent's expression points only) and show a result that fails for the hull rule, or drop "excludes the hull rule" and "non-local drawing rule" and state the setting honestly. The results hold for any rule once the whole state space settles in δ; agents only refine this into a per-agent attribution.
2. **H1 readings.** Present H1-frequent (liminf = 0) and H1-limit (gap → 0) side by side, both ADDED. Prove the H1-limit analogue of `H1Full_iff` for moving references. Cite `oscRun` as the case where the two differ. Do not call H1-frequent "approached".
3. **No last moment.** Label `NoMaxOrder` (an unbounded run) as ADDED for every H1-full statement. Rewrite HY-C10 (ii) so that finite records can falsify it (resolution-indexed form), or restrict it to the floor direction.
4. **Finite agents.** Label "finitely many top-level agents" ADDED, and note that nesting with infinitely many agents needs a uniformity condition.
5. **Trichotomy.** Prove exclusivity, or replace "exactly one" with "at least one (and the branches are pairwise incompatible, by inspection)".
6. **Remove ruling-like phrasing.** Remove "S48 already fixes its kind" and "the open part shrinks to how references move", or condition them on the ADDED setting.
7. **Lyapunov-type.** Rename it "positive definite about the reference", or add a decrease condition.
8. **Apex.** Add A13 (apex excluded) to the hypotheses of `H1Full_iff_surfaceAnchored`, or drop the "never at the apex" gloss.
9. **Hull rule.** Record hull-rule P3 as covered (`C10Attack.hull_P3`) and update consequence 5 and the honest limits.
10. **Prior art.** Mark Hofbauer 1989 as verified (bibliographic). Add the liminf/frequently notion and Hausdorff continuity of volume.

## 9. What survives

- `vol_shadow_diff_pos`, `shadow_P3` and its departure form (and now the hull-rule corollary). This closes E3's pending P3 item, as a candidate-rule fact, for both E3 rules.
- The decision-relevant demonstration that H1's present encoding admits a permanent floor. It must now be paired with the demonstration that H1-full admits permanent recurrence, and with the finite-run problem. Together they give Will a clean three-option question: never zero; never zero + liminf 0; never zero + limit 0.
- The `jumpNorm` question (should A11 include continuity at 0?).
- The floor lemma as an observable: a settled agent whose reference sits off the surface keeps the gap at least half its reference residual, for any drawing rule in the one-agent reading.

**Files:**
- Attack Lean: `/Users/founder/exports/obelisk-research-20261011/lean-test/Obelisk/Deep/C10Attack.lean`. It contains `not_H1Full_of_top`, `oneAgent`, `oneAgent_disp`, `hull_P3`, `oscRun_settles`, `oscRun_H1Full` and `oscRun_not_tendsto`. All are proved, with 0 sorry and standard axioms only.
- Dossier attacked: `/Users/founder/exports/obelisk-research-20261011/deep-pass/W3/C10.md`. It was not edited.
- Lean attacked: `/Users/founder/exports/obelisk-research-20261011/lean-test/Obelisk/Deep/F3.lean`. It was not edited.
