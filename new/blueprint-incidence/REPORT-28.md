# 28 · When can the admitted signs form a graph?

[Observation explorer](visual/index.html) · [Switch lab](visual/switch.html) · [Replay](REPLAY.md) · [Kernel receipts](lean/receipts.log) · [Historical imports](archive/README.md)

**A single carried sign forces an easy family. Reusing each recovered sign twice in a declared XOR output program suffices for the graphic counting obstruction.** These are different questions about the same 44 histories. The obstruction concerns exact semantic row count. It leaves the optimum historical alphabet polynomially computable and says nothing about the hardness of counting the original words.

| What the request exposes | Incidence derived from execution | Exact semantic count $N$ | Worst history supplement $C$ |
|---|---|---|---|
| Completed words, only the final sign retained | One parallel class for nonempty input | $2\cdot3^m-2^m$ | $\max(6^m,8^m/2)$ |
| All recoverable linear signs of passive local records with one sign passing between gates | Disjoint groups with an order restriction | Product over groups, FP | Product over groups, FP |
| Declared disjoint output folds, each sign routed at most once in addition to the terminal | Arbitrarily ordered disjoint groups | Same FP algorithm | Same FP algorithm |
| Two routed occurrences of each sign, all folds and the terminal | Graph boundary plus a terminal row | #P-complete under polynomial-time Turing reductions | FP by the pinned rank optimization theorem |

The last row is a uniform family of programs expressible in the unchanged language. Its wiring costs input bits, acquisition and gates. **Admission alone specifies no arbitrary inter-gate outputs.** An installed program that happens to have computed all local signs can also answer the individual queries. Demanding those outputs gives $4^m$ rows and destroys the hardness construction. The interface must say which answers survive.

## 1 · Recover the source before counting anything

I used [the historical algorithm](../blueprint-derive/pins/ALGORITHM.md) §§2.2–2.4 and 4.1. Name the cases, find the first lost distinction, test repairs, close under legal substitutions, and charge what must be retained. [Discovery](compiler/discover.py) calls the actual pinned interpreter and Swift Core. No completed word list, sign answers, response table, incidence matrix or precomputed repair enters discovery. [Evidence from the other study](pins/derived.json) is compared **after** generation.

* Start from [E](../blueprint-symbolic/guard/run/CommissionE.obl) or [U](../blueprint-symbolic/guard/run/CommissionU.obl), eight installed roles and the supplied commissioning instructions. The native tests establish the complete off-diagonal hit form on A through E, initial target comparisons 10100, the positive opening, stationary pair and five positive installation comparisons. The silent sum is a profile expression here. No profile is cast to an installed port.
* A through D each pay twice. At call five the request E must compare zero and contributes no paid letter. At every depth a fresh program computes the actual current target via `turn` and obtains each available `compare`. The host expands the next level only from returned answers and the declared quota and cut. The widths are 1, 2, 6, 10, 26, 26, 32, 60, 44, 44. Both banks yield 251 prefixes including dead ones, and 44 completed spellings. Completed grades return because every paid actor occurs twice. This is a logical replay of the requested stationary comparison. A stationary terminal state cannot authenticate an attempt.
* Let $q$ be chronological inversion parity in ABCD order, measured relative to the fixed grouped product. At each paid call XOR the earlier parities of strictly larger letters. The [E trace](native/ETrace.obl) and [U trace](native/UTrace.obl) use `change` and `other` on the attained spelling indicators. There are 28 even and 16 odd. Products of complete gates add $q$ by XOR because all cross counts are even. Interior inversion readings below use that explicit convention. A physical prefix sign could require an additional reference and correction.
* The **supplied** seven candidate readings are comparisons after calls $(1,A),(2,A+B),(2,A+C),(3,A+C),(6,A+B),(6,A+C),(7,A+B)$. Core `finite` finds the collision at zero-based cases 0 and 3, uniquely repairs with columns 1,3,5,6, and `applyDecision` executes its decoder. [Native derivation](native/Projection.obl) synthesizes the four-input Boolean sign expression and refutes each one-column deletion. The first two repaired bits form $x$, the other two $y$, most significant first. Here is the complete acquired table. Each entry is sign bit / number of spellings.

| $x$ versus $y$ | 00 | 01 | 10 | 11 |
|---|---:|---:|---:|---:|
| 00 | 0 / 4 | 1 / 4 | 1 / 2 | 0 / 2 |
| 01 | 1 / 2 | 0 / 2 | 0 / 2 | 0 / 2 |
| 10 | 1 / 4 | 0 / 4 | 0 / 2 | 1 / 2 |
| 11 | 0 / 2 | 1 / 2 | 0 / 2 | 0 / 6 |

