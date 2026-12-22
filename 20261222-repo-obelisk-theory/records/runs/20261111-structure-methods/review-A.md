# Review A of FINDINGS.md (sweeps 1 to 4; items A1 to A5, B1, B4, E4, E5, E6)

Agent-written 2026-11-11 by `starscream` (independent reviewer), a subagent. **tracker #163.** Part A of two; part B (sweeps 5 to 8, C-044 and the loop record) is reviewed separately and is not duplicated here. I am not the owner of any of this work. Nothing here is adopted; approval is Will's alone.

## Version reviewed

The run folder is uncommitted by design. Following my brief, I reviewed the working files as a frozen version pinned by SHA-256. I ran `shasum -a 256` and the hashes match the brief exactly:

```
2ebebbfceabafb90e6529538cf433955324e43ad0c2139865fd1bcfae0eec4b4  FINDINGS.md
c16fc6129ef8191284563f37f017ecd920f04b68eeb0bb0ba346a9f1e53fd5e5  QUEUE.md
066cda6f3be2afdbca93b8962c9a013804f088e97b4909d9b499f13e78674168  brief.md
98af48dbaae0705864bca42bb1fd5f009ed95d72f9163708362c2bc70dba8b18  sweep-1-hidden-state-and-sequences.md
6cd7dfa207e417122dbdd878b962bbfd5a42ef6dd2b8211bad8f6e255ac8608a  sweep-2-kernels-and-regularisation.md
8f916db5807de42504187af4660409057008f2d3177c652f41274effa084c420  sweep-3-relaxation-and-transport.md
1cf1447e8e83bc6fc6c95905ac861921fb61190331ee80f7afd330aebaf8bd4c  sweep-4-order-without-a-clock.md
```

Worktree HEAD: `200810e2`. Records and Lean were read with `git show "claude/session-e13cf057-20261111:…"`. The ref resolved to `1036feea` when I started and had moved to `a18e29a9` by the time I finished. I checked that every file I relied on is byte-identical between the sweeps' commit `13bbce4b` and `a18e29a9`, with two exceptions: C-045 item 3 (one sentence) and C-046's "Why it matters for tests" and limits lines. The Lean modules are `MediumWalk`, `WaveOnLattice`, `InteriorStore`, `DriftDiffusion`, `LatticeDynamics`, `FieldReadings`, `SurfaceBook` and `SurfaceLoop`. I also read C-050 (`Obelisk/BalancedOrDriven`, added at `739f6355`), because it now bears on several claims.

## Verdict: pass with changes (16 findings)

The document handles its subject honestly overall. Every item in my half has a row. The opening caveats are real. The limits are mostly respected, and section 7 is accurate. But several mathematical statements are wrong as worded, or were made stronger than the sweep they summarise:

- one prediction in section 6 would fail on fields that satisfy the very rule it tests;
- the "propagator" equivalence is false as worded;
- a non-uniqueness caveat in section 2 is false for the module's own profile;
- the variational form is carried over to C-046 without the continuous-time hypothesis, which C-046's discrete-step law does not meet.

All of these can be fixed in the text. None needs new work.

## Findings, most serious first

**1. A section 6 prediction fails on fields that obey the lattice rule.** Sentence (section 6, row "C-043 item 2"): "every first-level two-dimensional signature feature of the field vanishes | any does not". Section 2 (C-043) says the same in a softer form: "a two-dimensional signature is built from the same rectangle difference the lattice rule sets to zero".
*Evidence.* Sweep 4, §B1.3, C-043 row, says S6 has two first-level differentials. Only the mixed one, the rectangular increment, is the quantity the rule sets to zero. The other one, (∂x/∂s)(∂x/∂t), "equals F′G′ for such a field, so over a rectangle it is ΔF·ΔG". That is non-zero in general. A worked case: φ(i,j) = i + j obeys `LatticeRule` (it splits as F(i)+G(j), `latticeRule_iff_split`). On the unit square its rectangular increment is 1 − 1 − 1 + 0 = 0, but its product-of-differences feature is 1·1 = 1. Run as written, the prediction would reject a field that satisfies the rule.
*Correction.* "Every rectangular increment (the mixed first-level feature of S6) vanishes on every rectangle | any does not. S6's other first-level feature, the product of the two differences, does not vanish for such fields." Add two notes. The Lean equivalence is proved on the whole integer grid and on the quadrant, not on the cone's own region. And this "test" computes the lattice rule itself: it relabels the rule, it adds no new evidence.

