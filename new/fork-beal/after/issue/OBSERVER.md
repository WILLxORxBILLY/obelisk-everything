# Five receipts, three instruction lists

[Report 13](REPORT.md) · [Finite proof and replay](observer.py) · [Data](observer.json) · [Log](observer.log)

## O1. When the issuer matters

The [Observer release](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910784a0b4295e16e9ff8af03d473c9ba7bada44/new/observer-composition/releases/Leakage.md) reports that the same five labelled positive polar equations admit **424** laws when stripped of their issuing policy and **one** law with that policy. We independently recover both counts. The next question is how much access repairs the stripped record.

**New conditional prices for the five-label problem.** Hold the five pairs fixed. Each further request names any $x,y$ and reads the authenticated bit $B(x,y)$, including zero. The law stays fixed. Below, cost counts these further reads, with no role probes, advice, refusal or feedback other than replies. Computational work is accounted for separately in O4. Every label list from the specified projection obeys the same bounds.

| Goal | Additional signed polar reads, worst case |
|---|---:|
| Decode the polar law given a genuine issuer guarantee | 0 |
| Check whether an arbitrary rival equals the law implied by that guarantee | 7 |
| Learn any of the 424 laws adaptively | 9 |
| Learn any of the 424 with a fixed question list | 10 |

At budget nine, **three distinct complete question lists are necessary and sufficient**. Seven fixed requests followed by a choice among three pairs of requests work. Eight fixed requests followed by a single adaptive request cannot work. These are exact finite access results. They do not price acquisition of the original five observations.

### What was actually paid

The [opening and local controller](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910784a0b4295e16e9ff8af03d473c9ba7bada44/new/observer-composition/internal/mixed/README.md) assume a nondegenerate alternating form $B$ on $\mathbb F_2^6$ with a plus quadratic refinement $Q$. The six ordered axes and vector operations are public. Each polar or role reading costs one. A positive pivot $(a,c)$ is selected by reading $B(a,e)$ on the other five axes in order with $a=e_1$, then the remaining four entries of $c$. The displayed pivot is only one of these nine measurements. The other answers let the controller compute
$$
 e'=e+B(a,e)c+B(c,e)a.
$$
Thus $B(a,e')=B(c,e')=0$ and the four residual axes span $W=\langle a,c\rangle^\perp$. Both addresses and their method of selection matter. The mixed controller reads $Q(a)$ and $Q(c+w)$ for first residual axis $w$, then branches on actual measurements for up to ten more calls. Four of those calls are polar hits certifying the residual law. The five displayed labels are the pivot and these four hits. Seven further positive hits make the complete twelve-label proof.

This is a **computable public policy given the full paid channels**. No knowledge of $B$ was needed to choose the pivot or the projected axes ahead of the calls. In contrast, supplying exactly those axes to a controller seeing just the five equations would have to justify orthogonality. It follows from the earlier measurements and the issuing rule, not from the equations alone. A declaration that an answer is a legal output of some controller is weaker still.

[Leakage.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910784a0b4295e16e9ff8af03d473c9ba7bada44/new/observer-composition/releases/Leakage.lean) proves `Disclosure.issuer` **given** a spanning decomposition, biadditivity of both laws, equal restrictions and vanishing cross terms for both. `four_rows` verifies the arithmetic of 424. Neither lemma manufactures an issuer or measures the omitted terms. Under the guarantee, recover $W$ from the four residual pairs themselves. Their endpoints span it by O2. The unique nondegenerate restriction on $W$, the pivot and the zero cross terms give the whole law. This recovers neither the full $Q$ nor the actual choice history.

## O2. Reduction to one explicit affine fibre

Use axis labels $1,2,4,8,16,32$ for the numerical computations. A law's coefficient at the $i$-th unordered axis pair in lexicographic order is bit $i$, counting from zero. A polar request has linear row $u_i v_j+u_j v_i$ at coefficient $(i,j)$.

The four residual positives determine exactly one invertible restriction on the residual space among the $2^6$ alternating coefficient arrays. They are independent. If their rank were at most three, the four-dimensional Pfaffian, of degree two, would take value one an even number of times on the resulting affine space of dimension at least three. Indeed a polynomial of degree below the number of free bits has even sum modulo two, monomial by monomial. The endpoints span all four dimensions since the space of wedges from a three-dimensional subspace has dimension only three. Thus the residual possibilities are an affine plane containing one invertible restriction and three distinct rank-two restrictions. Rank zero cannot give a hit. No zero cross terms are imposed at this stage.

