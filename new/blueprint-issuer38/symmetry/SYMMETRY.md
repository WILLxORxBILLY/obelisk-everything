# Is station 1 geometrically distinguished?

**It depends on what is still wired.** On the hot ring alone there is no invariant first station. On the actual Blueprint 37 deployments, adding read access to the eight original roots distinguishes station 1 by a common rule, even if the root ordering and the bank name are hidden. This makes a constant station-1 signal definable with zero mutable selector bits. The signal neither requests service nor feeds an answer back into the next request.

## What symmetry erases

Let $X$ be the common launch grade and $D_i$ the held head of station $i$. These eight grades are jointly hot. Their Gram matrix $I+J$ is nonsingular over the binary field. They form a basis in which every permutation of the heads fixing $X$ preserves the pairing and the quadratic charge. The additional directed ring preserves the seven rotations. Hence a deterministic rule on these data that respects renaming cannot select a unique head. The whole orbit of any proposed head is also possible. A local comparison rule on the current head, preceding head and launch sees just three mutual hits at every position. Even arbitrary combinations of profile terms built from these arguments and further comparisons give the same answer by equivariance.

Signs need an explicit convention. With the signed lifts squaring to minus one and anticommuting on different basis members, a word of zero grade uses every basis element evenly. Its sign follows entirely from the pattern of swaps and repeated letters. Uniform renaming preserves that pattern. The same argument applies to relative signs between words of equal grade, by multiplying by the inverse. A product of all seven heads taken around the ring is also independent of starting point because each cyclic shift crosses six others. The native cyclic products give seven ones on E and seven zeros on U. By contrast, a sign of a noncentral product reported relative to a fixed coordinate convention can vary. The profiles alone have no preferred signed section. Negating one input reverses the sign of its product with the launch while leaving all grade comparisons unchanged. [Native E](native/RootsE.obl) and [native U](native/RootsU.obl) explicitly install the word masks and check both orientations. No translation from a profile to a signed physical operand is inferred.

## The installed roots break the symmetry

Suppose the original eight root operands $P$ are held for comparison and each station can address the same set. The columns may be permuted, but comparisons on a single root must be paired. For the actual stationary head and preceding head write $d=D_i$, $v=D_{i-1}$. At launch consider the prospective tags $X+d$ and $X+v$. Write $S_i$ for the subset of $P$ hot to $X+D_i$. Then on each commissioned ring

$$S_{i-1}\subseteq S_i\quad\Longleftrightarrow\quad i=1.$$

Both inclusions are proper at the marked position. The witness sets there in the published indexing are $\{0,2\}\subset\{0,1,2,3,4,5\}$ for E and $\{0\}\subset\{0,1,2,3,4,6\}$ for U. The labels only document the inputs.

This test was recovered from a declared target, the station used by the repeated-request example. For each root use its three pair bits against $d,v,X$, in that low-to-high order. Run every Boolean mask on these three bits and ask whether any root matches. Across the 14 measured station cases exactly one such column determines the requested flag, with complemented output. Its mask is 36, accepting codes 2 and 5. These are exactly a hit on $X+v$ and silence on $X+d$. [Core](evidence/core.json) runs protection in 22 batches of at most 12 probes and executes the recovered decoder. Uniqueness here is in this tiny hypothesis class. Root order does not matter. Installation order does. Of the 720 cyclic placements per bank, only 160 on E and 72 on U give exactly one inclusion. The [log](check.log) includes all multiplicities.

## A persistent address signal without the launch

The current grade can change and the launch need not survive. The following independent test uses only the two fixed heads and the eight roots. Let $n$ count the roots hot to $v$ and $t$ count those hot to both heads. The low two bits of these counts suffice. Modulo two the mark is

$$M=\binom t2(1+n)+t\left(\binom n2+n+1\right).$$

For stations 1 through 7 the measured $(n,t)$ are