**2. "A propagator is a symmetric similarity exactly when the law is balanced" (section 2, C-046) is false as worded.**
*Evidence.* Sweep 2 §1.3 states it for the π-weighted joint flux Π e^{tQ}, and for every lag t. FINDINGS drops both conditions. Three exact cases:
- (a) Unweighted. Every law on two places is balanced. Rates 1 one way and 2 the other give π = (2/3, 1/3), and the plain propagator is not symmetric: I computed |P − Pᵀ| = 0.29 at t = 0.7, while Π-weighted it is 0. So for C-046 item 4's balanced field law, where π ∝ e^{βΦ} is not uniform, the plain propagator is asymmetric.
- (b) One lag. C-050 item 6 (`oneway_period_three`) has a driven one-way loop of three places at the boundary step, with P³ = I, which is symmetric. In continuous time, the one-way 3-cycle at t = 2π/√3 gives a symmetric e^{tQ} (I computed an asymmetry of 1e−15). Both laws are driven.
- (c) Positive definiteness. C-046's law is a discrete step (`flowStep τ`). Inside the step condition, C-050 item 8's ring of four places (τ = 0.49) has the step factor 1 − 0.49·4 = −0.96, so Π P^n is not positive semi-definite at odd n. Sweep 2's A3-1 says "positive definite at every lag" and covers this only with "steps small enough".

The joining sentence ("has the form C-047 assumes") also overstates. C-047 items 1, 3 and 4 are proved for `sepKernel k`, a kernel of separation. A graph Green's function (γI + L)⁻¹ on a bounded lattice is in general not a function of separation, and it needs the inside points to be nodes of the graph. Sweep 2 itself adds two cautions: C-042's medium is a two-heading walk, not a relaxing law on links, and the module's 1/(1+s²) is not this Green's function.
*Correction.* "In continuous time, a law is balanced exactly when its π-weighted propagator Π e^{tQ} is symmetric at every lag; for C-046's discrete step, exactly when Π(I + τQ) is symmetric. Symmetry at a single later lag does not suffice (one-way loop of three, P³ = I). It is positive definite only for small enough steps. With uniform removal, its time-summed response is a positive kernel on the places; it is a C-047 kernel of separation only if it depends on separation alone, which a bounded lattice generally prevents. Candidate only."

**3. A non-uniqueness caveat for C-047 is false for the module's own profile.** Sentence (section 2, C-047): "if the inside is a continuous spread and not finitely many points, readings everywhere outside do not determine it. The record's finite-point assumption is doing real work."
*Evidence.* Sweep 2 §1.3 states this "for a potential-type kernel" (K8: harmonic potentials and equivalent surface charge). FINDINGS drops the qualifier. For a Gaussian profile the claim fails. The field k∗μ of a bounded inside is real-analytic, so readings on an open outside set fix it everywhere. The Gaussian's Fourier transform is positive everywhere, so μ is determined. Sweep 2 recalls the transform of the module's own instance 1/(1+s²) on ℝ³ as ∝ e^{−|ω|}/|ω| > 0, so the same argument applies to it (this rests on that recalled transform).
*Correction.* "For a potential-type (harmonic) profile, a continuous inside is not determined even by readings everywhere outside (sweep 2, K8). For profiles whose Fourier transform is positive everywhere, such as the Gaussian and, by a recalled transform, the module's 1/(1+s²), it is determined in exact arithmetic, though unstably. Which case applies depends on the profile, which the record leaves free."

