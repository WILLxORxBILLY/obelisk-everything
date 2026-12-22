# An exact escape from the commuting-history panel

[Interactive histories](index.html) · [Lean file](Probe.lean) · [Axiom reports](Probe.txt) · [Direct replay](pair.py) · [Native verification](verify.txt) · [Reproduction](replay.sh)

**Two sampled returns and two reflections suffice. Both counts are minimal for killing all commuting histories while keeping a live history in this model.** No auxiliary strands, intervening caps, selected histories, inverse, coherent bypass or external relative phase are used by the shortest witness. The all-depth commuting-panel obstruction is false over the integers and over both odd primes. An exclusive C76 click is still open.

![Commuting zero entries and the four signed terms](escape.png)

## Exact two-return circuit

Use the existing [bare instrument](../bare-returns/README.md) and the [40-cut convention](../endpoint-depth/README.md). There are eight alternating wires numbered from 0. Positions are always in the current order. Tags are 1, i, j, k, −1, −i, −j, −k with bits X,Y,Z from low to high. The starting site of leg r carrying tag a and offset e is Y(a) XOR ((r mod 2)e), and the end site differs by e. A matched pair has equal tag and offset. A planar end has 2·8⁴ equal entries, normalized by √8192. Eᵣ is the matched unnormalized cap and cup on legs r,r+1, with Eᵣ² = 8Eᵣ and Rᵣ = I − Eᵣ/4.

Cut (a,l,k) rotates a legs to the back. The first l offsets must have XOR zero and their first k must have XOR Y(g). Multiply those l tags on the left by the sampled g, move their first k positions to the end of the active interval, park the rest, and include the factor ½ times the sign (−1) raised to t X(g) Σ e X(tag), summed over the active interval before multiplication. The twist bit t is 0 or 1. Only amplitudes within a fixed history are added. Different histories contribute squares. All failures are pooled.

| Order | Operation |
|---|---|
| 1 | Prepare P₅ with pairs (0,3), (1,2), (4,5), (6,7) |
| 2 | R₅ |
| 3 | Cut (0,4,2), hidden g |
| 4 | R₁ |
| 5 | Cut (2,4,2), hidden h |
| 6 | Cap P₁₃ with pairs (0,7), (1,6), (2,5), (3,4) |

Write C = {±1}, I = C ∪ {±i}, T = {±i}, O = {±j,±k}. The four paths in (4I₈ − E₁) and (4I₈ − E₅) use the identity operator denoted here by I₈. The contractions are identical in the two worlds.

| First bend | Second bend | Row rectangle | Path count | Coefficient | Contribution |
|---|---|---|---:|---:|---:|
| straight | straight | I × I | 16 | 16 | 256 |
| straight | cap-cup | Q₈ × I | 64 | −4 | −256 |
| cap-cup | straight | I × C | 64 | −4 | −256 |
| cap-cup | cap-cup | Q₈ × C | 256 | 1 | 256 |