| Bank | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|
| E | 3,1 | 3,2 | 6,4 | 6,4 | 5,4 | 5,4 | 4,3 |
| U | 6,3 | 5,4 | 5,2 | 5,4 | 6,5 | 6,5 | 5,5 |

Both rows give $1000000$. The expression is a fixture decoder, with its target and logic supplied by the compiler. It is invariant under permutations of the root columns. It need not transport across a different commissioning.

For the native calculation form the eight common-hit bits by `change`. A bit list $u$ has second count bit $\sum_{j=2}^{8}u_j(\sum_{k<j}u_k)$ by counting pairs. The two such sums take seven products each. With two final products this totals **24 Boolean products** per candidate. XORs are free under the algorithmic convention only. Shared prefixes can be reused. Two vector comparison panels per root give 16 raw bits per candidate. Testing every station independently uses 112 scalar returns. Sharing each head's full eight-bit column between adjacent stations lowers that requirement to 56 returns plus wiring. A deployment that retains the chosen one-hot mark pays for commissioning and custody of that mark instead. The native files also run the separate launch and signed controls, and their retained head preparations cost 12 and 11 positive products respectively.

### Three sharp costs on the fixed raw menu

The local menu here is the 16 bits of $B(p,d),B(p,v)$ for eight root positions. It excludes other probes, program-dependent identifiers and all cross-station information. The same decoder must handle both banks and every permutation of the eight positions. An unlabelled decoder exists exactly when the two verdicts never share a four-bin histogram of joint bits. Equal histograms are related by a position permutation, and a histogram table suffices for the converse. The [measured histogram bank](evidence/rows.json) gives 7,812 distinct labelled bit strings after expanding the permitted permutations.

* **Degree five, multiplicative depth three.** The displayed formula gives degree at most five and depth three with binary products and arbitrary XOR. On these 7,812 strings the 2,517 square-free monomials of degrees zero through four have binary rank 2,479. The [172-row witness](evidence/odd.json) is a direct obstruction. Each such monomial has even sum there while the required mark has odd sum. Bits $2j,2j+1$ of a row index mean the current-head and preceding-head comparisons at position $j$, starting at zero. Even non-symmetric degree-four polynomials fail on the promised domain. Depth two can reach degree at most four by induction on the circuit.
* **Sixteen fixed reads.** For each coordinate there are legal opposite-verdict rows differing only there. Any fixed subpanel dropping that coordinate fails. This is checked on all 16 coordinates.
* **Thirteen adaptive reads in the worst case.** A state is a multiset of eight partially known pairs in $\{0,1,?\}^2$. Stop when the surviving rows have only one verdict. Otherwise minimize, over unread positions, one plus the maximum child cost for the two possible readings. Empty branches can be assigned zero cost. This recurrence is exact by conditioning on the first question. Sorting after each update preserves costs because the original support is permutation invariant and all positions of a given partial type are exchangeable. The implementation considers 8,329 states including empty and terminal ones. For $n$ positions there are at most $\binom{n+8}8$ partial histograms. The script uses explicit bit sets over the expanded finite panel. That expansion may be exponential in $n$. For a given list of complete histograms one can instead test consistency by integer transportation with nine supply and four demand types and edges for compatible completions. This avoids the expansion and gives polynomial decision-tree optimization for this fixed two-bit-per-position menu. The adaptive result prices reads only. Issuing adaptive probes and storing their outcomes need control.

## What this says about repetition

The persistent mark shows that the extra **choice information** of a distinguished root can be embodied by actual access to a richer installation. This does not show that the station-only counterexample has such access, that the comparison law selects this particular decoder, that a one-hot bit is a named Port or that a high level generates any pulses. A rule continuously issuing the marked station would still supply an occurrence mechanism. A held signal and a repeated event are different contracts.

From the enclosing study run the following with the pinned OBL and FINITE executables.

~~~sh
python3 -B symmetry/check.py | diff - symmetry/check.log
~~~

The runner requires the original Blueprint 37 installation data and its Station files in their existing repository paths. It recreates and checks both native programs, all 16 inverted judgments and all emitted evidence.
