# The Four-Edge Star Theorem

**Every finite-dimensional solution in the split exterior model with unmarked sites 01,02,03,04 has a Pauli replacement in no greater dimension. The possible finite minima are exactly 8, 16, 32 and 64.** All five labeled star placements follow by relabeling. The other placements are outside this theorem.

[Written proof](Proof.md) · [Interactive atlas](index.html) · [8K vector poster](preview.svg) · [Solver](solve.py) · [Kernel checks](Probe.lean) · [Axiom ledger](Probe.log) · [Receipts](SHA256SUMS)

![A violated three-row relation in the four-edge star](overview.png)

This is a written research proof pending external review. It uses the five-row odd pentagram, private rows a and b, no private c, and both exterior types ac and bc. It allows arbitrary splittings, weight-four columns and noncentral commutators. The term replacement permits reassignment of the variables. The unrestricted eight-equation question remains open outside the established regimes.

## Replay and scope of checks

Run the following in this folder on the original host. The optional prior replay uses the local copy.

~~~sh
shasum -a 256 -c SHA256SUMS
bash replay.sh
bash replay.sh --prior
python3 solve.py '[[0],[0,4],[0,4],[0],[2,4],[1,4],[3,4],[2],[3],[3]]'
~~~

The solver accepts the ten lists of masks in edge order 01,02,03,04,12,13,14,23,24,34. The bits 1,2,4 mean a,b,c. An empty list means a missing site. The example is the three-row conflict. Output tags are triples of site index, mask and Pauli word. Site −1 means an exterior variable. Missing tags on the original supports get identity. Word (p,m) means i raised to p times the tensor word with successive low-to-high bit pairs giving X then Z exponents. The sign convention is ++++− for the core and +++ outside. See §3 of the proof for arbitrary signs. A null answer means infeasibility within the model.

| Layer | Evidence |
|---|---|
| [Written proof](Proof.md) | Common sector bound, Pauli construction, geometric case proof and saturation argument. The operator decomposition and the general equality theorem are paper-level. |
| [Lean 4.36.0](Probe.log) | 57 new theorems, including 40 explicit signed rows, the common flip identities, scalar even sum, two and three product signs, geometry representatives, character tests, arithmetic and both finite recovery diagnostics. The concrete row checker uses an explicit phase and bit encoding. A separate lemma uses Obelisk.BinarySign.compiled_action. The general correspondence of the two encodings is supplied mathematically. |
| [Exact finite pass](verify.log) | Each of three matchings has 22 abstract records. The 10,648 triples give 27,244 admissible selections before shrinking. 24,148 direct constructions, 193,184 row checks and 3,096 subset reductions. There are 96 rank-one and 336 rank-two residual sign conflicts. These count records and selections, with c-bearing witness masks represented by c alone. |
| [Second implementation](independent.log) | Recomputed row and column spans by subset sums, checked all restricted minima, checked all 21 displayed assignments on every basis vector. [Solver run](solve.log) also exercises high masks and infeasibility. |
| [Native replay](native.log) | Obelisk core checked the SHA-256 receipt on the Petersen comparison, four symmetric block forms and two finite recoveries. The local suite ran recovery, finite_model and charges. Both recovery diagnostics have minimum one bit. The engines receive exact finite data from the deduction. |
| [Prior fixtures](prior.log) | The earlier study was copied and its replay chain run inside the new folder. The three-site single-neighbor route fails here because every active site meets two holes. [New stress test](stress.log) checks both orientations on the four-site star. |
| [View checks](atlas.log) | The atlas uses projected 3D coordinates for both graphs and the sign cube. Coordinates of graph nodes are for layout. The cube coordinates are exact sign bits. Simulated DOM tests cover rotations, both graph modes, all systems, 16 repair views and 1,472 basis paths. |

Lean ran single-file with one worker and warnings as errors, using only the read-only cache. The permitted axiom set is propext, Classical.choice and Quot.sound. See [audit.py](audit.py). No build or checkout edit is required. The native scripts use the installed study paths.

## 1. What the record forced