**Finite classification.** To see why one fixture suffices for every message, choose an arbitrary basis of $W$. Enumerate triples of distinct nonzero singular four-dimensional alternating forms whose XOR is invertible. Such a triple specifies exactly its affine plane. There are 35 choices before forming triples and 3,080 eligible unordered triples. The checker partitions these using all twelve ordered elementary additions of one axis into another. They generate the full binary general linear group by elimination, with swaps obtainable by three additions. For each orbit representative enumerate all pairs of distinct nonzero residual vectors, deduplicate their linear rows and retain those taking value one on all three forms. These rows also take value one at the XOR.

| Singular triple as six-bit integers | Orbit size | Common positive rows | Rank |
|---|---:|---:|---:|
| 1, 2, 16 | 2,520 | 4 | 4 |
| 1, 32, 45 | 560 | 2 | 2 |

Only the first orbit can occur. There the rows are determined up to reordering and choice of endpoints giving the same wedge. Thus for the **equation problem** the following canonical data suffice.
$$
 (16,32),\quad(13,14),\quad(9,15),\quad(9,14),\quad(11,13).
$$
Use the ordered pivot for the final two axes. Map the first four axes by the first basis change aligning the residual plane. This is a function of the displayed equations. It never needs the hidden law. Transport every subsequent requested pair back through this invertible map. The canonical labels need not themselves occur literally in the original policy. The [data](observer.json) also include a literal 28-call run with law 656 and chart vector 0 under `actual`. For its requests `[u,v,b]`, a zero $v$ denotes the role $Q(u)$ and otherwise $b$ is the reply to $B(u,v)$.

**Counting the bare fibre.** For the invertible residual law identify the two cross columns with $u,v\in W$. Orthogonalizing the pivot leaves pairing $1+B_W(u,v)$, which must be one. This gives $16+15\cdot8=136$ choices. For a rank-two residual law the pivot must pair invertibly with the two-dimensional radical. Otherwise a radical vector survives. Conversely this condition kills first the pivot part and then the residual part of any radical vector of the whole form. There are six invertible blocks and four arbitrary bits, or 96 choices each. Thus $136+3\cdot96=424$. The orthogonal choice in the canonical coordinates is $h_*=16451$.

## O3. Lower bounds on whole instructions

These bounds apply when the controller is initialized only with the common problem description and labels, and its future requests, stopping and answer are deterministic functions of that data and the signed replies so far. This includes arbitrary internal calculations. Equal replies along one actual list reproduce the list itself and its verdict by induction. A selected list supplied by an external party already informed of the hidden answer violates this premise.