**4. The variational form is carried over to C-046 without its hypotheses, and "In short" makes it stronger still.** Sentences: In short 3, "A balanced law is the steepest descent of a known quantity, which gives it a cost of change". Section 2, "a balanced law that is linear in the amounts is the steepest descent of how far the pattern is from the settled one, in a transport geometry built from the law". Section 1 B4: "SPECIAL CASE".
*Evidence.* Sweep 3 §B4(b) gives Maas Thm 1.2 for a finite, irreducible, reversible Markov chain in continuous time. The functional is the relative entropy and the metric uses the logarithmic mean. C-046's laws are discrete steps of size τ (`DriftDiffusion.flowStep`; C-050's assumptions say "change in discrete steps of size τ", and "Not proved: anything in continuous time"). An explicit step is not a gradient flow. At most its continuous-time limit is. What the discrete step keeps is the plain monotone decrease of relative entropy, which holds for every Markov step, balanced or not (sweep 3, P1 caution). Two further gaps. "How far the pattern is from the settled one" glosses the relative entropy, which is not a distance. In short drops "linear", "connected" and "not unique". The non-uniqueness leg rests on a section that was not reached (Maas Sec. 4) and two abstracts. The label "(source read in part)" makes the C-046 transfer look sourced, but sweep 3 calls it "my judgment, a transfer".
*Correction.* In short 3: "The continuous-time form of a balanced law that is linear in the amounts, on connected places, is the steepest descent of the relative entropy against the settled pattern, in a transport geometry built from the law (Maas, read in part; the transfer is the sweep's). C-046's own law is a discrete step, so this holds for its continuous limit, not for the step itself, and the form is not unique." Change the B4 verdict to "RELATED (continuous-time limit)".

**5. "With no loss the final hardness depends only on the total received, not its order or timing" (section 2, C-045) holds for one law only.**
*Evidence.* `InteriorStore.plainRate` is a continuous-time law with the light I held at a fixed number. Sweep 4 extends it to light that varies in time, dρ = κ(1−ρ)dJ − λρ dt. Under that continuous extension with λ = 0, 1 − ρ(T) = (1 − ρ₀)e^{−κJ(T)}, which depends only on the total J. That part is exact. Sweep 4 also says "(exact in the stepped form)", which is wrong. In the stepped form 1 − ρ_N = (1 − ρ₀)∏(1 − κΔJ_n). The product does not depend on order, but it does depend on how the total is split across steps. With κ = 1/2 and ρ₀ = 0, arrivals (1, 1) give ρ = 0.75, (2, 0) gives 1.0, four steps of 0.5 give 0.684, and the continuous law gives 0.632. So in the stepped form timing matters without any loss. Sweep 4's P2 inherits the error.
*Correction.* "Under the continuous form of item 1's law, extended (by the sweep, not in Lean) to light that varies in time, with no loss the final hardness depends only on the total received. In a stepped form, order does not matter, but how the total is spread over steps does."

**6. The ledger line on C-040 drops what must be known, and borrows a conclusion from a different coupling.** Sentence (section 2, C-047): "if supply and losses are recorded, the total held in the stores is known from outside at every time. Its split among patches is not."
*Evidence.* `SurfaceBook.book_balance` is an identity between rates at one moment. In it, `losses` = lostIn + lostOut + Σ lossPlace + Σ lossStore, and the total held includes every place. To get the store total at time t you must integrate, and that needs:
- the starting store total (or the starting total);
- every place's amount, at every time;
- supply;
- every loss, including the stores' own dissipation `lossStore` and the medium's losses `lostIn` and `lostOut`. These are not readings taken outside.

Sweep 1 keeps part of this ("fails as soon as stores dissipate by amounts not recorded"; its P2 assumes stores that do not leak), but FINDINGS drops it. "Its split among patches is not" is taken from C-047, whose field acts through space. C-047's own limits say that C-040 has the inside acting through the surface, and which coupling holds is open. Under C-040 with C-045, each patch's share sent back is a function of its own store. With the patch-to-place shares known, returns by patch can carry information about individual stores.
*Correction.* "If the starting total, every place's amount, the supply and every loss (including the stores' own losses and the medium's) are known, the stores' total follows at every time. Whether its split among patches can be read depends on the coupling. Through space (C-047) it cannot, with fewer readings than points. Through the surface (C-040 with C-045), each patch's return depends on its own store, and this was not worked out." Mark it derived.

**7. The rank condition is never stated, and the section 6 row cannot fail as worded.** Sentences: section 2, "readings at a few places over several moments determine a larger inside when a stated rank condition holds. The record's result is the case where the inside does not change". Section 6: "readings over several moments satisfy the rank condition | they do not".
*Evidence.* Sweep 1 §A1.3 gives the condition. The stack [C; CA; …; CA^{N−1}] must have rank N. Here C is the M × N matrix of profile values from the inside points to the reading places, and A is the known law by which the N weights change. Readings are noise-free, positions are fixed and known, and any input is known. With A = I the rank is rank C ≤ M < N. So "the case where the inside does not change" is right: C-047 item 2 is a one-snapshot statement, and for a static inside repeated snapshots add nothing. But rank is a property of the model (A, C), not of readings, so the section 6 row has nothing in it that could fail. Sweep 1's testable form is P1: held-out prediction stops improving at hidden dimension M for a static inside, and keeps improving up to the observability rank otherwise. Also, no record on file gives the inside's weights a known linear law of change (C-045's store law is non-linear and concerns hardness, not C-047's weights).
*Correction.* State the condition as above in section 2. Replace the section 6 row with sweep 1's P1. Add: "No record supplies such a law; the candidate applies only once one is declared."