The full record consists of supports and prescribed signs. The target is minimum solution dimension across Hermitian involutions with the row tests. In [Proof.md](Proof.md) the active sites form three disjoint crossings. At forced crossings the two local c flip ratios are opposite involutions. Rigid sites supply the other necessary ratios. This gives a binary incidence matrix B with rank r. When one more qubit is affordable it can correct every remaining sign. At saturation the selected operators have scalar commutant. Their relations constrain even a single nonzero character component of the exterior operator. This yields the exact formula
\[
 d_{\rm unitary}=d_{\rm Pauli}=8\min_{L,U}2^{r+\epsilon},
 \qquad \epsilon\in\{0,1\}.
\]
Here ε records failure of either exterior sign test for the particular selection. Only a duplicate row or the sum of two rows equaling the third can make the correction unavoidable after optimization.

| [System](data.json) | Selected holes | B rows as four-bit masks in decimal | Requested signs | Rank | Minimum |
|---|---|---|---|---:|---:|
| Free pairs | none | none | none | 0 | 8 |
| Equal signs | 02 | 0,2,2 | +++ | 1 | 16 |
| Duplicate row | 02 | 0,2,2 | +−+ | 1 | 32 |
| Three-row conflict | 02,03 | 4,2,6 | −++ | 2 | 64 |
| Full rank | 02,03,04 | 12,10,8 | ++− | 3 | 64 |

In these examples the lists force the displayed orientations and hole set up to harmless free choices. In particular the last two realize the same sharp maximum by different mechanisms.

## 2. What it did NOT force

**The Collective Flip Collision Theorem.** In the free-pair system allow c tags at all four holes. Keep the six binary pairwise comparisons of the four hole flip signs. The target is the complete four-bit vector. The 16 assignments in data.json under collision use dimension 16 with common supports, filling unused c tags with identity. Vectors 0000 and 1111 have the identical all-zero record. Each fibre consists exactly of a vector and its complement.

**The Lost Exterior Sign Theorem.** Restrict to the equal-sign and duplicate-row systems above. Their exact lists are in [solve.log](solve.log). The erased record (2,0,2,2) keeps the hole mask and the three B rows. The change is from a to b at 24 and on the companion at 13. Their dimensions are 16 and 32. Rank and collective incidence alone lose this distinction.

**The Unsigned Star Theorem.** For a specified representation, even the weaker demand that one exterior factor fix every flipped c tag can fail. In [stress.py](stress.py) set J=P₀₁ X₄Z₄, R=(3I+4J)/5 and G=RZ₄. Put G on c at 01 and P₀₁G on the empty tag. Use empty totals on 02,03,04. Put 12,13 on c, 14 on a and 23,24,34 on b with the other singleton tags available. Take W=G P₁₂ P₁₃, V=I. In a second block swap a and b and W and V. Reset private products. Then GG′=R²=(−7I+24J)/25 and the direct sum fails both individual tests, in different blocks. The same supports allow G=I and just the first orientation on three qubits. Thus this is a counterexample to the input claim only.

## 3. Exact minimum repair

Both diagnostics allow only the stated probes and have no future operations. They use exact algebraic values. For the collective diagnostic, Obelisk.recovery_iff_constant_on_fibres rules out a decoder on the six comparisons. Read the first bit, then xor it with its three comparisons to obtain the other bits. For the two-system diagnostic the same theorem rules out a decoder on the common record. Read the requested exterior sign bit at 13, returning 16 for zero and 32 for one. Each repaired target is constant on fibres, giving an attaining decoder by the converse direction of the same theorem. The collisions force at least two symbols in each diagnostic. The minimum is exactly one bit in each. This is separate from the one extra physical qubit in the sign-conflict constructions.

## 4. Next foundational reduction

The star adds five labeled placements to the 387 counted in the [previous study](prior/README.md), giving 392 of 1,024 empty-mask patterns under those sufficient results. The next four-hole representative 01,02,03,12 has an isolated active site and a path of five active sites. Interior active totals now participate in two pair constraints. The unresolved step for this route is to give the shared site one consistent tag assignment and track the isolated site's contribution to the exterior signs. The independent-pair selection in §2 does not establish that extension.
