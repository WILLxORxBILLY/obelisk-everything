# W4 attack on C13: the residual's offset, circulation and the four-pole profile

**Status: PROPOSED research review. Nothing here is Obelisk theory.** This file attacks the W3 finalist `deep-pass/W3/C13.md` and its Lean file `lean-test/Obelisk/Deep/F4.lean`. The finalist's files were not edited.

**Verdict: REPAIRABLE. Score after attack: 3/10.**

As an instrument, it is fine: a declared, ADDED directional moment of the residual. As a breakthrough, it fails tests 2 and 5 of CANON §1. The Lean is sound. Two of the headline interpretations do not survive:
- "circulation is forced";
- "the first input/output-distinguishing quantity needs two records, as a reading does".

The hypothesis also contains a false equivalence.

---

## 0. In plain words

- **The proofs are correct.** All of them check, with 0 sorry and only the three standard axioms.
- **Most of the mathematics is textbook:**
  - turning a shape does not change its volume;
  - the only rotation-invariant, mirror-reversed pairing of two arrows is the cross product (classical invariant theory);
  - linear maps that respect a quarter-turn are fixed by the discrete Fourier transform (standard representation theory);
  - "if a sum went down, some term went down".
- **Weakness 1: "forced" depends on two choices.** It rests on a symmetry the theory does not have, and on reading only one arrow per record.
  - The dossier requires quantities to be unchanged when the whole state is turned a quarter-turn (global → output). That treats the local/global pair and the input/output pair as interchangeable, and no ruling says that.
  - The sentence it cites ("which pole is at 0° is labelling only") is about the coordinate label. It is not in S49's wording.
  - Read as a label change, the single-record output−input component already qualifies.
  - Even keeping the dossier's symmetry, a single record has a cubic quantity that is unchanged by every turn and reversed by the mirror. It needs only the record's first and second angular modes, not just the offset (checked numerically below).
  - So "two records are needed, as a reading needs two records" is an artifact of reading only one arrow per record.
- **Weakness 2: the hypothesis's "equivalently" is false.** A loop of offsets that does not surround the axis has winding 0 but a non-zero, constant-sign sum of circulations (shown below). So the two halves of HY-C13 can give opposite answers on the same data.
- **What survives:** an exact, Lean-checked instrument that reads where the residual sits. It is a candidate mapping for "directional circulation" (S34), with the weight and the record content declared as ADDED.

---

## 1. Ruling conflicts

No hard violation of a ruling was found:
- Nothing selects A (S41).
- No driving law (S27), normalization (S45) or drawing rule (§12) is selected.
- L2 stays the only system-level scalar in the verdict (S19, S42).

The following are mis-attributions or overreaches that must be repaired:

1. **"Relabel-invariance" is attributed to G29/S49 (dossier D5), but S49 does not say it.**
   - The sentence "Which pole is at 0° is labelling only" is in the docstring of the encoding (`Geometry.lean`, line 46) and in CANON §2's summary table. S49/G29's wording is: "The poles sit a quarter-turn apart: global 0°, output 90°, local 180°, input 270°. This is a placement, not a claim of independence."
   - Read naturally, a *labelling* change is passive: the coordinate origin moves, and the poles move with their labels. Every quantity that refers to the poles by name is unchanged by a passive change.
   - The dossier instead uses an **active** quarter-turn of the state with the pole functionals held fixed (`turnSS S quarter`, `B(qa, qb) = B(a, b)`). Requiring invariance under that map requires that no quantity tell a global-leaning residual from an output-leaning one. That treats the two primitive pairs (S16, S17) as interchangeable. S40 treated the input pole's relation to height as a substantive question, which shows the poles carry distinct content.
   - So this is an ADDED symmetry, not a ruled one. D5 must say so.
2. **S28 item 2 is used as a structural echo it does not support.** The dossier presents "the first mirror-odd invariant needs two records, as a reading does" as a consequence matching a ruling. It holds only under:
   - (a) the active-rotation requirement in item 1; and
   - (b) the restriction that a record supplies only Λ.

   Under the passive reading, the single-record output−input component ⟨Λ, e_output⟩ is invariant and mirror-odd. The dossier's own `lean_components_mirror_relabel` proves it is mirror-odd. If a record carries the residual itself, see §4.2. That is what an instance is, a point-in-time observation of state (S26).