**8. The section on untestable record tests includes tests that are not in any record.** Sentence (section 3): "Hidden-regime tests of the lasting states (C-044, C-045, C-049). They depend on a model of noise…".
*Evidence.* None of C-044, C-045 or C-049 contains a hidden-regime test. These are sweep 1's own predictions P3 and P4.
*Correction.* Move the point to section 6 or 8 as "sweep 1's hidden-regime predictions need a noise model the theory does not supply, and the one guarantee read (S3) excludes long-lived hidden states". Drop it from section 3, whose title is about tests that are in the records.

**9. Completeness: one item is in effect dismissed, and named parts are silently dropped.** The owner's direction is that nothing is dismissed. The brief adds: "If an item looks like a poor fit, say exactly why and what would have to be true for it to fit."
- **A2.** Section 1 gives "NOT a structure-recovery method | nothing for the records". Sweep 1 §A2.3 actually gives C-047 as RELATED (it cuts against the hypothesis's premise) and C-042 and C-043 as a SPECIAL CASE (a fully declared synthetic test bed: the two-heading walk is a two-state hidden source), with predictions P7 to P9. A2 is not in section 5, so there is no written "it would fit if". Correction: state the C-042/C-043 test bed and P7 to P9 in the A2 row. If the verdict stays "nothing for the records", move A2 into section 5 with its reason and condition. The QUEUE hook "sequence models as readers of his source families" was not covered; say so in section 8.
- **A5.** QUEUE names "many small edges" and "risk limits". Sweep 3 §A5.6 sets both aside as "not mathematics about the theory". FINDINGS does not mention them. Correction: one line in the A5 row or in section 5, with the reason and what would make them fit. For example: "they would fit only if the theory had a quantity to be allocated or capped across places; none is on file".
- **E5.** QUEUE's third named part, "paths of least work", is missing from section 4. Sweep 3 E5 claim 3 finds it "a definition (the geodesic of a chosen transport metric) or a design problem … not a law of change". Correction: add that row.
- **E6.** "Prototypes on social graphs" is not addressed. Sweep 2 E6-1 restates it for any system with links. Correction: a clause in the E6 row.

**10. The section 4 row on kernels and attention reverses part of sweep 2.** Sentence: "Kernel methods led to attention | loose. Attention has the form of a weighted smoother…".
*Evidence.* The paste's claim, as QUEUE A4 records it, is a link from kernel ridge regression to attention. Sweep 2 §2.3 rates "attention as a normalised, positively weighted kernel smoother" as **solid** (an identity of form). What it finds loose is the link to ridge regression. The row's subject ("Kernel methods") makes the solid part look loose.
*Correction.* "Kernel ridge regression led to attention | loose: attention is a kernel smoother in form (solid) and one associative-memory update (by construction); ridge appears only in multi-layer constructions and synthetic linear tasks."

**11. The cost lines under E5 drop the framework and garble the condition.** Sentences: section 1 E5, "separates holding a gradient (free once settled) from driving a loop (costs continually)". Section 4: "the least work … zero on a graph unless an ease of movement and a duration are fixed". Section 2: "keeping the pattern going costs at a positive rate".
*Evidence.* Sweep 3 says the field-held gradient "costs nothing in the dissipation bookkeeping once it has settled (whether producing the field costs anything is outside C-046)". That is the entropy production of a Markov jump process, applied to amounts after dividing by the total. It is finite only if every link has positive rates both ways, and C-050 uses one-way loops. On a graph, Dechant (sweep 3, Sec. III, eq. 58) gives no positive minimum unless the **activity**, the mean number of transitions, is capped. A duration alone does not suffice: in finite time the minimum is 2𝒲 artanh(𝒲/⟨M⟩), and it tends to zero as ⟨M⟩ grows. "Zero" should be "can be made arbitrarily small". Sweep 3's own body says "time (diffusion case) or a cap on activity (graph case)", and its finding 4 is already the looser phrasing.
*Correction.* Section 1: "in the dissipation bookkeeping of stochastic thermodynamics (rates positive both ways), a field-held gradient has no upkeep once settled, whether making the field costs anything is outside C-046, and a lasting loop current has upkeep at a positive rate". Section 4: "the least dissipation has no positive lower bound on a graph unless the activity is capped; the transport distance itself is a geometric number, not a work".

**12. The A1 poor-fit entry ties a statistic to activation's measure.** Sentence (section 5 item 1): "An estimate of how strongly a regime holds would drift toward a measure of activation, which is excluded."
*Evidence.* This is offered as a warning, but it still says that a regime-strength estimate approaches a measure of L2. That is a claim about how activation could be measured, which the brief's first limit and W-082/W-083 exclude: no method is approved, and success, compliance and the like are not activation. Sweep 1's condition also had a second half, "keep any regime-strength number from being read as L2", which section 5 drops.
*Correction.* "A fitted regime-strength number is not activation and must not be read as it or as its measure; the theory has no approved measure of activation. It would fit if an application declared in advance, on grounds other than the fit, which regime counts as operative, and the result were treated as the application's."

**13. Rows on the Platonic hypothesis and on hidden-state guarantees are stronger than their sources.**
- "later work found the alignment falls sharply at scale". Sweep 1 (S7 §3.2.1) reports a fall from 0.135 to 0.008 as the number of paired examples grows from 1,024 to 15 million. "At scale" reads as model size. FINDINGS also drops sweep 1's partial reply (S31, abstract only: the trend persists for newer models with clean captions).
- "which C-047 proves is not so for readings outside the cone": the proof covers fewer reading places than inside points (item 2) and one-direction readings (item 4), under C-047's encoding. Add those conditions.
- A1 row, "the standard fitting guarantee excludes hidden states that stay put for long": this is the one local guarantee read, for a two-state chain with Gaussian outputs and starts near the truth (S3, read in part). Say so.

**14. Section 8's conduct account is partly wrong for sweeps 1 to 4.**
- Sweep 1's lapse was not a request "with, or just before" its grant. Its words: "the fetch followed the grant by some seconds, because I ran the gate in the background". That is grant-to-request latency, the same as sweep 2's design note. Correct the description, or list sweep 1 with sweep 2.
- "One sweep did not read a robots file for the API's own host": none of sweeps 1 to 4 reports reading one. Name the sweep, or say that no sweep in 1 to 4 reports it.
- Market vocabulary: sweep 3's query 20 ("optimal stopping mean-reverting Ornstein-Uhlenbeck spread") uses "spread", and the source it cites (Leung–Li, abstract) poses entry and exit for a "price spread". Sweep 3 says no market claim is taken from it. Section 8 should list it with queries 9 and 13.
- The counts are right: 24, 24, 23 and 24, and 182 in total.

**15. The findings are stale on records that moved during the run.** The opening says the branch moved to `214cf9d7`. It is now at `a18e29a9`, and C-050 (`739f6355`) bears on several statements:
- C-050 proves In short 4 and section 3's first bullet (the settled pattern does not show balance; a loop of net current does) as Lean theorems, and corrects C-046's test sentence. FINDINGS presents these as unchecked sweep findings.
- C-050 item 8 (alternation inside the step condition) defeats sweep 2's A3-1 and sweep 4's P3 for C-046's discrete law. Both are stated for continuous time or for small steps, but FINDINGS does not say so.
- A note for part B: C-050 item 6 (boundary-step periods 2 and 3) bears on section 5 item 2's "None is on file". Section 2's "The one place a rhythm exists on file" already contradicts that sentence, and C-043's walk is in Lean on a line, not a ring.

*Correction.* Update the opening and cite C-050 where it applies. This is reported, not checked: I did not rebuild `BalancedOrDriven`.

**16. Smaller wording points.**
- A5 row: "a test … needing no fitted constant" should read "needing no knowledge of κ, with arrivals held steady". The product (1 − ρ*)(κI + λ) = λ is exact for constant I; I checked three cases, all 0.5 at λ = 0.5. ρ* and the return speed are themselves estimated, and `plainRate` has I fixed.
- Section 2 C-042: "three independent estimates" should read "three estimates". Independence is not shown, and the Baum–Welch one needs a noise model.
- Section 1 A1, "The two-heading walk … is a two-state hidden chain": `MediumWalk.step` is a deterministic split of amounts with fraction a. It is the forward equation of a two-state heading chain for 0 ≤ a ≤ 1, and its imbalance factor 1 − 2a is that chain's second eigenvalue (`imbalance`: (1 − 2a)^t (pD − pX)). That much is correct. But it is "hidden" only when headings are not recorded, and modelling arrivals needs the pair (index, heading) as the hidden state, not the heading alone.
- In short 3, "Readings over several moments can determine an inside that one snapshot cannot": add "if the inside changes by a known linear law".
- B1 row, "fits 'moments in order and nothing more'": sweep 4 marks this as its judgment. Say so.
- Terms that need a one-line gloss for the owner: propagator, steepest descent, transport geometry, rank condition, similarity (Gram) matrix, self-exciting process, mean-field.

## Answers to the specific questions in my brief

- (a) True and exact for constant light I: (1 − ρ*)(κI + λ) = λ, whatever κ and I. "Whatever its arrivals" needs "steady arrivals" (finding 16).
- (b) Exact only for the continuous law, extended to light that varies in time, which is not in Lean. False for a stepped law (finding 5).
- (c) Right only for the rectangle-increment features. The product-of-differences feature does not vanish (finding 1). The Lean equivalence holds on ℤ² and ℕ².
- (d) Right as a forward equation for 0 ≤ a ≤ 1, with 1 − 2a exact. "Hidden" is conditional (finding 16).
- (e) The variational form needs a continuous-time, connected, reversible, linear law and is stated for the relative entropy. It does not carry over to C-046's discrete step. "Not unique" is fair, but rests on abstracts and a section not reached (finding 4).
- (f) It is not a garbling into "the transport distance is zero"; the row's subject is "the least work". But the condition is garbled: on a graph it is a cap on activity, and "zero" should be "arbitrarily small" (finding 11).
- (g) The condition is rank [C; CA; …; CA^{N−1}] = N. "The case where the inside does not change" is right (finding 7).
- (h) Not as worded. It also needs the starting total, every place's amount, and losses including those of the stores and the medium (finding 6).
- (i) Symmetric in the π-weighting, not plain. "Exactly when" needs every lag in continuous time (or the one-step matrix in discrete time). The joining overstates (finding 2).
- (j) Fair only within the dissipation bookkeeping of stochastic thermodynamics, with rates positive both ways, and with the sweep's exclusion of the cost of making the field restored (finding 11).
- Limits. "Rounded crossover … most gradual near the top point" is in sweep 7 (P7) and does not appear in FINDINGS. FINDINGS line 108 keeps only "a rounded crossover", which is part B's to judge. A note for part B: C-044's proved threshold is sharp for a deterministic finite system, so "any switch in a finite record would be a rounded crossover" holds only where places fluctuate. Nothing in my half gives a meaning to the density line, the third reading, the room around the cone or "approached but never reached". Section 7's statement that "work" is not identified with the work in the surface sentence matches sweep 3, Claim 4. No market or strategy claim is made. Section 5 item 1's "it would fit if" is a condition on an application, not a proposal; the activation sentence is finding 12. Nothing is built on a pairing or angle from A.
- Quotations. Will's words in QUEUE.md ("don't derail…", "tack on to the previous:") and the three questions are labelled as typed in this session, not in the ledger, or as read in the paste. FINDINGS §9 labels them the same way. I cannot check them against the repository, and I did not open the transcript. The approved-text quotations check out against `theory/CURRENT-POSITION.md`: "Reliable extraction alone does not establish coordinates." is exact (line 241), and the no-detector point matches line 17. The paraphrases of lines 31 and 239 are not in quotation marks and are faithful.
- Fitness. "In short" is plain and mostly true. Items 3 and 4 need the corrections in findings 4, 7 and 15.

## What I checked

- File hashes, the branch commits, and that the files I read did not drift between commits.
- brief.md, QUEUE.md and FINDINGS.md in full; sweeps 1 to 4 in full.
- The records C-040, C-042, C-043, C-045, C-046 and C-047 at the sweeps' commit and at the tip, and C-050 at the tip.
- The Lean source of `plainRate`/`plainRest`/`plain_closed_form`, `LatticeRule`/`latticeRule_iff_split`/`latticeRuleNat_iff_split`, `MediumWalk.step`/`imbalance`, `DriftDiffusion.flowStep`/`netFlow`, `FieldReadings.reading_pos`/`exists_hidden`/`sepKernel` uses, `SurfaceBook.Book`/`losses`/`book_balance`, and `SurfaceLoop.loopM`/`loopM_quad`.
- Exact small computations in a pure-Python scratch run, no file kept: the two-place propagator, the one-way 3-cycle at t = 2π/√3, the discrete one-way loop P³ = I, the ring-of-four step factor, the product in (a), the stepped arrivals in (b), and φ = i + j in (c).
- Query counts across all eight sweeps (sum 182) and the lowest printed allowance (7,907, sweep 8).

## What I did not check

- Sweeps 5 to 8, C-044's mean-field and critical claims, and section 2's C-044, C-041 and sweep 6/7/8 bullets (part B).
- Any source paper. I read none, did no web access, and have only the sweeps' accounts of them. The recalled facts the sweeps flag (Weyl's monotonicity, the Fourier transform of 1/(1+s²), sums of exponentials) were not checked in a source.
- I built no Lean, so the C-050 and `BalancedOrDriven` theorems are cited from the record, not rebuilt.
- The session transcript, so the owner's quoted words cannot be checked.
- The Emergent Mind API host's robots status, and the gate log.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** `FINDINGS.md` at sha256 `2ebebbfc…`, uncommitted (tracker #163). The folder was first committed in `b7a8733e`, which preserved it from an uncommitted working copy. `FINDINGS.md` there says "All 36 findings are applied here. The corrected text was not rechecked." This section rechecks part A's 16. I checked each by its corrected sentence in `FINDINGS.md`.

