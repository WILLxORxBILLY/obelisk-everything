# Three different nine-bit prefixes are necessary at twelve calls

**Computer-assisted theorem.** In the stationary hidden-qubit model of [Correspondences 27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/Theorem.md), take any finite, uniform, exact deterministic controller preparing the four-mode cat from paired blanks in at most twelve raw contacts. This includes the Bell-input test of any unrestricted exact coherent comparator. Fix the coins, pad using isolated sharp blanks and refine spectator flags by sharp pair reads as in [sparse-deletion](../sparse-deletion/README.md). Use any complete output stabilizer basis containing the corrected target.

Call a refined record **exceptional** if some forbidden scalar coordinate cannot be expressed as a linear combination of formal identities on at most eight fine occupation histories apiece, each with affine support, Gaussian-unit coefficients after normalization and Walsh transform vanishing on every dead phase of that record. A dead phase has zero entire visible ket. The coefficients in the combination can be arbitrary complex scalars. By the [history theorem](../sparse-deletion/README.md#4-an-intrinsic-consequence-for-the-visible-states), each exceptional record has a forbidden identity on at least sixteen histories and at least eight histories giving parallel visible outputs.

* At least **three distinct prefixes of the first nine raw XOR reports** carry exceptional records. Even after identifying each prefix with its bitwise complement at least two classes are necessary.
* In the paired phase simulation the first open raw contact occurs by slot seven. Below **each** such first opening, the bound is four prefixes if it is at slot one or at slots five through seven. Otherwise it is at least three.
* Even granting arbitrarily large identities throughout reports **1948–1951** and their sector exchanges, at least two further distinct nine-bit prefixes outside those reports' nine-bit classes must carry exceptional records. The conclusion counts prefixes before sector identification.
* Outside **any two** chosen nine-bit prefixes the fully dephased forbidden weight on exceptional coordinates is at least $2^{-25}$. A [quantitative inequality](MASS.md) also applies with error.

These are results on the refined formal tree. The dephased experiment can reach records impossible on every physical device. No sign contract, block grammar, space limit or named recovery state is required. The unrestricted physical interval remains [12](../phase-lift/README.md)–[34](../causal-reuse/README.md). Multiple exceptional prefixes are still possible under these tests.

![Single-prefix tests for the two cut lengths](prefixes.png)

[Replay](replay.txt) · [Lean components](Diversity.lean) · [Native checks](check.py) · [Handoff](HANDOFF.md) · [Ledger](LEDGER.md)

## 1. The two polynomial tests

A raw contact preserves the occupations $h_j,h_j\oplus r_j$, reports their XOR and applies the unknown fixed qubit matrix $M_{r_j,h_j}$ on the same hidden qubit. For any fixed refined record, every forbidden output bra has to give a formal identity
$$\sum_h b_h M_{r_{12},h_{12}}\cdots M_{r_1,h_1}=0.$$
Exactness forces this separately on every record by positivity and polynomial continuation from unitary matrices. For paired preparations, signed exchanges, even endpoint products, pair measurements, discards and feedback, coherent recording on a fixed branch gives a stabilizer vector. Thus b is zero or normalizes to Gaussian units on an affine binary set. See the [derivation](../phase-deadline/README.md#1-interface-and-exactness).

The simulation projects on the report, omits memory and inserts the Pauli sign $(-1)^{t_j h_j}$. The resulting scalar is $L_t(b)=\sum_h(-1)^{t\cdot h}b_h$. At a forced raw report use phase zero. At an open report append a uniform fresh bit. The uniform posterior A on sampled phases stays affine. Each measurement on the common unsigned tableau is pointwise fair or affine deterministic. In the latter case it is constant or splits A exactly in half. The splitting equation holds on the entire live domain of the transcript. Both outcomes of a split use the same linear part. A raw split occurs before the new phase is appended.

The mixture stays paired since averaging a fresh bit dephases the occupation, giving just the two fine sharp-read branches with that XOR. Forced projections are certain. Free operations preserve paired mixtures. The cat probability is at most half on any paired mixture, by the sharp edge incident on a cat endpoint sending the target subspace to an orthogonal one. This bound holds after all free suffix processing, averaging its outcomes. Hence the set of sampled phases on which forbidden output is possible must cover at least half of A.

**Sparse test.** On a subtree with no exceptional records use the full [sparse graph](../sparse-deletion/README.md#3-causality-with-all-earlier-splits-retained). Its 127,381 candidate report and Walsh-support pairs cover every allowed summand. A support must imply all earlier split equations since it vanishes on dead phases. The graph tests half coverage by the projected union and tests the continuation recursively with shared equations and sampled mask. It can accept spurious possibilities. Its rejection excludes the whole subtree.

**Unrestricted test.** Substitute independent matrices $M_{r,h}=X_{r,0}+(-1)^h X_{r,1}$. The new coefficients are exactly $L_t(b)$. For fixed r the multidegree of a word is determined by the two weights $|t|,|t\mathbin{\&}r|$ and different pairs cannot cancel. Thus we can test just the groups of weight at most three and allow all higher weights without restriction.

[low.cpp](low.cpp) forms a necessary linear system for each such group. Relabel sectors if desired, specialize $X_{0,0}$ to a diagonal matrix, take the first row sum of the product and equate monomial coefficients. Expand from the last contact to the first, branching over the intermediate row indices. Each of the sixteen exponents fits in four bits. A singleton group has a nonzero monomial by the constant-index path. Sparse column elimination modulo 65521 carries along the combinations of original columns. Each dependent column yields one kernel vector with a new last coordinate, so these vectors span. Mark every coordinate appearing anywhere in this basis. Each real and imaginary part of the normalized Walsh coefficient is an integer of magnitude at most 4096. Both must vanish over the integers if the coordinate was unmarked. The elimination products including one addition fit in unsigned 32 bits.

Across 2,048 reports with the first bit normalized to zero, 72,581 low-weight coordinates remain marked. None has weight below two. This test applies to every formal identity of the controller regardless of history count.

## 2. Granting one whole family arbitrary identities

[The search](prefix.cpp) uses chronological high bits first. At depth n let m be the mask of sampled positions and A the posterior padded with future zeros. The remaining recursion allows every move below.

1. Force either report, keeping m and A.
2. Open pointwise fairly. Require both reports, each adding the current position to m and adjoining both values of its phase to A.
3. Take any nonconstant affine split of A. Require both halves for a free split. For a raw split assign them to opposite reports in either order and adjoin both phase values on each.

Free operations without a split preserve the obligation on each positive child. Induction on the actual finite tree justifies omitting them. In the search a free split reduces the size of A and a raw step decreases the remaining depth. All parities on submasks of m suffice since A is supported there.

The unrestricted recursion `tail` tests only half coverage by the unrestricted mask at depth twelve. The cache uses the report with a leading sentinel and A. Any larger past mask containing the support of A gives exactly the same affine cuts. Starting at A equal to the singleton zero after seven forced reports, **all 64** normalized prefixes fail this recursion. After six forced reports one of 32 survives. Thus the first opening must occur by slot seven, with no claim that seven is attained.

Before that opening, A stays the singleton zero and no sampled split occurs. At the first opening j the report is pointwise fair, so each of the two children has $A=\{0,e_j\}$ and $m=e_j$. For each j and each normalized j-bit report the sparse graph starting here with empty equations fails. This checks 4,095 states for j from one to twelve, treating a missing graph node as rejection. Each arm therefore requires an exceptional record.

Now choose a cut length d of nine or ten. Grant arbitrary identities on one d-bit prefix p consistent with the given arm. Use the unrestricted test after reaching p. As long as reports agree with p, `play` permits all moves above and forgets the earlier equations except for their effect on A. If the next bit leaves p, the entire departing subtree has to pass the sparse test. In particular a forced outcome can leave p.

Here is the precise interface to that test. Put $t=2^{11-n}$ for the next bit mask. For the departing child enumerate every graph equation system E at that report which omits t. Intersect its equations with the submasks of m to get B. Require $|B|=2^{|m|-\operatorname{rank}E}$, using popcount for $|m|$. Record B in the forced table if the graph passes at m, and in the open table if it passes at $m+t$. For a forced or pointwise fair departure require B equal to A. For a raw split require B equal to the departing half, prior to adjoining the fresh bit. A free split recurses on both halves at the current depth.

The actual independent split equations up to departure, including a current raw split, would be one of these systems whenever the departing subtree can work. Every permitted terminal summand there implies them. If no such summand is possible the sparse density test already fails. The enumeration even allows the departing child to choose its equations independently of the continuing child. This enlarges the possible controllers. The memo index $m+t$ determines t by its least set bit, and the fixed p determines the report. A is the remaining key.

## 3. The two outcomes cannot both use a single prefix

Normalize by exchanging sectors globally within each individual test so its first report is zero. Here are **all** prefixes surviving the one-family test on one arm, in decimal with leading zeros understood.

| First opening j | Nine bits | Ten bits |
|---|---|---|
| 1 | none | none |
| 2 | 12, 15, 24, 25, 28, 31 | 31, 48, 63 |
| 3 | 12, 15, 24, 25, 28, 31, 240, 243 | 31, 48, 63, 480 |
| 4 | 12, 15, 146, 240, 243 | 31, 292, 480 |
| 5 through d | none | none |

Each arm needs at least one prefix. In an empty row it needs at least two. The two sets of actual prefixes are disjoint because their jth bits differ. When j exceeds one the normalizations of the arms agree since the first bit is shared. In every nonempty row, any two listed prefixes agreeing through bit j minus one agree through bit j. Thus both arms cannot use just one each. This proves the three-prefix bound. For j equal to one each arm separately retains at least two distinct normalized prefixes. For later j normalization is injective on the entire fork.

For 1948 through 1951 the ten-bit prefix is 487. It is absent from every ten-bit row. In the nine-bit column the corresponding prefix 243 is present, but a common first bit implies at most one of 243 and its complement can occur across that fork. For j equal to one, each arm can use at most one of these two and needs at least two prefixes. In either case at least two actual nine-bit prefixes outside the pair are necessary. The proof does not require that 1948 occur.

[Lean](Diversity.lean) checks the sibling implication and cardinality deduction given the table. [E](E.obl) and [U](U.obl) evaluate all 159 ordered pairs in the nonempty rows by native parity, conjunction and force. The two mutations negate the current bit or erase earlier differences. Each is rejected. These checks cover the final combinatorial deduction. The graph and modular searches are separate executable evidence.