3. **G13/S44: records "show" gaps.**
   - L3's records supply real numbers (`gapStart`, `gapStop`). Circulation needs records that show the residual's shape, or at least its offset.
   - The ADDED list covers region-resolved records only for the profile (item 6). It does not cover the offset records that circ itself needs.
   - The value of circ also depends on the unselected drawing rule (§12). The theorems hold for every drawing rule; the measured quantity does not.
4. **Cross-axiom frame (open item) presented as a consequence.**
   - Consequence 7 says circulation "can be compared across A without choosing 0°, needing only the S49 orientation, which is the same for every A".
   - S49/G10 rule that the *cone* is the same for every A. The A-independence of the pole placement and orientation is not stated verbatim.
   - Comparing quantities across A is itself the open cross-axiom item. This must be marked PROPOSED, not stated as a consequence.
5. **G16/S44 (minor).** `witness` reads intermediate records inside a window. That does not change L3, which still reads two records. The dossier should state that the witness uses records that L3 does not use.
6. **A10 (acknowledged, minor).** Content fixes the ray. The quarter-turn history therefore needs different contents to express in each window. The Lean history lives on `StateSpace` only, and no configuration-level model is given. The dossier flags this as a cross-reference, which is acceptable.

## 2. Hidden laws and assumptions not labelled ADDED

1. **Active quarter-turn (or full rotation) invariance as a requirement on admissible quantities.**
   - This premise carries `circ_forced`, `no_single_record_linear`, `no_single_record_quadratic` and the "two records" consequence.
   - ADDED item 5 says only "turn-covariance" and "linearity/bilinearity". It does not state that invariance under active turns of the *state* is demanded, or that this conflates the two primitive pairs.
2. **Mirror-oddness as the meaning of "tells input from output".**
   - Any quantity that is not mirror-even tells input from output. The output−input component of Λ does so linearly from one record.
   - Requiring *pure* oddness, plus active rotation invariance, is what selects the cross product. The selection is built into the requirements.
3. **A record supplies only Λ (the m = 1 moment).**
   - `circ_forced` ranges over bilinear pairings of the two records' *offsets*, not over two-record quantities in general. The restriction is hidden.
   - Other two-record bilinear quantities exist that are unchanged by every turn and reversed by the mirror: Im(z_m(t′) · conj z_m(t)) for every angular mode m ≥ 2, where z_m := ∫ w e^{imθ} over the residual. Each mode's pairing is "forced" equally.
   - So "circulation is forced" holds only after an ADDED choice to read mode 1.
4. **Records carry the offset or the residual's shape.** Discussed in §1 item 3. This assumption is not in the ADDED list.
5. **HY-C13's "equivalently" (a false mathematical claim, §5).**
6. The weight w, the sector partition, the sampling condition and finite first moments are labelled ADDED. Lean's Bochner integral silently returns 0 for a non-integrable weight. "For every weight" therefore partly holds by that junk value. This is harmless, but it should be noted next to ADDED item 2.

## 3. Language

- No "feedback" anywhere.
- No people, "who", receptors, beliefs, text or corpus in theory statements.
- The terms used (offset, arrow, circulation, profile, witness, history, weight) are geometric or classical and extend to any system.
- The system kinds in the hypothesis (chemical oscillators, oscillator circuits, circadian and cardiac rhythms) are application examples, not theory statements, so they are acceptable.
- "Offset" is a reasonable rename that avoids the S40 collision with "lean". The Lean file still says "lean" throughout; the dossier discloses this.
- **No violations.**

## 4. Triviality

**Verdict: the mathematical core is trivial or known.** Item by item:

| Result | What it really is |
|---|---|
| `blind_spot`, `blind_spot_L3`, `blind_spot_exists` | Lebesgue measure is rotation-invariant, plus cross(a, Ja) = ‖a‖². §4's approved sentence already states the content ("does not establish that no dynamics occurred"). The session's own E2 (volume distance between state spaces) and E7a (`gap_change_le`) already give a two-record quantity, vol(S_t′ Δ S_t), that sees this history: it is rotation-invariant and positive on every window of the quarter-turn history. |
| `moment_cone`, `moment_eq_zero_of_halfTurn` | An odd integrand over a centrally symmetric set integrates to 0. L10 already proved the unit-weight case. |
| `circ_forced`, `no_single_record_linear`, `no_single_record_quadratic` | The first fundamental theorem of invariant theory for SO(2) and O(2) (Weyl): invariants of vectors are generated by inner products and determinants, and the determinant changes sign under reflection. Restricted here to the group generated by the quarter-turn and the mirror (order 8), in degree ≤ 2. |
| `quartic_relabel_mirror` | The standard degree-4 invariant of that order-8 group (∝ sin 4β). |
| `forced_scalar`, `forced_arrow`, `forced_arrow_mirror`, `forced_mode2`, `profile_reconstruct` | The length-4 discrete Fourier transform, and Schur's lemma for the quarter-turn group and the order-8 group with the mirror. This is the same kernel-constraint solution used for equivariant networks (Weiler and Cesa 2019). |
| `witness`, `profile_total` | Telescoping sum and pigeonhole on real numbers. |
| `gapIn_sum` | Additivity of measure over a finite measurable partition. |

### 4.1 L3 reads only mode 0

"L3 reads only mode 0" is true **by definition**: rawChange is a difference of two volumes. `forced_scalar` is a statement about linear maps on ℝ⁴. No Lean theorem connects it to L3 (§6).

### 4.2 Counterexample to the "needs two records" reading

Keep the dossier's symmetry (invariance under *every* active turn, oddness under the mirror). Let z_m := ∫_residual w e^{imθ} dV. Then the cubic single-record quantity Im(z₁² · conj z₂):
- is unchanged by every turn, because z₁² gains e^{2iφ} and conj z₂ gains e^{−2iφ};
- is reversed by the mirror, because every z_m is conjugated.

Numerical check: point masses (1 at 0 rad, 2 at π/3, 0.5 at 2.5 rad) give +2.886. The value is +2.886 after turning by 0.7 rad and by π/2, and −2.886 after the mirror.

So a single record of the residual has a mirror-odd, fully rotation-invariant quantity of degree 3. That is lower than the dossier's quartic, and it is invariant under *all* turns, not only quarter-turns. "Two records are needed" is true only for functions of the single arrow Λ. It says nothing about records, which are observations of state (S26).

This is the standard 2-D fact that a chiral *shape* has a single-snapshot pseudoscalar; see the 2-D chirality measures of Potts, Bagnall and Zheludev.

### 4.3 What is non-trivial

- The packaging: a declared directional instrument on the ruled placement.
- The Lean formalization of equivariance for the Bochner integral over `StateSpace`.

That is useful engineering. It is an "add a quantity" move, not a new law or theorem about the theory.

## 5. The hypothesis (HY-C13)

- **The "equivalently" is false.** The sum of ½·cross(Λ_i, Λ_{i+1}) around a closed sequence of offsets is the signed (shoelace) area of the polygon. That area does not depend on the origin. The winding about the axis depends on whether the loop surrounds the axis.
  - Counterexample, computed: 12 offsets on the circle of radius 1 centred at (5, 0). Summed circulation = +3.0 on every cycle, with constant sign and bounded away from 0. Winding = 0. Largest per-window turn = 0.12 rad, so the sampling condition holds.
  - On this data, the "winding" form of HY-C13 is refuted and the "circulation" form is confirmed.
- **Falsifier (2), a sign change between cycles, almost never fires** for a system with an established stable cycle. A periodic orbit traces the same oriented loop every cycle, so the sign is the same every cycle by construction, apart from noise.
- **Falsifier (1), winding 0, is generic.** Nothing in the theory or the proofs links "not mirror-symmetric dynamics" to "the offset's loop surrounds the axis". The claim has no derivation behind it. It is a guess about the mapping.
- **The Curie-type companion is correct.** Mirror-commuting dynamics with a unique attracting cycle send the oriented loop to itself. The mirror reverses both winding and signed area, so both are 0. Λ's equivariance under the mirror (`leanW_turn` with `mirrorIO`) is what makes this valid.
- **The cheap check needs a direction.** The JSON says that circulation "no more often than shuffled controls" counts against HY-C13. The markdown says "more often than". Shuffled pairs of records generically have non-zero circulation, so the control needs a defined statistic before it can count against anything.
- **Prior method.** Rotary spectral analysis of planar vector time series (Gonella 1972; rotary coefficient, Chandna and Walden) already measures the clockwise versus anticlockwise tendency of a 2-D vector series. It is the natural, established statistic for this falsifier.