Core closes sign under every late overwrite. It finds 8 and 28 classes on the whole one- and two-site cell domains, **4 and 14** on their common zero suffix. This tests a declared semantic substitution, with full Cartesian support. It grants no counterfactual physical operation. Removing each row's first bit by XOR yields types 0,1,0,2, with a second Core repair at suffix indices 2,3. Exactly rows 00 and 10 are complements, with equal multiplicities at every late letter. [Core requests and results](evidence/discovery.json) and [the generated table](evidence/local.json) preserve the data.

## 2 · Which parities survive passive acquisition?

Take $m$ independently admitted complete gates in order. This Cartesian domain comes from the [joint specification](pins/THEOREM.md), beyond the single original gate. There is no random sampling. Write $s_0=0$ and $s_i=s_{i-1}\oplus q(w_i)$. The final $s_m$ is observed. Each site may reveal local data $R_i(w_i)$ and signed readings $s_{i-1}\oplus p_{it}(w_i)$. The implementation uses any subset of seven taps and ten prefix phases at events 0 through 9. These are optional declared observations. Empty masks leave just the original terminal sign. The proof needs only invariance of equality under a common incoming sign flip and independent site legality. It covers arbitrary local deterministic tests satisfying that invariance.

**Discovery question.** Find every $h$ for which $h\cdot q$ is constant on every fibre of the observation. **Pricing question.** At the original four-tap early/late split, how many early symbols are needed to answer that recovered menu for every late vector, and how many additional symbols suffice to reconstruct the spelling once the row and late vector are known? The discovery record specifies the menu. It is not extra side information for pricing. Supplying the full discovery record to the receiver could already answer the menu.

![A six-gate request fails at two equal readings](visual/incidence.svg)

### The path theorem

For each gate construct a two-by-two relation $D_i$ directly from pairs of legal words $u,v$. An edge $d\to e$ exists precisely when

$$
 R_i(u)=R_i(v),\qquad
 p_{it}(u)\oplus p_{it}(v)=d\ \text{ for every retained }t,\qquad
 e=d\oplus q(u)\oplus q(v).
$$

The all-zero edge always exists. Equal global records give a path of running differences from zero to zero. Conversely choose a stored local pair for each edge of any such path. The matched-prefix identity gives equal observations by induction, and the two terminal signs agree. This is where independent admissibility matters. The differences of local answers are $z_i=d_{i-1}\oplus d_i$.

Trim to edges on complete paths by reachability from zero and co-reachability to zero. Call a vertex pinned if only zero survives. Make each edge position with no live switch a singleton. Between consecutive pins put **all remaining positions in one group**, skipping those singletons. Omit empty groups.

**Theorem.** The recoverable requests are exactly the vectors constant on each group. Thus the indicator vectors of the groups are a basis. No linearity of the collision sets is assumed.

*Proof.* For a recoverable request every complete path has total binary cost zero for edge weights $h_i(d\oplus e)$. Any two prefixes at the same live vertex have equal cost by appending the same suffix. The all-zero path gives prefix value zero at state zero. Hence at every free boundary the prefix value is $\alpha_i d_i$ for a bit $\alpha_i$. Conversely such prefix potentials telescope. On each live edge the local condition is

$$
 h_i(d\oplus e)=\alpha_{i-1}d\oplus\alpha_i e .
$$

A surviving 11 equates the two coefficients. A 01 or 10 sets its nonzero endpoint coefficient to $h_i$. If both boundaries are free but 11 is missing, trim forces **both** 01 and 10. So the same coefficient travels across the free interval. A switch pins it to the requested bit. An edge with no switch imposes no condition on its own bit. This proves necessity. Conversely every interval has zero total difference by telescoping, and nonswitch positions have zero individual difference. Every union of groups is recoverable. The criterion covers the empty chain. QED.

[Lean lifting](lean/Realize.lean) proves both directions from legal local observations. [Path.lean](lean/Path.lean) eliminates the potentials and [Trim.lean](lean/Trim.lean) proves the live-edge sweep. [The compiler](compiler/path.py) returns an actual pair of histories for a failed request via a predecessor sweep on difference and accumulated answer. For a positive request it can decode an observed transcript by tracking possible incoming sign and accumulated parity. No output means the transcript is impossible, two means ambiguity, one means a forced answer for that transcript. Universal recovery requires agreement across **all** fibres.

**Exact image.** Delete singleton holes. The other groups form successive intervals. Conversely use the repaired four taps at every desired singleton, no local tap elsewhere, and read a boundary sign between successive nonsingleton groups. A repaired site enforces equality of incoming and outgoing differences. An unobserved site admits every difference pair because both signs occur. The construction realizes exactly the requested partition. With grade taps only and no signed interior readings, there can be at most one nonsingleton group. With no taps the sole nonempty group is the entire chain.