| Finding | State | Evidence at b7a8733e (`FINDINGS.md`) |
|---|---|---|
| 1. Signature prediction fails | closed | Line 97: the rectangle increment only, "The other first-level feature, the product of the two differences, does not vanish", and the Lean equivalence is on the grid and the quadrant, not the cone's region. |
| 2. Propagator equivalence | closed | Line 92: "weighted by the settled pattern, … at every lag", the discrete one-step form, and "Symmetry at a single later lag does not suffice". |
| 3. Non-uniqueness for C-047 | closed | Line 106: potential-type profiles against profiles of another kind, and "Which case applies depends on the profile". |
| 4. Variational form | closed | In short 3 and section 2: the continuous-time limit and relative entropy, and "not for the step itself". |
| 5. No loss, order and timing | closed | Line 83: "In a stepped form, order does not matter, but how the total is spread over steps does." |
| 6. Ledger line | closed | Line 105, as corrected and marked derived. |
| 7. Rank condition | closed | Line 103 states the stack condition, with "No record supplies such a law". The section 6 row (line 173) is replaced by sweep 1's P1. |
| 8. Hidden-regime tests not in records | closed | Moved out of section 3 (line 176). |
| 9. Completeness | closed | The A2 row (line 46) has P7 to P9. A5's "many small edges" and "risk limits" are covered. The E5 row has "paths of least work" (lines 63, 144). Prototypes on social graphs and the source-family hook are in section 8. |
| 10. Kernels and attention | closed | Rows corrected (ridge regression loose, kernel smoother in form). |
| 11. Cost lines | closed | Line 63: "in the dissipation accounting of stochastic thermodynamics (rates positive both ways)". |
| 12. A1 and activation | closed | Line 150: "A fitted regime-strength number is not activation and must not be read as it or as its measure". |
| 13. Platonic and guarantee rows | closed | Line 127 ("as the number of paired examples grows"; the clean-caption reply; the C-047 conditions). Line 45 (the two-state Gaussian guarantee). |
| 14. Conduct account | closed | Section 8 (lines 191–192): sweeps 1 and 2 are described as grant-to-request spacing; sweep 3's "spread" query is listed; "Only sweep 8 reports that it did not read a robots file". |
| 15. Stale on C-050 | closed | C-050 is cited 11 times, including In short 4 and section 3's first bullet. |
| 16. Smaller points | closed | "needing no knowledge of its uptake constant, with arrivals held steady" (lines 49, 82); "three estimates … not shown to be independent" (line 112); "'hidden' only where headings are not recorded" (line 45); "if the inside changes by a known linear law" (line 33); "(sweep's judgment)" on B1 (line 50); the glossary (line 21). |

Bookkeeping, not a finding: `FINDINGS.md` line 9 ("The corrected text was not rechecked") is stale with this recheck and the one in `review-B.md`.

RECHECK: 0 open