**Verifying the predicted law.** The five equations leave an affine space of dimension ten before the rank filter. Along the branch for $h_*$, at most six further signed equations would leave dimension at least four. The six-dimensional Pfaffian has degree three, so the number of invertible forms would be even and positive, hence at least two. Over the binary field the Pfaffian is the determinant as a Boolean function. In the determinant expansion permutations with longer cycles cancel against their inverses, fixed points vanish and the remaining perfect matchings contribute products of three squared entries. This is the parity argument of [Observer 30 `2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910784a0b4295e16e9ff8af03d473c9ba7bada44/new/observer-composition/REPORT-30.md) applied on the five-equation fibre.

Seven suffice. Require one on each of
$$
 (32,56),\ (40,56),\ (36,56),\ (37,47),\ (37,54),\ (39,60),\ (28,29).
$$
The remaining counts are 184, 64, 32, 16, 4, 2, 1, ending at $h_*$. A zero refutes the proposed law. This checks equality of laws, without certifying a past execution. By contrast the eight coordinate cross tests require all eight to verify this same claim if restricted to those tests. Flipping any one cross bit preserves invertibility and the five positives.

**Learning instead of verifying.** The binary tree bound is nine since $256<424\le512$. Write $H$ for the canonical set of 424 laws and $D$ for the ten-dimensional kernel of the five rows. The following stronger finite facts are checked on the entire space.
$$
 H+H=D,\qquad
 \min_{\substack{d,e\in D\setminus\{0\}\\d\ne e}}
 |\{h\in H:h+d,h+e\in H\}|=24 .
$$
The [checker](observer.py) builds $H$ by direct rank elimination over 32,768 words. It forms all pairwise XORs, verifies size 1,024, and builds one 424-bit membership mask per nonzero direction. It intersects every unordered pair of masks, $1023\cdot511=522753$ tests. No controller supplied a law in this computation.

* Any fixed list of nine additional equations is blind to some $0\ne d\in D$. The difference identity realizes it as a collision. Ten additional coordinate tests suffice by extending the five rows to a basis.
* Suppose the whole adaptive program issues at most two distinct complete lists on valid worlds. For each list choose a nonzero invisible direction as above. If these agree, a single collision works. Otherwise some base $h$ admits both shifted rivals. Whichever list the program issues at $h$, its corresponding rival gives the identical actual transcript. Thus even **two** lists cannot suffice.
* Suppose instead the first eight probes are fixed with just one adaptive probe left. Their kernel in $D$ contains two independent directions. A common base and both rivals give the same eight replies. A single further bit cannot distinguish all three.

These arguments allow arbitrary linear questions in the lower bounds. The constructions only use genuine polar addresses.

## O4. A public two-batch program with three schedules

First read the seven fixed pairs
$$
 (2,8),\ (8,16),\ (8,32),\ (3,16),\ (3,32),\ (5,16),\ (5,32).
$$
Put the remaining coordinate requests in the order $(1,2),(1,16),(1,32)$. Together with the original five and these seven, they give a basis of the fifteen-dimensional dual. Let $h_0$ be the solution with the last three bits $x$ temporarily set to zero. In the integer convention above the general solution is
$$
 h_0+x_0\delta_0+x_1\delta_1+x_2\delta_2,\qquad
 (\delta_0,\delta_1,\delta_2)=(3,1160,2320)
$$
with vector sums implemented by XOR. These directions are the last three columns of the inverse linear system.

In the basis $(1,3,5,8,16,32)$ of **vectors**, the three variations affect only the entries at the first axis paired respectively with $3,16,32$. This follows by evaluating the three direction matrices on the basis pairs. Therefore invertibility on the eight candidates is an affine bit $b+d\cdot x$, by the perfect matching formula. Compute $b$ and the three entries of $d$ by four rank tests at $h_0$ and its three shifts, XORing the shifted answers with $b$. The finite check on all 128 initial replies gives 22 empty classes with $b=d=0$ and 106 classes of size four with $d\ne0$. There is no constant-one branch. Empty classes report incompatibility.

Skip the **first** remaining position $i$ with $d_i=1$ and actually read the other two. Recover
$$
 x_i=1+b+\sum_{j\ne i} d_j x_j .
$$
The three possible schedules occur on 64, 28 and 14 initial replies respectively. This proves the claimed upper bound. The choice is made **before** either final measurement by using only the equations and the seven replies. Supplying a target-specific seven-test proof for the arbitrary unknown law would require a different justification.

**Charged information.** In canonical coordinates the ten possible addresses take 120 literal bits in a direct six-bit-per-vector representation. Seven replies select a schedule. Two control bits suffice for its index and one cannot represent all three indices without other state. Retaining the seven replies already suffices to recompute the index. No separate information-theoretic bound on internal memory is implied. A literal execution transmits nine pairs, 108 address bits plus nine reply bits under fixed framing, in addition to receiving the five labelled positives. It performs a fixed binary linear solve, four rank calculations on $6\times6$ matrices, a two-bit substitution and a basis transformation. Arbitrary input frames can be handled by enumerating at most $|\mathrm{GL}(4,2)|=20160$ basis changes after row reduction, mapping the resulting addresses back before issue. All these are fixed **rank-six** costs. No growing-rank efficiency claim is made.

The [data](observer.json) contain `batch.table` for inspection. Bits are packed starting at the least significant bit in request order. A null entry is infeasible. The table and the exhaustive proof are unnecessary at execution time. A second construction, `tree`, splits using the available polar test closest to half. It reaches 88 laws after eight calls and 336 after nine. The [code](observer.py) reissues its queries on every law. Its mean depth is minimal **if** uniform weighting of the 424 laws is additionally chosen. For any binary tree $t\ge10-512\cdot 2^{-t}$ for integer leaf depth $t$, with equality at eight and nine. Sum over leaves and apply Kraft's inequality. No distribution is used in the main result.

## O5. The 32 words, Force, and actual service

We compared the pinned [dictionary table](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3ddbc56f34b8b733a2fbc5a3dec3df5ff9c18d78/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#L113-L144), [Lean tokens](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3ddbc56f34b8b733a2fbc5a3dec3df5ff9c18d78/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/ForceDictionary.lean#L725-L770) and [Rust entries](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3ddbc56f34b8b733a2fbc5a3dec3df5ff9c18d78/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs#L19). This is a check of names, order and intrinsic charges. It does not assert semantic equivalence of every command or general efficient lowering. [Deep pass](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0d3697644a05a6a88d00edb2ef0f266aa1f33762/deep-pass-20261222/WRITE-UP.md#L1048-L1122) distinguishes the historical candidate from the proposed finite-1 slice and the smaller midnight compiler.

| Entries | Words in order | Relevant boundary |
|---|---|---|
| 1–5 | `model port line case word` | Ordered cases are part of the input. |
| 6–11 | `bit read compare other change branch` | A supplied column or control bit has to come from somewhere. |
| 12–18 | `turn braid produce witness compose compile enact` | The `witness` entry concerns a geometric incidence test. It supplies no hidden Boolean seed. |
| 19–26 | `covers force switch perp cancel derive reuse reversible` | Coverage and Force operate over specified alternatives. |
| 27–30 | `build encode decide perp_inf` | Shared formation, final readout and uniform running time have separate hypotheses. |
| 31–32 | `prove refute` | A checked claim concerns its stated cases and fixed instructions. |

Only `change`, `branch` and `compose` carry intrinsic unit charge in this table. [`ForceVal.observe` and `evalForce`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3ddbc56f34b8b733a2fbc5a3dec3df5ff9c18d78/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/ForceDictionary.lean#L417-L467) scan ordered cases, retaining first witnesses. Empty support is infeasible. The supports $\{0\},\{1\},\{0,1\}$ give forced false, forced true and free. For example the cross query $B(1,16)$ is free under the five bare equations by the single-bit rival and forced false under the orthogonal issuer condition. The empty branches in O4 force no value. [`deriveFormula_sound_complete` and `evalSwitch`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3ddbc56f34b8b733a2fbc5a3dec3df5ff9c18d78/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/ForceDictionary.lean#L667-L723) concern a supplied finite target column and a search over $2^{nVar}$ masks, respectively. An intrinsic charge of zero for a verdict does not pay for creating its cases, performing its scan or transporting its witnesses.

[Relational Origin 37](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abee4abf4163173bb34f3970cf8d37a7c98df32e/new/relational-origin/REPORT-37.md) gives a separate obstruction to inferring occurrence. From profiles $1,2$ issue identity pairs $(1,0),(1,2)$, creating profiles $3,1$ at identities $2,3$. The third pair can be $(0,1)$ or $(3,1)$, both reporting $1,2\to3$. The source extends this collision indefinitely for retained terms with each ordered pair used at most once, serving every positive pair in one run and omitting $(0,1)$ in the other. [`blind` and `undecided`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abee4abf4163173bb34f3970cf8d37a7c98df32e/new/relational-origin/enact/Erasure.lean) are implications under equal observation streams and the specified extension hypotheses. Applied here, mathematical compatibility with a purported choice does not prove its actual execution. Even checking the law at price seven would leave open who issued the original requests.

## O6. Replay and limits

Run `python3 -IB observer.py | diff -u observer.log -` under `set -o pipefail`. The saved input contains the original [tree](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910784a0b4295e16e9ff8af03d473c9ba7bada44/new/observer-composition/internal/mixed/tree.json), [other](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910784a0b4295e16e9ff8af03d473c9ba7bada44/new/observer-composition/internal/mixed/other.json) and [patches](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910784a0b4295e16e9ff8af03d473c9ba7bada44/new/observer-composition/internal/mixed/patches.json) as literal byte-preserving JSON strings, SHA-256 checked. With all pinned objects in the repository, re-read these bytes and cross-check all three dictionary sources with `python3 -IB observer.py --sources | diff -u observer.log -`. Append `--write` only to regenerate the data intentionally. No archived script runs.

The independent reimplementation enumerates the 13,888 rank-six laws by row rank, constructs quadratic truth words by successive binary extensions, filters for weight 28 and replays 499,968 legal pairs. It ignores the stored law field of the patch table. For each of the 50,592 different five-label projections it counts all compatible laws directly and checks that every actual occurrence gives the same law. From two to thirty actual chart choices remain. It checks all seven final hits and call counts. It does not repeat the source's full twelve-label optimality or role-identification analysis. The new finite results use explicit enumeration plus the written proofs above. They are separate from Report 13's Lean support and the native language checks. No hidden-law oracle, fairness rule or ability to count a general circuit is a consequence of this finite audit.