The sum factors as **−256 · 1_O(g) · 1_T(h)**. Its denominator is 8192·4²·2² = 524288. All 40 commuting pairs and 16 further pairs vanish. On the other eight, the integer is 4 mod 5 and 2 mod 3. For example (j,i) contributes −1/2048. Total probability is 8/2048² = 2⁻¹⁹. The direct path replay and the component calculation in [pair.py](pair.py) agree on all 128 world/pair entries. The [raw data](pair.json) use the row index 8g+h. [Probe.lean](Probe.lean#L375) proves the factorization, commutation test, counts and residues from the four rectangles.

For the earlier three-return geometry (0,4,0), (2,4,2), (6,4,2), [sweep.py](sweep.py) and [sweep.cpp](sweep.cpp) test 319,232,970 projected endpoint pairs. The 176 commuting histories give 46 distinct nonzero matrix constraints. Exactly **172,116** projected pairs kill them all mod 5, the last bin of [sweep.log](sweep.log). The printed total 2,562,641 counts the intermediate first 18 constraints only. This is consistent with the old 432-common-row test, which included noncommuting histories. The exact short circuit changes the geometry.

The [canonical lifting test](lifts.log) at nested ends, cuts (0,4,2) then (a,4,2), a = 2 or 6, found 2,968 simultaneous commuting nulls mod 15 for each a. All 5,936 canonical reflection words tested retained an integer commuting amplitude. A projective endpoint class can have many integer realizations. The exact circuit above was obtained by searching physical words directly, allowing P₅ at the input.

A [second direct lift](direct.py) retains six wires at an intermediate partial reset. With P₅ at both ends use R₅, two cuts (2,4,2), E₅/8, R₁, then (0,4,2). Its numerator is −256 on T × I × O and zero elsewhere. There are 32 live triples, zero of the 176 commuting triples and a rate 2⁻²⁵. [check.py](check.py) verifies each rectangle. The [Obelisk language file](Panel.obl) checks its 12 distinct joint records.

## Why one reflection cannot work at any depth

One draw always generates a cyclic subgroup. At any depth a single matching admits the identity history. A closed auxiliary loop supplies a power of two, a unit at 5. For one reflection consider the two smoothings. Orient the diagram using alternating parity. At the missing four-valent piece the outside arcs must pair opposite orientations. Consequently one smoothing joins two components of the other. This includes isolated loops. Call them joined and split.

For m cuts and L split components, let A and B be integer m × L matrices counting signed component visits in each active interval and its moved prefix. Choose the component orientations consistently with the alternating leg convention. A reversed crossing contributes −1. Joined variables are split variables with the two components equal. Write d for their difference. On an axis with history of powers y in (ℤ/4)ᵐ, trivial loop holonomy requires Aᵀ y = 0. The offsets e have Ae = 0 and Be = Y(history) over 𝔽₂. These equations follow by tracing tags around the loops. With the outside site fixed, Y is then fixed by the walk, leaving four tag choices per component. The mass of each allowed row is 2·4ᴸ times the size of the binary offset kernel. It is a power of two. The twist is trivial on these rows by the [commuting-axis argument](../binary-frontier/README.md). For the lower bound it already suffices to consider i and j. For j, X is zero. For i, the active products preserve Y and closure on each loop gives a multiple of four signed i visits counted with powers. Equivalently use the telescoped sign Σ yᵣ(Ae)ᵣ/2 modulo two, zero by Aᵀy = 0 mod 4.

**Area identity.** Assign integer heights x,z to split components. On the current word assign a vector (x,z) with alternating signs. Total vector is zero. Sum the determinants of ordered leg pairs in increasing order. Inserting or deleting opposite equal legs, or cyclically rotating a zero-sum word, preserves this area. A turn exchanging a prefix U with the remaining active part V changes it by 2 det(U+V,U). Both end areas are zero. Summing and cancelling 2 over the integers gives AᵀB = BᵀA. Only then reduce mod 4. [area.py](area.py) also tests 5,000 closed routings at depths 1 through 10.

**Two-axis argument.** If both smoothings cancel on every commuting row, their supports on both axes coincide since all nonzero weights are units mod 5. Set P(x,y) = ⟨Ax,y⟩ mod 4. On i the offsets may be zero. Thus if P(−,y) vanishes on ker d it vanishes everywhere. This forces an x with Ax = 0 mod 4 and d x odd. To see this, sum the real part of i to the power P(x,y)+2d x over x,y. Every column sums to zero. A constant column would give P(−,y) = −2d, contradicting the implication on ker d. If every x in ker A had d x even, every row sum would be nonnegative and the zero row strictly positive. [oddLift](lower.lean) proves this using the integer wave 1,0,−1,0.

Now take y = Bx on j. The area identity gives Aᵀ y = 0 mod 4. The offset x mod 2 works on the split side. Equality of j supports supplies a joined w with d w = 0, Aw even and Bw congruent to y mod 2. Then u = x−w solves both homogeneous offset equations and has odd difference. Translation by u exchanges the two parity halves of the split offset kernel. The split count is twice the joined count for offsets and four times for free tag choices, giving S = 8J. The two possible identity-history numerators are 4J−S = −4J and 4S−J = 31J. Neither vanishes mod 5. This contradicts simultaneous cancellation and excludes integer cancellation too. The [formal algebra](certificate.lean) uses a common mod-4 lift of the two offset sets, so each binary assignment has the same number of lifts.

The Lean proof handles arbitrary finite additive groups with the stated support and area hypotheses, the equal-halves bijection and final modular contradiction. The assignment of diagrams to those hypotheses and the contraction of raw physical words into rectangles are mathematical and executable steps outside Lean. No bound on the number of turns is used.

## From a commuting panel to an exponential lower bound

A panel here is a fixed subset of hidden histories meeting the live support of every circuit in the chosen nonzero family. It is an analyst's nonvanishing certificate. The apparatus cannot select an element of it.

![Minimum panel sizes and logarithmic cost](growth.png)

At the same cut (0,4,2), three [one-return preparations](bricks.log) force disjoint classes. P indices enumerate noncrossing pairings from zero by increasing partner of the first endpoint, then recursively inside and outside. P₀ = (01)(23)(45)(67), P₁₂ = (07)(16)(23)(45).

| Input | Reflection | Cap | Nonzero raw output |
|---|---|---|---|
| P₁₃ | none | P₁₃ | 64 on C |
| P₁₂ | R₃ | P₁₃ | 64 on T |
| P₀ | R₁ | P₅ | −4096 on O |

Serial compositions force all 3ⁿ distinct words on C,T,O. For one-return blocks the [complete endpoint sweep](atlas.py) uses the [previous reflection-to-pairing reduction](../endpoint-depth/README.md) with 105 projective ends on each side for each of 40 cuts. The nine mod-5 masks are 1,17,34,50,51,204,238,254,255 with bit zero at +1. Each includes 1, i or j. Thus {1,i,j}ⁿ attains the minimum for the independent family. This upper bound also holds for exact hits since a mod-5 survivor is nonzero over the integers.

Carrying memory through just one more cut defeats that panel. Each row below uses a single input reflection, first cut (0,4,2), no middle gate, and second cut (a,4,2). [The exact contractions](audit.log) are the same in both worlds.

| Required pair | Input | Gate | a | Cap | Raw |
|---|---|---|---:|---|---:|
| g ∈ T, h = g | P₃ | R₁ | 2 | P₁₃ | 256 |
| g ∈ T, h = −g | P₁₀ | R₃ | 2 | P₁₃ | 256 |
| g ∈ O, h = g | P₃ | R₁ | 4 | P₁₃ | −256 |
| g ∈ O, h = −g | P₂ | R₁ | 0 | P₇ | −2048 |

For this enlarged serial family, take each class word and each maximal run of length r of the same noncentral letter. Pair adjacent positions greedily from the left. Each such pair independently demands equal or opposite tags. This constructs 2^⌊r/2⌋ disjoint demands per run. Multiply across runs and sum over words. For the matching upper bound use +1 on C and the positive representatives i or j on odd positions of each run. Vary the sign independently on even positions. Each disjoint adjacent comparison uses exactly one even position, even if its placement differs from the greedy one. Every single-return mask admitting the chosen positive i or j also admits its negative. Select the coarse letters for isolated singles using the nine masks. This proves the upper bound for every concatenation of single-return blocks and the four comparison blocks, with a cap and fresh cup at block boundaries.

Let Fₙ start with no pending letter and Gₙ with a pending T or O. Reading C clears the pending state. A match gives two choices and clears it. A different noncentral letter becomes pending. Thus Fₙ₊₁ = Fₙ + 2Gₙ and Gₙ₊₁ = 3Fₙ + Gₙ. Eliminating G gives

**F₀ = 1, F₁ = 3, Fₙ₊₂ = 2Fₙ₊₁ + 5Fₙ.**

The growth base is 1 + √6. Its fixed binary index costs ⌈log₂ Fₙ⌉ bits. At n = 20, 51,677,530,049 histories require 36 bits. [Lean](growth.lean) proves the four sign masks, recurrence and cardinal lower bound given coverage of these codes. The concatenation and alternating-position construction above supply the combinatorial link. The expression is exact for this block family and a lower bound for unrestricted wiring. It concerns the size of an explicit history list. An implicit algebraic certificate may be smaller.

## Replay and scope

Use the existing local toolchains from this directory. Run `bash prove.sh` for the single-file check, `python3 -B verify.py` for receipt verification, or `bash replay.sh` for regeneration including the finite sweeps. The full replay uses the pinned workspace, Python with NumPy, C++17, Node and macOS Core Graphics. The independent word simulator uses only standard-library arithmetic plus the read-only earlier instrument. The files [INPUTS.sha256](INPUTS.sha256) and [SHA256SUMS](SHA256SUMS) identify inputs and outputs. The C++ sweep requires the printed dimensions 1785,178842,46 and 189 right coordinates. Its last bin counts all-constraint zeros.

[Probe.lean](Probe.lean) assembles the earlier bare rate proof, new arguments and generated .obl judgments. Lean 4.36.0 ran single-file with `-j1 -DwarningAsError=true`, no Lake build. The [55 axiom reports](Probe.txt) use at most propext, Classical.choice and Quot.sound. [Native core and local replies](sharp.json) check the actual finite records. [Fixtures](fixtures.log) cover earlier records and the two parallel bridges. [Queries](queries.txt) record the canon pass. Recent Codex message tails were screened among the 55 most recently modified December session files, excluding this thread, with a cap of 1.4 MB per file, and the local convergence material was checked for overlap. The common-controller requirement is enforced by using one circuit for all histories. This targeted pass covered only that sample.

## What the record forced

The universal commuting witness fails. The two-return construction is live, uses two reflections and retains every wire. The lower argument excludes fewer reflections at every depth. A fixed explicit common panel must already contend with at least Fₙ disjoint supports.

## What it did NOT force

The shortest escape gives the same complete amplitude array in both worlds. The commutation record collides between (j,i) and (j,k) if only commutation is supplied. The fixed apparatus observes only a click. Neither the panel nor the class tests are externally accessible settings. No exclusive terminal event has been demonstrated.

## Exact minimum repair

Given the commutation flag, the single additional bit h ∈ T recovers the two-return support. The [native collision](sharp.json) is at indices 17 and 19. For the three-return example the restricted menu requires two additional bits, g ∈ T and h ∈ I. At the level of exact experimental rates, follow the short filter with the [earlier rate circuit](../bare-returns/README.md) using a serial vacuum cap and fresh cup. Site independence follows from right multiplication by j on every tag, which exchanges the outside sites, preserves X and offsets and commutes with the left translations. The normalized probabilities multiply. Joint click rates become 49521/2⁴⁸ and 49265/2⁴⁸, gap 2⁻⁴⁰. [Lean](sharp.lean) composes these rates with Obelisk recovery on fibres. A single observed success remains compatible with either world.

## Next foundational reduction

For any admissible continuation U, prefix this two-return filter. Every globally commuting history now dies. Conversely the fixed prefix (j,i) contributes a nonzero factor, invertible over the rationals and modulo 3 and 5. Thus in either world every prefixed row vanishes if and only if every original row vanishes. This is [Panel.reduce](Probe.lean#L388), with the common normalization suppressed. Under serial closure, requiring a zero commuting panel changes existence of an exclusive event by exactly nothing, with overhead at most two returns and two reflections. The remaining problem is simultaneous cancellation on all histories of one world with a survivor in the other. A useful next test is a circuit-dependent invariant of the noncommuting amplitudes that survives local composition. The explicit-panel bound explains why a short fixed list cannot supply such a certificate.