Consequently, after choosing a row basis, every column is a unit vector. Up to reordering, the graphic images are forests with parallel copies. Three distinct nonzero columns with sum zero form the smallest forbidden simple dependency in the abstract group family. With the terminal present an odd circuit is already excluded by the all-ones row. A **square** is the smallest extra obstruction that survives that check. These are obstructions to representation, distinct from a separation of complexity classes.

### Native execution of the compiler

For each of $44^2$ ordered pairs and two incoming differences, form the set of the 17 observations on which equality holds. An edge exists exactly if the chosen mask is contained in one such set. For 01, 10, 11 the numbers of inclusion-maximal sets are 9, 9, 38. The resulting Boolean circuits have dynamic mask wires. No relation or matrix is an input. The eight relations including 00 all occur. For example mask 1128 admits 00,01,10 and excludes 11. The grade-only masks give 120 full relations and eight diagonal ones. [All totals](evidence/acquire.log).

[emit.py](compiler/emit.py) lowers containment, union, trimming, pairwise group equality and the two exact prices into `other` and `change`. For positions $i<j$ group equality requires two live switches and no intervening pin. Starting at a pin with prices $n,c$, keep
$$
 X=n\,4^a2^k,\quad Y=n\,4^a3^k,\quad
 R=c\,6^{a+k},\quad F=c\,6^a8^k,
$$
where $a$ counts nonswitch sites and $k$ switches since that pin. At the next pin reset both first registers to $2Y-X$, and both others to $\max(R,\lfloor F/2\rfloor)$. Section 3 proves these prices. At $k=0$ the formulas still hold. Widths $2m+1,3m+1$ suffice since the products never exceed $4^m,8^m$ respectively. The temporary $2Y$ may wrap modulo the first width, and the final difference is exact in that width. Binary addition uses the XOR of disjoint carry terms. Borrow is tested by the final carry of complemented addition.

The [raw four-site program](native/Path4Raw.obl) computes 49 output bits per lane using 1,844 `change` and 1,421 `other` gates after the fixed commissioning header. The [instrumented version](native/Path4Test.obl) adds 48 and 191 for a final discrepancy alarm. All 64 pairs of local relation types were also executed. Raw programs receive no expected outputs. One vector instruction has a bit cost per lane. The file and its source bindings are not a reversible physical device.

## 3 · Two prices for a discovered family

Let $H$ be **derived** output columns, with at least one nonzero coordinate at each site. This holds automatically with the terminal. Let $r(S)$ be the binary rank on columns $S$. The future outputs are $Hq(x,y)$, or equivalently a basis of their linear span. Two early vectors can share a symbol exactly if the outputs agree for every permitted late vector. A distinguishing suffix forbids sharing, while a row number suffices. This is the [same-case operational quotient](pins/THEOREM.md) with full support.

Take the difference from the all-zero suffix, varying only one suffix letter at a time. Because its column is nonzero this recovers that site's normalized row shape. Once all shapes are given, only the baseline syndrome remains. For the set $S$ of flexible sites it has $2^{r(S)}$ possible values. Outside $S$ there are two rigid choices. For any fixed row and actual suffix the $2^{|S|-r(S)}$ possible orientations in the fibre each have at most $4^{|S|}6^{m-|S|}$ spellings. Equality holds for each $S$ by choosing rigid row 11 and late 11 off $S$, and late 00 on it. Both flexible rows attain four there. Thus

$$
 N(H)=\sum_{S\subseteq[m]}2^{m-|S|+r(S)},\qquad
 C(H)=\max_{S\subseteq[m]}6^{m-|S|}8^{|S|}2^{-r(S)}.
$$

A worst-fibre index is necessary by injectivity and suffices by indexing the actual spelling inside its row and suffix. This is a later encoder with access to that spelling. No identity for an unobserved history is supplied. These are exact **alphabet** prices. Fixed bits cost $\lceil\log_2 K\rceil$ for each interface. Adding two separately rounded prices need not be a joint optimum.

For one group of $k\ge1$ sites the rank is one on every nonempty subset. A shape with no flexibility contributes one response, any other shape contributes two. For $f>0$ flexible positions the maximal fibre is $6^{k-f}8^f/2$, increasing with $f$. Hence
$$
 N_k=2\cdot 3^k-2^k,\qquad C_k=\max(6^k,8^k/2).
$$
Distinct groups act independently and both prices multiply. The empty product gives one each. Group labels and the count can be produced without enumerating any of the $4^m$ early rows. A concrete code orders the three shapes at each position and adds one orientation parity per group containing a flexible shape. Rank the resulting variable sets of choices in lexical order by counting remaining rigid-only and flexible completions with the same formula. Decoder and inverse ranking take polynomial bit time. For history, the unreported flexible orientations can be listed in order with one parity bit determined in each affected group. Their spelling multiplicities for the given suffix do not depend on those orientations, so a mixed-radix index within that actual fibre suffices.

