# What the December 31 mathematics release gives Obelisk

[Interactive comparison experiment](explorer.html) · [All 55 manuscript links](papers.md) · [Native program](ReturnSign.obl) · [Receipt](native.json) · [Independent checks](checks.txt)

**The most useful transfer is to ask when an observation becomes sufficient.** A present measurement, an observation made along the way, an entire future response, and a rule for choosing where to look have different powers. This report tests that distinction on Obelisk’s existing 44 histories. The finite results below stand independently of the new manuscripts.

## 1. What is actually in the release

I pinned [openai/math at a2bbc6fd](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/history.md#L5-L82), dated December 31, 2026 in the history. The [repository introduction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/README.md#L1-L21) calls the generator an unnamed internal model and describes the manuscripts as raw research data with varying verification status. There are 55 paper links across the four families, including 39 arithmetic entries with separately lettered papers. I matched 27 of the 55 PDF paths to the [formalization catalogue](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/formalization.yaml). A match identifies a source associated with a formalized result. It leaves the remaining contents of that manuscript unaudited. I inspected selected theorem statements, proof entry points and methods. I did not review all dependencies or rebuild the OpenAI Lean library.

**How to read the Lean files.** A [comparator challenge](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/ComparatorChallenges/GrandRiemannHypothesis.lean#L300-L328) specifies a target and can end in `sorry`. Its [implementation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/OAI/NumberTheory/Langlands/Challenges/GrandRiemannHypothesis.lean#L36-L67) supplies a proof term with imports. Evaluating a claim requires checking the proof, the definitions and the match to the intended mathematics. For example, the Lean target here quantifies over an atlas and specifies incomplete Euler products, while the paper states the result for completed standard L-functions. I have not independently verified that bridge. [Comparator instructions](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/ComparatorChallenges/README.md)

### Vacuum collapse • 390

[Paper I](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L143-L155) claims an open family of smooth vacuum initial data with a unique maximal globally hyperbolic development up to the usual geometric equivalence, followed by a continuum of inequivalent smooth extensions. Predictability fails at the continuation beyond a Cauchy horizon. The usual uniqueness of the Cauchy evolution within its domain persists. Weak censorship concerns visibility. [Paper VI](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-VI-Black-hole-formation-and-the-concealment-of-vacuum-singularities-December-30-2026/build/main.tex#L136-L152) treats a different regime in which a black hole forms and very high curvature can remain visible.

The [smooth futures theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L3383-L3409) is unusually relevant. Under its branching hypotheses, the readings along a fixed rest axis of a qualifying observer have the same derivatives of **every order** at the crossing. For any two different labels their equality times just beyond it form a locally finite set. At fixed sufficiently early positive time the *whole derivative sequence* embeds the label space. This does not assert that one fixed scalar sample separates every pair. [Lean entry](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/OAI/MathematicalPhysics/VacuumCollapse/CosmicCensorship/CauchyHorizonBranching.lean#L330-L352)

**Obelisk translation.** On those cases take R to be the crossing derivatives and q to be the extension label. R fails [F15](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) even when all derivative orders are retained. Conditional on the paper, no finite binary supplement could label every extension. A chosen yes/no question about the extensions has a different cost. [F21](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) needs a specified continuation with a defined response. If the same prescribed probe has several lawful outcomes, record the possible responses or explicitly include an extension label in the cases. Neither step selects the actual extension. This also separates genuine nonuniqueness from an observer who forgot the past.

### Unforced Navier–Stokes • 388

[Paper IV](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-IV-Stability-of-a-self-sustaining-cascade-December-28-2026/build/main.tex#L42-L83) claims a single first singular site for open sets about a smooth compactly supported divergence-free velocity on ℝ³ for each positive viscosity. The speed claim concerns the supremum norm growing like (T−t)⁻¹ᐟ² as t approaches T. The [finite-history criterion](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-IV-Stability-of-a-self-sustaining-cascade-December-28-2026/build/main.tex#L1155-L1176) and [transfer theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-IV-Stability-of-a-self-sustaining-cascade-December-28-2026/build/main.tex#L1243-L1267) explain how one uninterrupted solution would pass successive tests on shrinking intervals. [Paper V](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-V-Returning-profiles-and-control-across-viscosities-December-28-2026/build/main.tex#L285-L315) distinguishes return of a rescaled profile class from the time, site, phase and orientation of its realization. [Lean entry](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/OAI/MathematicalPhysics/NavierStokes/WholeSpace/StableFirstSingularities.lean#L27-L56)

**Obelisk translation.** Test each transition on the same surviving history, including entry to the next regime. A fresh witness for each finite stage need not be a single compatible run. A profile can recur after discarding a transformation that future readers care about. Obelisk’s grade, signed action and actual history provide three precise return tests. Turning an infinite sequence into a finite-time event would additionally require a duration law and a convergence argument. Neither comes from the turn alone.

### Newtonian gravity • 391

[Paper I](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Sharp-phase-volume-thresholds-for-Newtonian-explosion-and-superhyperbolic-escape-December-29-2026/build/main.tex#L96-L147) claims positive phase volume for finite-time noncollision escape from six bodies in the plane or space for arbitrary positive masses. Complete superlinear escape starts at five. A positive volume is a positive probability under a law with suitable support and density. It is no estimate of everyday likelihood. [Lean entry](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/OAI/MathematicalPhysics/NewtonianGravity/One/NewtonianEscapeThreshold.lean#L41-L66)

[Paper III](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Tidal-observation-and-steering-in-the-Newtonian-N-body-problem-December-29-2026/build/main.tex#L80-L127) is especially actionable. Its measured transport theorem links tidal information, a controlled permutation, and explicit error and lost flux on the same encounters. [Paper IV](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/build/main.tex#L125-L148) claims a universal output law for a particular decoder and launch conditions. The equality is distributional. [Paper V](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Newtonian-explosions-and-superlinear-escape-in-the-semiclassical-limit-December-29-2026/build/main.tex#L6696-L6724) separates computing each bounded-window answer from computing how large a detector must be to reach a specified error. Under its assumptions the latter requires the halting jump. [Lean entry for the probability claim](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/OAI/MathematicalPhysics/NewtonianGravity/Four/NewtonianHaltingProbability.lean#L80-L111)

**Obelisk translation.** Count what the system can actually read, when it reads it and which actions the readings enable. Separately price finding a sufficient observation schedule. A known finite bank admits exhaustive search. No undecidability conclusion about Obelisk follows. [F16](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md) keeps an exhausted computation separate from attained conflicting answers.

### Arithmetic tensor curve • 389

The [guide](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L206-L231) describes a tensor price additive under tensor products at fixed sites and monotone under separate linear maps. [VII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/paper.tex#L191-L211) claims critical-line zeros and temperedness for unitary cuspidal GLₙ over number fields. Its [joint spectrum](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/paper.tex#L303-L327) couples commuting actions. [VIII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L119-L132) claims reciprocity and functoriality for general linear groups. [XXIX](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIX/paper.tex#L203-L228) gives an example in which Galois traces agree while extension classes and periods differ. These statements do not identify an arithmetic tensor curve inside Obelisk.

**Obelisk translation.** Ask exactly which resource composes multiplicatively, what survives changes of representation, and what a compressed invariant loses. Section 3 answers this directly for the measured sign example. It uses elementary matrix algebra. No conjectured result in arithmetic is needed.

## 2. An exact detector experiment on the existing bank

**Source.** [Blueprint 25 contract](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89b0c458b87620048ef282efb66c466da6ee318d/new/blueprint-derive/contract.json) · [grammar](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89b0c458b87620048ef282efb66c466da6ee318d/new/blueprint-derive/REPORT-25.md#L13-L37) · [original measurement prices](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89b0c458b87620048ef282efb66c466da6ee318d/new/blueprint-derive/REPORT-25.md#L169-L196) · [joint controller](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e0bec729ef48cdebdecca142ad4bb9af8d9504c7/new/joint-acquisition-frontier/ALGORITHM-DERIVED-CONTROLLER-20270101.md#L5-L31)

Every admitted word starts at grade 128. A, B, C and D have grades 36, 96, 67 and 99. Each hits twice, only on positive comparison, and XORs its grade into the target. E at position five has grade 100, requires a zero comparison and leaves the target unchanged. Final sign is the inversion parity of the eight paid letters under the supplied signed convention. The generator finds the exact 44 contract words, 28 positive and 16 negative. All return to 128.

**Experiment I added.** Select a fixed set of pairs (stage t, probe p) before the run. Each returns one bit B(p,xₜ) on the target grade after that committed stage. The decoder sees only these bits. It has no actor log, phase readout or feedback for choosing probes. Multiple reads at a stage are permitted. Committed-stage synchronization, available comparisons and noninterference are supplied. The price counts scalar comparisons, separately from access, storage and decoding. This differs from Blueprint 25’s letter-or-absence probes on all 231 prefixes.

| Probe menu | Minimum for final sign | Minimum for exact completed word |
|---|---:|---:|
| Only the installed A–E individually | 6 | 8 |
| Any fixed binary grade as anchor | **4** | **7** |

All four minima were reproduced by two searches. For every conflicting pair a probe either separates it or leaves it unresolved. A selected set succeeds exactly when it separates every conflicting pair. [Generator](check.py) searches for such sets. [Independent verifier](verify.py) starts from the pinned words, checks their transitions and tests subsets of every distinct nonconstant partition across stages 0–9 and all 256 possible anchors. There are 22 installed-only cuts and 37 unrestricted cuts. At the minimum sizes there are respectively 9, 195, 4 and 1,396 successful subsets, in row order. Complementary tests count as one cut.

**Critical access condition.** A combined profile counts as one comparison only if it can be presented as one probe. For example B(A⊕B,x) equals B(A,x)⊕B(B,x). If those must be separately acquired, use the installed-only row. The result does not install the combined profile.

### A four-read witness

Write U = A⊕B = 68 and V = A⊕C = 103. The four bits are

| a | b | c | d |
|---|---|---|---|
| B(U,x₂) | B(V,x₃) | B(V,x₆) | B(U,x₇) |

The negative-sign bit obeys

**q = a ⊕ b ⊕ c ⊕ d ⊕ ((a ⊕ d) ∧ (b ∧ c)).**

All 16 input patterns occur. The formula needs exactly two paid `change` operations on these inputs. Its Boolean polynomial contains cubic terms abc and bcd. With only XOR, constants and one AND, degree is at most two. The displayed construction attains two. The [native run](native.json) separately synthesizes within two and rejects one.

Three more readings B(A,x₁), B(V,x₂) and B(U,x₆) distinguish every completed word. Two controls explain the difference.

- `ABBDECADC` and `ABBDECCDA` have opposite signs. Their entire grade trajectories agree through stage six and they finish at 128. Even the full grade history through six cannot decide the sign. Stage seven suffices with the four scheduled readings.
- `AACBEBDDC` and `ABBAECDDC` both give 1111 and positive sign. The sign record forgets which history actually occurred.

A single final grade would need just one unrestricted extra label bit to record the sign if an issuer already knew it. Here four scalar comparisons are necessary to *acquire* it under the fixed test menu. This is the distinction between a minimum record and a minimum way to obtain it.

## 3. Exact composition law for an early observer and a late observer

Take the four-read panel above. One observer sees (a,b) before E. It can send one deterministic message. The receiver sees (c,d) afterward and must recover the sign exactly. Assume a common fixed code and no other information. Since all 16 combinations occur, the sign matrix, in row and column order 00, 01, 10, 11, is

| Early / late | 00 | 01 | 10 | 11 |
|---|---:|---:|---:|---:|
| 00 | + | − | − | + |
| 01 | − | + | + | + |
| 10 | − | + | + | − |
| 11 | + | − | + | + |

Its four rows are distinct. The early observer must send one of four messages, even though the output needs only one bit. The real rank is three because the third row is the negative of the first and the first, second and fourth are independent.

**For k independent complete copies with all combinations admissible**, suppose the only joint target is the product of the k signs. The exact number of possible messages required is

**N(k) = 2 · 3ᵏ − 2ᵏ.**

Proof. The combined response table is the tensor power of the displayed matrix. By F15 two early inputs can share a message exactly when their full response rows agree. Normalize each factor row by its first entry. There are three normalized types. One admits either orientation and two have a fixed orientation. Normalized product rows distinguish their tuples of types, since fixing all late inputs but one at 00 recovers each normalized factor. Of the 3ᵏ tuples, exactly 2ᵏ avoid the two-orientation type and contribute one row each. Each remaining tuple contributes two opposite rows. A type tuple plus its orientation when needed attains the bound. This proves necessity and sufficiency. The [replay](checks.txt) counts k = 1 through 5 directly.

| Copies | Real rank | Messages for product | Fixed bits | Messages for every individual sign |
|---:|---:|---:|---:|---:|
| 1 | 3 | 4 | 2 | 4 |
| 2 | 9 | 14 | 4 | 16 |
| 3 | 27 | 46 | 6 | 64 |
| 4 | 81 | 146 | 8 | 256 |
| 5 | 243 | 454 | 9 | 1,024 |

The rank multiplies exactly. For individual signs the early observer must distinguish every tuple of original rows, giving 4ᵏ messages. For the product alone the asymptotic rate is log₂3 bits per copy. The first fixed-width saving is at five copies. This saving concerns one-way communication after the reads. It gives no saving in the cost of obtaining them. Correlated preparations, unrecorded commitments or later requests for individual signs change the problem. This is a derived result for the panel, with no priority claim.

## 4. How to leverage this without adding assumptions silently

1. **Controller and acquisition.** Feed the four-bit reader from actual committed updates and charge the synchronizer. Remove its stage labels, allow a missed E or a duplicate request, and retest. A failure would localize the extra information needed for this implementation. [Stopped-world control](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89b0c458b87620048ef282efb66c466da6ee318d/new/blueprint-derive/native/Stopped.obl)
2. **Return and history.** Test signed return, exact undo and observed intermediate guards separately. A replacement preserving the total signed action can change all intermediate observations. [Guarded-word scope](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e0bec729ef48cdebdecca142ad4bb9af8d9504c7/new/joint-acquisition-frontier/GUARDED-WORD-NORMAL-FORM-20270101.md#L29-L35)
3. **Joint resources.** For a proposed composition state the task as product, tuple or arbitrary future query. Test admissible tuples before tensoring. The first case above can compress information that the other two may require.
4. **Evidence.** Keep the mathematical claim, independent test specification, executable receipt and hypotheses separate. A useful next formal statement is the row-count theorem for an arbitrary finite ±1 matrix with r normalized row types, s of them occurring in a single orientation. The same proof gives 2rᵏ − sᵏ for nonempty independent copies.

## Replay and limits

- `python3 check.py` regenerates the admitted bank and finds minimum separating sets. `python3 emit.py` checks the bank against [contract.json](contract.json) and regenerates [bank.csv](bank.csv) and [ReturnSign.obl](ReturnSign.obl). `python3 verify.py` independently checks the enumerations, formula, matrix powers and saved native receipt. The scripts use standard Python 3.10+.
- I matched all 14 build inputs against [Blueprint’s engine manifest](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89b0c458b87620048ef282efb66c466da6ee318d/new/blueprint-dec21/archive/engine.sha256) and used its [directory layout](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89b0c458b87620048ef282efb66c466da6ee318d/new/blueprint-dec21/replay.py#L30-L47), including the repository’s `obelisk-core-stand-in`. Rust 1.90.0, `cargo build --locked`, then `obelisk-lang run ReturnSign.obl` twice, both exit 0 with identical JSON. All 21 judgments were satisfied. The receipt contains the input SHA-256. The program computes comparisons on supplied grade columns, checks force, coverage, derivation, exact identification, deletions and the one-versus-two gate budget. The search over panel choices and the tensor argument are external to the interpreter.
- No live controller was modified. There is no physical execution claim, full v8 Core replay, new Lean certificate or independent verification of the four OpenAI proof families. The controlled 44-case experiment establishes no theorem about gravity, fluids or L-functions.