## 6. Lean audit

- **Rebuilt:** `deep-pass/tools/leancheck.sh Obelisk/Deep/F4.lean` gives `EXIT_STATUS=0`, no errors. The only warnings are linter notes (unused `decide` and `ring`, `<;>` style) at lines 390, 392, 394, 396, 448 and 449.
- **sorry:** 0. `grep -c sorry` = 0, and Lean reports no "declaration uses 'sorry'".
- **Axioms:** all 26 `#print axioms` lines report exactly `[propext, Classical.choice, Quot.sound]`.

**Do the statements say what the dossier claims?**

| Claim | Lean | Match? |
|---|---|---|
| Turning turns the offset, for every weight | `leanW_turn`, `leanW_turnSS` | Yes. Non-integrable weights hold via the integral's junk value 0. |
| The cone has no offset; the offset is cone-free | `moment_cone`, `leanW_eq_moment` | Yes. `leanW_eq_moment` needs an integrability hypothesis, as disclosed. |
| ‖Λ₁‖ ≤ gap | `norm_leanW_one_le` | Yes. κ itself is not defined in Lean. |
| Relabelling keeps circ; the mirror reverses it | `circ_relabel`, `circ_mirror` | Yes. "Relabelling" is formalized as an *active* turn of the state (§1 item 1). |
| Blind spot, plus non-vacuity | `blind_spot`, `blind_spot_L3`, `blind_spot_exists`, `drumSS_lean_pos` | Yes. `blind_spot_L3` takes the record gaps as hypotheses. drumSS reaches distance 2 from the axis, beyond Will's cylinder, which is allowed by A5, A7 and A8. No configuration or expressions are built. |
| Circulation is forced | `circ_forced` | Yes, for bilinear forms in two **offsets** only (§2 item 3). |
| Nothing linear or quadratic from one record | `no_single_record_linear`, `no_single_record_quadratic` | Yes, for functions of **Λ only**. It is false for functions of the record's residual (§4.2). |
| Four-pole profile: forced forms, and L3 is blind to 3 of 4 numbers | `forced_scalar`, `forced_arrow(_mirror)`, `forced_mode2`, `profile_reconstruct` | **Partial.** These are theorems about abstract `Fin 4 → ℝ`. Lean defines no sector partition. Nothing shows that sector gaps of a `StateSpace` form a `Profile`, or that `turnSS S quarter` acts on it as `shift4`. L3 does not appear. |
| A positive L3 has a witness region and sub-window | `witness` | **Partial.** It is stated for an arbitrary `g : ℕ → ι → ℝ`, not linked to `gapIn` or to `WindowData`. Pure pigeonhole. |
| Region gaps sum to the gap | `gapIn_sum` | Yes. |
| Continuous Haar/Schur forms; integer winding | none | Not formalized, as disclosed. |

**Satisfiability.** No hypothesis set is vacuous:
- `blind_spot`: `drumSS` gives Λ ≠ 0.
- `circ_forced`: both sides are inhabited, by q = 0 and by cross.
- `forced_arrow_mirror`: `poleArrow_covariant` exhibits a non-zero instance; the zero map also satisfies it.
- `witness`, `gapIn_sum`: hypotheses are trivially satisfiable.
- `no_single_record_*`: m = 0 satisfies the hypotheses.

## 7. Prior art (6 web searches used, all public literature)