![Bits for repeated independent panels](visual/scaling.svg)

## 4 · When output wiring changes the answer

A panel retaining only designated parities has a different observation map from a panel retaining each local sign. We can characterize the change with an explicit output program. The extra assumption is the **declared use** of jointly available repaired signs and an output boundary, never a new language word. Registers used to compute a requested answer are not automatically public answers. In particular an interpreter dump of all bindings is a richer output interface.

### One routed use

Take a list of signs, allow arbitrary permutations and cuts, XOR each nonempty run, retain all run answers and the terminal. Each local sign participates in at most one run. XORing the terminal with all run answers recovers the XOR of any unused positions. There is precisely one group per nonempty run and possibly that remainder. Conversely concatenate desired groups to realize any partition. Even unlimited adjacent permutation cannot yield the four-element simple circuit of a square. **This statement concerns occurrences in the exposed folds.** A circuit using common subexpressions is charged by its actual operations separately.

### Two routed uses

[The compiler](compiler/route.py) starts with two read references to each repaired sign in order. Adjacent exchange is implemented by $p=x\oplus y$, $r=y\oplus p$, $\ell=p\oplus r$. The new order is $\ell,r=y,x$. Cut the resulting list into nonempty runs. Each run exposes the XOR of its entries. Keep the terminal XOR over the original sites as well. Every step uses existing `other` on ordinary readings. Each sign's two occurrences land in two runs or cancel in one. Thus **before the terminal**, its column is exactly the binary boundary of an edge between those runs, allowing a zero column when both uses land in the same run. After the terminal every column has a final 1. This is the entire image, apart from unused rows and row permutations.

For the converse supply a finite loopless graph to an ordinary uniform compiler. Label its edges by input order. Assign each of the two tokens of an edge the corresponding endpoint key. Stable insertion sort records only adjacent exchanges. Cut at changes of key. Drop the keys and issue just that program. No vertex names, incidence, output weights or target signs are provided to the receiving compiler. The sort and cut program **does encode graph structure**, just as changing the legal output obligation must. It is charged explicitly. No comparable routing follows from the bare quota.

**Independent discovery.** Take the first admitted case on each sign channel returned by the local algorithm, here AACBEBDDC and ABBDECADC. For each site use real `turn` expressions and the repaired four grade comparisons. Substitute these readings into the literal expression returned by native `derive`. Execute the emitted wiring on the zero choice and each one-site change. Subtract the zero answer from each observed reply. The result is the corresponding column, since exchange and the final folds are linear on the recovered signs. The basis cases exist by the Cartesian hypothesis. All $m+1$ lanes can be batched. This is synthetic calibration of a specified program on attained cases, with no right to alter a live unknown occurrence. Exhausting all $2^m$ choices is used only as a small control.

![One admitted padding site supplies the fourth sign](visual/switch.svg)

### Turing reduction with the terminal always present

Let $B$ be the graph boundary for $m$ ordinary edges. Use $J=N(B)$ and let $L$ be the count with the all-ones terminal row adjoined. A triangle shows why simply identifying these quantities is wrong. The three folds alone cannot distinguish 000 and 111. The terminal can. On a square the corresponding global flip still collides. A bipartite graph already has the terminal in the span by summing one side. Conversely membership of the terminal row gives a two-coloring on the non-loop edges.

Append $j$ additional **independent admitted gates**. Put their two occurrences together in a single extra run so its fold is zero. They still affect the mandatory terminal. They are real active columns with their own early/late and spelling choices. Let $A_j$ count the resulting semantic rows. If all extra positions are rigid, there are $2^j$ choices of their shapes, with a known terminal offset on each. All other $3^j-2^j$ shape tuples contain a flexible position and can flip the terminal without changing any graph output. Every original graph baseline then has exactly two terminal values. The preceding shape argument gives

$$
 A_j=2^j L+2(3^j-2^j)J,\qquad
 A_1=2L+2J,\qquad A_2=4L+10J.
$$

Consequently **two nonadaptive calls** to the routed semantic count with its terminal intact give
$$
 6J=A_2-2A_1,\qquad
 T_G(2,3/2)=\frac{A_2-2A_1}{6\cdot 2^m}.
$$
The second equality follows directly from the Tutte subset expansion $(2-1)^{r(E)-r(S)}(3/2-1)^{|S|-r(S)}$. For $\ell$ original graph loops delete them and multiply the rational output by $3^\ell/2^\ell$. Isolated vertices have no effect. For zero non-loop edges use the empty product. The extra run can instead be folded into any existing run without changing its value. It cannot erase these sites from the terminal obligation.

This proves the requested uniform reduction for **routed output programs**. It uses no general-purpose solver for Tutte. The [pinned bridge](pins/STANDARD-COMPLEXITY-RESTORATION-20270101.md) applies the [Jaeger–Vertigan–Welsh classification](https://doi.org/10.1017/S0305004100068936) at this point. With the explicit verifier below this gives #P-completeness for the routed $N$ under polynomial-time Turing reductions. For the passive class a reduction of the same kind would put this graphic evaluation in FP, since each count call already has an FP transducer. Thus an unconditional claim that no such Turing reduction exists would require more than the structural nonrepresentation proof. The one-use versus two-use threshold is for this particular routing contract, with the terminal counted separately.

The bridge gives FP for routed $C$ after discovery. For clarity, maximize $|S|\log_2(4/3)-r(S)$. Compare the slope to every fraction $p/q$ with $0\le p\le q\le m$, $q>0$, by comparing $2^p3^q$ and $4^q$. Equality is impossible. A midpoint $a/b$ of the nearest bounding fractions has $O(\log(m+2))$ bits and preserves every comparison of scores. Apply polynomial-time [integer submodular minimization](https://arxiv.org/abs/math/0004089) to $b r(S)-a|S|$, using binary elimination per rank evaluation. Then evaluate the exact integer term of the winning set. This is a theorem using the cited algorithm. The executable here computes both prices on the passive family and checks routed prices by literal small rows. It does not implement a general submodular optimizer.

### Direct controls

| Program | Returned columns including terminal, low bit first in the integer | Direct $N$ | Direct $C$ |
|---|---|---:|---:|
| [Triangle](native/Triangle0E.obl) | 11, 14, 13 | 64 | 216 |
| [One additional gate](native/Triangle1E.obl) | 19, 22, 21, 16 | 248 | 1,296 |
| [Two additional gates](native/Triangle2U.obl) | 19, 22, 21, 16, 16 | 856 | 7,776 |
| [Square](native/Square0E.obl) | 19, 22, 28, 25 | 248 | 1,296 |
| [Parallel triple](native/Parallel0E.obl) | 7, 7, 7 | 46 | 256 |
| [Same length, changed exchanges](native/Substitute.obl) | 8, 8, 8 | 46 | 256 |

The triangle without its terminal has 60 rows and history price 216. Exact numeric check $856-2\cdot248=6\cdot60$. Thus $T_{\triangle}(2,3/2)=15/2$. Erasing the wrong output would instead give 8. The [six-edge complete graph](native/Clique0U.obl) tests incidence only. For each priced control [tests/acquire.py](tests/acquire.py) groups **entire literal rows** over every suffix and sums the exact spelling multiplicities within each row at that suffix. It checks total weight $44^m$. Neither a rank formula nor the padded identity supplies the expected rows. The receiving compiler inspects no graph. The control reads the original graph only for the final independent comparison.

[Lean](lean/Folds.lean) checks the exchange, terminal inference, images with fixed and free sign extension, the padding elimination arithmetic and triangle statements. The shape counting, polynomial resource estimates and transfer of the external hardness result are written proofs.

## 5 · Uniform complexity certificate

### Machine convention

[Original source](archive/sources/StandardComplexity.lean) · [20 groups](archive/Complexity.md) · [Restoration note](pins/STANDARD-COMPLEXITY-RESTORATION-20270101.md)

Take binary strings on a deterministic multitape machine, left end marker and blanks, the auxiliary read tape empty for deterministic computations, and a designated initially empty output tape. Finish with the head at its first bit and a blank immediately after the last bit. Count transitions, work indices and output bits, including writing. A separate work tape can hold a bounded output before copying. A verifier uses the auxiliary tape for the candidate witness and halts on every bounded pair. This explicitly gives standard output algorithms. Lines 1278–1284 of the archive require a polynomial length and P-predicate pullback without output construction. The [pinned counterexample](pins/STANDARD-COMPLEXITY-RESTORATION-20270101.md) is a reason to prove the stronger condition. Our transducers imply that pullback by running the transducer and then the predicate. No advice varies with length. A fixed locally regenerated decoder is part of the finite algorithm.

For a nonnegative integer $z$, write $b(z)$ in ordinary shortest big-endian binary, including one zero for zero. Use $U(z)=1^{|b(z)|}0\,b(z)$. Every malformed input has zero numerical value, invalid-packet marker 0 and no accepted witness. Bounds are conservative multitape bounds for the specified algorithms, not CPU timings of a particular interpreter. The constant-size discovery run is charged once per clean compilation. Uniformity does not require an interpreter with finite frame limits to ingest unbounded programs in one call. The gate-list transducer expands finite operations, which can also be evaluated one wire at a time.

### Passive machine

Input is $1^m0$ followed by $m$ masks of 17 bits, least significant first in each mask. Bits 0–6 are taps in §1 order, then ten phase flags. Length $b=18m+1$. Output is 1, unary group count terminated by 0, the dense group indicators in first-occurrence order, then $U(N)U(C)$. At most $m^2+O(m+1)$ bits, attained in order by individual groups. A more compact optional output is the list of group IDs. Exact integer lengths are at most $2m+1,3m+1$. No string of all $2^r$ requests is required.

* Derive the local records, then scan all $2\cdot44^2$ word pairs per site or build the downward OR transform of the observed equality masks once in $17\cdot2^{16}$ pairs of updates. The latter is a fixed finite construction, independent of $m$. It would be exponential in a growing probe menu. The Rust transducer regenerates the 44 local words independently from the verified hit and quota rule and scans pairs per site.
* Forward and backward scans take $O(m)$ steps on the finite flags with $O(m)$ bits. Store group IDs or regenerate row membership by scans. The register recurrences perform $O(m)$ additions, shifts, comparisons and selections on $O(m+1)$ bits. Even with repeated linear scans to fill the dense output and reorder group IDs, $O((b+1)^4)$ time and $O((b+1)^2)$ space suffice including output. The price part alone uses $O((m+1)^2)$ bit steps with a constant number of work tapes after marking switches and pins. A failed-request witness consumes exactly two six-bit word indices per site, or $12m$ bits. The four-state product sweep finds one in linear time after local calibration. It is checked against actual equal observations and unequal target bits.
* The native circuit uses $O(m^2+1)$ Boolean operations and wires. The running AND of free boundaries for each left endpoint avoids a cubic membership test. Each newly emitted wire name costs $O(\log(m+2))$ bits. A literal materialized scalar program thus needs $O((m+1)^2\log(m+2))$ bits. A simple transducer scanning previous gates to share identical pairs takes at most $O((b+1)^6)$ time and $O((b+1)^3)$ bits including the program. The executable raw circuit exports the upper triangle of column equality instead of dense basis rows. The triangular bits determine the groups by first occurrence. Its other wires and byte protocol are documented in [Replay](REPLAY.md).

### Program and graph machines

For $m\ge1$ sites and $s$ exchanges, encode $1^m0\,1^s0$, followed by the $s$ zero-based exchange locations, each big-endian of width $\lceil\log_2(2m)\rceil$, then $2m-1$ cut bits. Index $i$ exchanges $i,i+1$, hence $i<2m-1$. One cut follows the last token implicitly. The two-use diagnostic always retains the terminal. Length is $b=3m+1+s(1+\lceil\log_2(2m)\rceil)$. Parse by scans. Reject out-of-bounds or trailing data. Emit the attained impulse observations as 1, $U(m)$, $U(r)$ and $rm$ bits in column order with the first fold first, the terminal last, $r\le 2m+1$ including dependent outputs. This is an ordinary dense-output transducer. An oracle for the numerical problem returns $U(N)$ on valid inputs. It receives **only a switch program**.

A uniform source encoding for the graph uses $1^v0\,1^e0$ and $e$ ordered endpoint pairs in $\max(1,\lceil\log_2 v\rceil)$ bits per endpoint for vertices $0,\ldots,v-1$. Reject malformed cases. Its length is $g=v+e+2+2e\max(1,\lceil\log_2 v\rceil)$. Use width 1 at $v=0$. Each constructed instance has $m\le e+2$ positions and at most $\binom{2m}{2}$ adjacent exchanges. Stable sorting, compaction and emission of both instances take $O((g+1)^4)$ multitape steps and $O((g+1)^3)$ bits by repeated scans of $O(g)$ keyed tokens and writing the exchange lists. After the two calls use exact subtraction, shift, powers of 3 and Euclidean division to output $U(p)U(d)$ for the reduced numerator and positive denominator. Both have $O(g+1)$ bits. School arithmetic takes $O((g+1)^4)$ steps and quadratic scratch or less. This is a numerical Cook reduction with two nonadaptive calls. It is not a Karp reduction between decision languages.

**Discovery, code and use are separate.** After the local calibration the diagnostic uses $m+1$ choices, each with $m$ independent admitted positions. Generate the $m$ pairs of representative trajectories from the nine legal requests, four selected comparisons per position, and the fixed decoder. Reuse their readings in the $m+1$ lanes. The routing kernel alone uses $3s$ XORs for exchanges, $2m-f$ for $f$ nonempty folds and $m-1$ for the terminal. The emitted alarm XORs the folds as a further check. Each output folding reference consumes a stored sign, not a new acquisition. Vector literals contain $O(m^2)$ grade references. With binary-cost names the explicit diagnostic needs $O(((m+1)^2+s)\log(b+2))$ bits. A sequential simulator with explicit lanes needs $O((m+1)(m+s+1))$ Boolean lane operations before tape access. Even scanning the entire table for each wire access fits $O((b+1)^7)$ time and $O((b+1)^3)$ space including code, vectors and output. No claim of free indexing, invocation or source replay is used. The full cube test in the small fixtures is excluded from this construction.

For example [Triangle1 on U](native/Triangle1U.obl) uses five diagnostic lanes, 77 `turn` expressions including installation, 29 `compare`, 192 `other` and 52 `change` in 6,810 bytes. These are **source occurrences** including calibration and checks. [Measured files](evidence/routing.json) give both lane modes. A live four-gate call instead requires four genuine nine-event cases, four attempted refusals among them, 32 accepted payments, 16 selected comparisons, and four retained early pairs until their late pairs arrive if implementing the direct decoder. It also requires the commissioned chart, the ability to associate readings, store or distribute the computed signs, and delimit the output. Computing terminal XOR from the repaired signs is sufficient for the numerical task. A separately authenticated physical sign read costs a separate reference and contact, neither established here. The immutable expression source exposes intermediates. No physical erase, scheduling, secure hiding of registers or reversal is claimed.

**Counting witnesses.** For $N$ first discover the columns, then read exactly $2m$ bits. Interpret the first $m$ as a subset $S$. Compute $a=m-|S|+r(S)$ by binary elimination. Accept precisely when the last $m-a$ bits of the second field are zero. There are $2^a$ choices. The [archived SharpP definition](archive/sources/StandardComplexity.lean) lines 391–405 also enumerates shorter witnesses. Reject every other length and malformed input, with the empty witness accepted once for the valid empty passive chain. A linear witness bound $3(b+1)$ suffices, including a $3m$-bit index below $C$ for the passive FP price. A polynomial verification clock, for example a sufficiently large fixed multiple of $(b+|w|+1)^8$, covers the specified discovery, elimination and passive arithmetic. The matrix and verifier fit cubic work space. The verifier proof for $N$ gives membership, without assuming a deterministic polynomial output algorithm for routed $N$. For routed $C$, let $P(m)$ be the polynomial number of elementary steps and oracle calls in the cited integer submodular minimizer for $m$ elements and $O(\log(m+2))$-bit function values. Explicit scans and rank calls give a polynomial bound, for example $O((b+1)^7+(P(m)+m+1)^8)$ time and the same conservative bound on space using the bit-model algorithm. No witness is needed by that deterministic computation.

## 6 · Why this does not classify the two-partition total

[Blueprint 27](../blueprint-count/REPORT-27.md) takes actor guards and quotas at complete cross-hit with no selective cut. Its recursion groups nonzero multiplicities by **two initial actor classes**. At weight $k$, a bucket of size $j$ in class $P$ can supply the last actor exactly when $P\oplus((k-j)\bmod2)=1$ and the predecessor is attainable. Multiply by the number of labels in the bucket. The signed channels further track crossings and the parity of canonical renaming. This counts actual ordered words reaching one specified histogram. In this report every site already has the same fixed histogram. Changing the switch word changes no paid quota, no admission, no sign and no spelling count. For three sites both the triangle and its substitution have $44^3$ histories and signed difference $12^3$, yet their marked row counts are 64 and 46. Their history supplements are 216 and 256. This supplies a concrete obstruction to equating the three quantities.

For precision, encode $1^n0$ followed by $n$ guard bits and $n$ quotas, either each $1^{q_i}0$ or each $U(q_i)$. Let $L$ be the sum. With unary quotas the total and both sign populations are in #P. Use exactly $L\max(1,\lceil\log_2 n\rceil)$ bits of label indices (width one for $n=0$), reject invalid indices, lengths and guards, update quotas and count inversions modulo two. The empty valid word has one witness. The witness bound is at most $(b+1)^2$ and ordinary scans use polynomial time and space. Output each nonnegative count with $U$ and any signed integer by one sign bit and $U$ of its magnitude, no negative zero.

The signed difference is already in FP at explicit length by [the cancellation argument](../blueprint-symbolic/REPORT-26.md) §1.5. Put $a_i=\lfloor q_i/2\rfloor$, $s=\sum a_i$, $F=s!/\prod a_i!$. For no odd quotas the nonempty result is $F\sum P_i a_i/s$. For one odd index $i$ it is $P_iF$, for two $i<j$ it is $(P_i-P_j)F$, and for more it vanishes. The empty case is one. Factorial multiplication and exact division on $O((b+1)\log(b+2))$-bit integers suffice in $O((b+1)^6)$ time and quadratic space with unary quotas. The explicit pair-of-partitions memo algorithm has worst log size $(2\pi/\sqrt{3}+o(1))\sqrt L$ by the [earlier proof](../blueprint-count/proofs/Sharp.md). Its keys and count arithmetic use polynomially many bits per entry. Even polynomial scans of this table give $\exp(O(\sqrt L))$ times a polynomial in the explicit input length. With binary quotas the worst written-output complexity is $2^{\Theta(b)}$ as proved there. The explicit-length **unrestricted scalar total** remains unclassified here. The paid routing reduction has no corresponding quota transformation.

Finally, the historical P-panel exhaustion and conditional annihilator statements in lines 1406–1463 use an all-length quantifier over uniform machines. The following diagonal argument separates nonuniform exhaustion even at zero gates. None of the 44-case closures, finite multiplicative costs, or the present counting classification converts these into a P versus NP result. Catalog groups 1–4, 6–9, 12, 15 and 17–20 concern different machine, witness, output, advice, gate, communication or memory resources. A row alphabet need not have an efficient physical issuer or an equally small reversible machine.

## 7 · Proof and assumption ledger

| Input or result | Status |
|---|---|
| [Exact restoration handoff](pins/STANDARD-COMPLEXITY-RESTORATION-20270101.md), [matroid theorem](pins/MATROID-HISTORY-PRICE-20270101.md), [same-case probes](pins/SAME-CASE-PARITY-PROBES-20270101.md), [original histories](pins/NINE-ROLE-HISTORY-FIBRE-20270101.md) | Pinned joint sources at `a7ff74d57add84850142bfd5aeb94fa0c2842527`. The external hardness classification and submodular optimizer are invoked at their stated interfaces. |
| [Joint discovery](pins/DISCOVERY.md) and [table](pins/derived.json) | `0a2786361ede8f5090f4a302c68c2d897a3adba3`. A posteriori agreement. Cartesian reuse, early/late split and seven offered probes are declared. |
| [Algorithm](../blueprint-derive/pins/ALGORITHM.md), [Swift build](../blueprint-symbolic/core/build.sh) and [historical engine](../blueprint-dec21/replay.py) | Existing branch through `801b8b026f12425ab6e34c477e7a943adece3ee0`. No modifications. The fixed commissioning instructions are supplied. No sign or shape table is supplied for discovery. |
| [Lean archive](archive/README.md) | 52 exact historical inputs including 46 Lean modules at `243185caaf5a09a96cb0eba3c5782907bdcf5c40`. Fresh build of 29 modules, all ten ForceDictionary axiom reports matched. The PanelEntropy module was unavailable and the isolated toolchain has no Mathlib. Full StandardComplexity remains historical, 19 entries. [Adapted excerpt](archive/slice.log) checked eight proofs. Five axiom lists match and three additionally use Quot.sound. |
| [New Lean checks](lean/receipts.log) | 45 named statements on Lean 4.36.0 with standard kernel dependencies only. No placeholder proof. The original DTM is not used as a verified code generator. |
| [Native checks](evidence/acquire.log), [Rust cross-check](evidence/cross.log), [binary packet test](tests/packets.log) | 38 new programs. 188 separate judgment inversions each reject exactly the changed judgment while retaining identical values. 131,072 local masks. 69,905 requests including the empty instance. 26,784 concrete failures. 4,704 matched packets including malformed inputs. Rust independently regenerates the local actions. The finite exercises do not substitute for the universal proofs. |
| Physical access and continuation | Ordered independent occurrences, synchronized observation, stable access to selected readings, program input and the output boundary are explicit resources. No extra shared case, event issuer, probability, erased history, or unidentified receiver is inferred. |

**Dependency map**

~~~text
E or U commissioning + legal grammar + offered taps
  → actual grade comparisons on expanding prefixes
  → paid inversion and taps on attained completions
  → Core collision, repair, late overwrite closure
  → four-tap sign decoder and spelling multiplicity
      ├─ passive masks → local collision pairs → trim → partition
      │    → exact counts and raw Boolean price circuit
      └─ signed output requests + adjacent exchange program
           → native zero and single-change lanes → observed columns
           → row-count verification / history optimization theorem
Graph → stable sorting, two padded programs → two row prices → rational result
Actor quotas → earlier two-partition count (a separate question)
~~~

The algorithm has located where graph information must enter. Changing no admissible word and no physical grade can change the semantic answer by changing the output obligation alone. Conversely a chain with only one shifted sign and local records has an exact, much smaller structural description even when the local collision sets are nonlinear.