| Source | Verified | Overlap |
|---|---|---|
| First fundamental theorem of invariant theory for O(n) and SO(n), Weyl, *The Classical Groups*; Kraft, *Classical Invariant Theory*, §10.2 "First Fundamental Theorem for On and SOn" (dmi.unibas.ch); arXiv 1612.03998 (SO(V) from O(V)) | Partly. The O(n) statement and the Kraft section were found. The SO(n) determinant generators are standard but were not shown verbatim in the results. | `circ_forced`, `no_single_record_*`: in the plane, the invariants of vectors are inner products, and the only reflection-odd invariant is the determinant (cross product) of two vectors. |
| Weiler and Cesa, "General E(2)-Equivariant Steerable CNNs", NeurIPS 2019, arXiv 1911.08251 | Yes (abstract). The cyclic and dihedral subcases are implied, not quoted. | `forced_scalar`, `forced_arrow`, `forced_arrow_mirror`, `forced_mode2`: the general solution of linear equivariance constraints for subgroups of E(2), reduced to irreducible representations. |
| Rotary spectral analysis of planar vector series: Gonella (1971/72); van Haren; Chandna and Walden on the rotary coefficient (spiral.imperial.ac.uk) | Yes for the method and the rotary coefficient. Gonella's original was not retrieved. | HY-C13: the established statistic for the clockwise versus anticlockwise tendency of a 2-D vector series. Circulation and winding of Λ apply it to the offset series. |
| Potts, Bagnall and Zheludev (2004), geometric chirality for 2-D continuous media (eprints.soton.ac.uk/259024) | Yes | Single-snapshot 2-D chirality measures of a density. Undercuts "two records needed" once a record carries the residual (§4.2). |
| Shoelace formula: MathWorld "Polygon Area"; MIT 18.900 lecture 3 | Yes | Summed circulation = signed polygon area, independent of origin and distinct from winding. Refutes HY-C13's "equivalently". |
| Internal: EXTENSIONS E2 (volume distance), E6 (winding), E7a (`gap_change_le`); L10 (unit-weight lean) | Yes (read) | The blind spot was already visible through vol(S Δ S′). The winding definition is E6 with Λ's bearing in place of E6's circular mean. |
| Harris, Kamien and Lubensky (1999); Zernike moments; Lévy area (cited by the dossier) | Not re-verified here | As the dossier states. |

## 8. Required repairs

1. **D5 and consequences 4 and 5.** Label "invariance under active turns of the state" as ADDED. State that it treats the two primitive pairs as interchangeable. Drop the attribution of "labelling only" to S49. Under the passive (label) reading, state that the output−input component is a single-record, linear, mirror-odd quantity.
2. **"Forced" scope.** Restate `circ_forced` as forced *among bilinear pairings of the two records' mode-1 offsets*. Note that the analogous Im(z_m(t′) conj z_m(t)) for m ≥ 2 is equally admissible.
3. **Retract the S28 parallel.** "The first input/output-distinguishing invariant needs two records" holds only for functions of Λ. It is false for records of the residual: a degree-3 single-record pseudoscalar Im(z₁² conj z₂) exists and is invariant under all turns. Remove "as a reading does" as a structural claim.
4. **HY-C13.** Delete "equivalently". Choose one statistic, winding about the axis or summed circulation, because they differ. Give a reason, or a derivation, for why non-mirror-symmetric cycles should surround the axis. Otherwise state the hypothesis as a bare empirical conjecture. Replace falsifier (2) with one that can fire for a periodic system. Fix the JSON versus markdown direction of the shuffled-control check, and define its statistic. The rotary coefficient is the obvious candidate.
5. **ADDED list.** Add that records show the residual's shape, or its offset (needed for circ, not only for the profile). Add that circ's value depends on the drawing rule (§12).
6. **Consequence 7 (cross-axiom).** Mark it PROPOSED. A-independence of the pole placement is not stated in S49's wording, and cross-A comparison is the open item itself.
7. **Lean linkage.** Either formalize the sector partition and prove that sector gaps of `turnSS S quarter` equal `shift4` of the profile, and connect `witness` to `gapIn`; or downgrade the profile and witness claims to "linear algebra on ℝ⁴".
8. **Novelty statement.** Cite Weyl's first fundamental theorem, steerable or equivariant kernel theory, and rotary spectra as the known sources of `circ_forced`, the four-pole forms and HY-C13 respectively. Name the blind spot as already implied by §4, E2 and E7a.

## 9. Score

**3/10 after attack.**
- Sound Lean, clean labelling and an honest self-assessment keep it above 0.
- Its value is as an instrument: a Lean-checked directional moment that gives the ruled pole placement its first quantitative use.
- It fails CANON test 2, because its theorems are classical and do not close an open item. It fails test 5, because it is known mathematics applied to a new object.
- Its two headline interpretations ("forced" and "needs two records") and its hypothesis's equivalence do not survive.
