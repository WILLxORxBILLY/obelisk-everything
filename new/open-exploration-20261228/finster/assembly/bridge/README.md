# 96 · Which reusable binary comparisons lift to actual Finster prices?

[Task](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/FOCUS.md#explain-current-state-and-priorities) · [Reuse rigidity](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md) · [Aperture](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Aperture.md) · [Dynamics §§2–4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md) · [Observer 39](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abd3a7d3d65eac298974608e56de9ce0b42f23f3/new/observer-composition/REPORT-39.md) · [Physical prices, 16](../../support/codes/README.md) · [Conditional experiments, 91](../../population/correspondence/README.md)

**Result.** The binary reuse criterion has an exact counterpart on the collision term of the two physical price tables. Every reusable frame lifts to orthogonal sectors of signed mass. Preserving the entire pair price and mass with a parity-compatible linear map is strictly stronger. Even then a single positive population need not support its proposed elementary splits. Rank six gives a minimal obstruction, with a native turn experiment. We also obtain the sharp exponent for how much of the probability simplex can evade the positivity obstruction at a bounded common denominator.

## 1. Interface and baseline

Take any r distinct labels of W or of the demicube, without mixing the two lists. Use the physical trace-one representatives and normalized crossing price of 16. For the complete lists there are ten and sixteen choices respectively. In both cases the actual cost matrix has the form

$$
 C=dI+bJ,\qquad J=\mathbf1\mathbf1^\top,\qquad
 (d,b)=(8,7/50)\ \text{or}\ (10,63/200).
$$

Indeed in the star formula the squared radius is $a=2,5/2$ respectively. The off-diagonal cosines are $-1,0$ or $-3/5,1/5$. Thus the hinge $[(1+am)^2-(a-1)^2]_+$ vanishes there and equals $4a$ on the diagonal. The remaining term is $b=.14(a-1)^2$. Independent draws from probabilities p and q have price $b+d\,p^\top q$. The same bilinear formula on arbitrary signed masses uses $b(\sum p)(\sum q)$. Consequently
$$g=(C-bJ)/d=I$$
is measured by subtracting the known baseline and scaling the collision charge. This subtraction matters. Disjoint nonempty positive masses are never orthogonal for C itself.

**Declared comparison.** Label coordinates of signed mass by the r reference bits. Work with odd-denominator rationals A to permit reduction modulo two, denoted by a bar. This is an explicit comparison interface between two experiments. No identification of Hilbert vectors with binary profiles, quantization rule, hardware or distribution follows from Finster's functional. All binary products below have the packet's symmetric cubic and diagonal calibration for the reduction of g. A Boolean frame F consists of its unordered binary atoms. Once a reference order of those atoms is fixed, the binary multiplication is transport of componentwise AND by F.

## 2. Three different requirements

**Theorem.**

1. A simultaneous lift to disjoint orthogonal projections on signed masses exists exactly for the reusable products. More precisely require r rank-one orthogonal projections $P_j$ over A summing to I, with $M_x=\sum_j(\bar q_j^\top x)\bar P_j$ for all binary x, where $q_j=P_j\mathbf1$. All real repeated selections on subsets use the same $P_j$.
2. A matrix Q over A reducing to F and preserving both total mass and the whole pair price exists exactly when **every binary atom has weight congruent to one modulo four**. The same classification holds if the equalities are required only on a relatively open set of probabilities, with all pairings there. Its columns are the $q_j$ of a lift in part 1.
3. If even one fully supported probability p must split into actual nonnegative pieces $P_jp$ **with each piece nonzero**, a lift in part 1 exists exactly for the ordinary coordinate product. This activity clause is automatic for the uniform population. Equivalently, requiring the masks to preserve nonnegativity on every probability selects just the coordinate product.

**Proof.** In part 1, the projections commute and have zero pairwise products, so every $M_x$ is idempotent. The packet's characterization applies. To see the key step, reuse for basis and pair sums implies commutation by expanding the square in characteristic two. Commutativity of the product then gives associativity by moving outer multipliers past each other. The finite Boolean ring has atoms spanning by disjoint joins, and metric invariance makes the atoms orthogonal. Nondegeneracy makes their norms one. This argument uses all three hypotheses on the product. A scalar receipt does not supply them automatically.

Conversely perform ordinary rational Gram–Schmidt on the binary atom columns represented by zeros and ones. At each step the previous squared lengths are odd units, and the cross coefficients are even by binary orthogonality. The new vector v therefore reduces to the original column and has odd squared length. Use $P_j=vv^\top/(v^\top v)$. Then $\bar q_j$ is that column since its binary weight is odd. The $P_j$ are a resolution of the identity and give the prescribed multipliers. The selectors $P_S=\sum_{j\in S}P_j$ satisfy $P_SP_T=P_{S\cap T}$. Their real sum represents disjoint union only. General XOR is taken after reduction. The $q_j$ are also a real orthogonal basis summing to $\mathbf1$, so declaring $q_i q_j=\delta_{ij} q_i$ gives the transported product. Its binary reduction is the original one. Real coefficients of general inputs need not be idempotent.

In part 2 mass preservation is $\mathbf1^\top Q=\mathbf1^\top$. Substituting in $Q^\top C Q=C$ gives $Q^\top Q=I$. A relatively open subset of the normalized simplex spans the whole space, which suffices by linearity and bilinearity. Conversely an orthogonal Q fixing $\mathbf1$ preserves both forms. For any column of Q clear its odd denominator. Squaring modulo four shows that the number of odd numerators is one modulo four. This excludes already the packet's complement on four coordinates, which does satisfy part 1. The obstruction is minimal because orthogonal binary frames in lower ranks are permutations.

For sufficiency, the quadratic weight law
$$
 |x+y|\equiv |x|+|y|-2(x^\top y\bmod2)\pmod4
$$
shows that the entire binary orthogonal matrix preserves weight modulo four. Reduce a current column x of weight greater than one while holding previously fixed coordinate columns. In the remaining square block x cannot be all ones, since it must be orthogonal to another odd column. Choose a remaining zero position j. Write $w=x+e_j$, of weight $2m$ with m odd. The transvection $I+ww^\top$ sends x to $e_j$ and fixes the previously cleared columns. It lifts to
$$
 H=I-uu^\top/m,
$$
where u is supported on w, with m signs of each kind. This is orthogonal, fixes $\mathbf1$ and reduces to the desired transvection. It therefore preserves binary weight modulo four by the same column argument. Repeating ends at a permutation. Inverting the finite product of reflections and appending the permutation constructs Q. Its column projections satisfy part 1 since every column sums to one.

For part 3, r nonzero pairwise orthogonal nonnegative vectors in r coordinates have disjoint singleton supports. Thus the ranges of the projections must be the coordinate lines. Reduction returns the ordinary product. For uniform p every $P_jp$ is nonzero because the $q_j$ reduce to odd columns. More intrinsically, the binary formula evaluated at $x=\mathbf1$ gives $M_{\mathbf1}=I$ for the reusable product, forcing $\bar q_j^\top\mathbf1=1$ on each nonzero reduced projection. Each projection has trace one even after reduction. The coordinate construction proves the converse.

The last requirement is the exact static requirement for the proposed split of that population. Given positive pieces summing to p one can label each occurrence i by j with conditional probabilities $(P_jp)_i/p_i$, **retain the same j**, and answer subset membership repeatedly by intersection. Conversely a single joint probability with these required pieces makes every piece nonnegative. A purported implementation that draws fresh labels independently on each query has different reuse probabilities except for deterministic responses. This argument specifies a probability coupling only. It does not authenticate any occurrence.

## 3. What fails at six

Through rank five the weight condition leaves only permutations. In rank five a weight-five column has no other odd orthogonal column. At six any unit column leaves just the previous case. Otherwise every column has weight five and the only unordered possibility is the complement $I+J$ in characteristic two. Thus the numbers in the following table count distinct products, without permuting the atoms as separate choices.

| Rank | Calibrated with unit | Basis reuse | Signed projections | Mass and price isometry | Positive active split |
|---|---:|---:|---:|---:|---:|
| 3 | 1 | 1 | 1 | 1 | 1 |
| 4 | 2 | 2 | 2 | 1 | 1 |
| 5 | 16 | 6 | 6 | 1 | 1 |
| 6 | 1024 | 52 | 32 | 2 | 1 |

We independently reproduced the packet's twenty spurious rank-six forms and 255 minimum three-pair panels by testing commutators. Each tetrahedron containing the final index toggles four faces of the alternating tensor. The free triples away from that index determine all remaining ones by contraction with the unit. This enumerates the calibrated unit-preserving cases exactly. Recovered atoms are the nonzero x with $M_x$ having image $\{0,x\}$. The last two columns are new restrictions on the implementation model.

For six let $u=(1,1,1,-1,-1,-1)$ and $Q=I-uu^\top/3$. This is a full price and mass isometry with binary complement frame. On uniform p the singleton output is $Qe_j/6$, with **two entries $-1/18$**. Every one of the six outputs sums to $1/6$ and the formal sum is p. No global positive allocation realizes these outputs. All pairwise prices of populations within the centered region
$$
 p=(1-\alpha)\mathbf1/6+\alpha a,\qquad a\ \text{any probability},\qquad 0\le\alpha\le1/3
$$
are preserved between genuine probabilities p and Qp. The threshold is sharp since the minimum entry of Q is $-1/3$. Thus there is a full-dimensional experiment in which all price observables and the aggregate mass agree. The additional labelled split is where the obstruction enters. Extending Q by identity preserves the same price on the whole W or demicube list, including pairings with untouched points. Uniform optimal weights on those lists remain unchanged, yet an active six-block aperture still fails. This does not give a cheaper law.

## 4. Resolution versus positivity

For any rank-six mass and price isometry reducing to the complement, set $\eta=-\min_{ij} Q_{ij}>0$. By the vertex test the largest centered fraction is exactly $\alpha=1/(1+6\eta)$. If h is an odd common denominator and $t=h\eta$, then
$$ h\le 10t^2+14t. $$
Indeed in a column of the integer matrix hQ the sum is h and the squared length $h^2$. Its largest entry M is positive and strictly below h by binary weight five. Write $q=h-M\ge1$. The total negative magnitude s is at most $5t$. Thus $h^2\le M(h+s)+ts$, giving $q\le10t$ since $t\le h$. The remaining five entries sum to q and are bounded below by $-t$. Their squared sum is at most $(q+4t)^2+4t^2$ by concentrating their total after shifting by t in one position. So $2hq-q^2\le q^2+8qt+20t^2$. This gives $h\le q+4t+10t^2/q$ as claimed.

Conversely with m positive odd, use $u=(m,-m,1,1,-1,-1)$ and $Q=I-uu^\top/(m^2+2)$. Here $h=m^2+2$ and $t=m$. Since $h\le24t^2$ universally, the optimal uncovered fraction $1-\alpha$ at odd denominator budget $h\le H$ has sharp order $\Theta(H^{-1/2})$ by taking the largest eligible m. At H=3 the first reflection of §3 is optimal, as $t\ge1$. This prices exact rational resolution of a signed map. It does not charge hardware time or convert negative mass into a physically available outcome.

## 5. Positive-generation and native tests

The preceding classification is in coefficient space. To check that the complement obstruction survives **positive production**, impose Dynamics' additional law. Use a nondegenerate alternating ambient binary form B. A pair v,w produces $v+w$ when $B(v,w)=1$. All ports and profile numbers in this section are public reference coordinates. In the two alternatives the elementary basis is E (standard) or U (complement the first six columns, leave the rest fixed). The orthogonality $UU^\top=I$ is over the binary field. Therefore the aggregate $L=FF^\top B$ is B in both cases and the separated coefficient metric $(LB^{-1})^{-1}$ equals our binary g. No assertion identifies the physical incidence table B with a matrix of real price entries.

Our fixtures are as follows. The ith bit of a row is its entry at the ith coordinate, starting from zero. Edges count unordered contacts. The bank is the full closure under positive productions and is identical on both sides.

| Rank | B rows | Edges E, U | Bank size | $(x,y,z)$ | Echo E, U | Scalar E, U |
|---|---|---|---:|---|---|---|
| 6 | 14,13,19,35,4,8 | 7, 7 | 36 | 32,16,8 | 0,51 | 0,1 |
| 8 | 14,49,65,1,130,2,4,16 | 7, 15 | 136 | 128,64,32 | 0,43 | 0,1 |

The echo is $\sum_{v\in F}(T_vT_xT_v y+y)$ for $T_v s=s+B(v,s)v$. Read it by B against z. The aggregate correction to the cubic in even dimension is $B(Lx,y)x+B(x,y)Lx$ by expansion, as in Dynamics §3. It is common to both alternatives. With a promised pair and genuine common-site access, one scalar is optimal since no zero-bit output distinguishes two alternatives. This is conditional on the public launches and reader. In rank eight x and y are common pinned axes, while z is public and need not be pinned. One evaluated alternative uses $3n$ turns, n XOR cancellations, $n-1$ combining XORs and one scalar comparison. Our native fixtures verify all n comparisons instead of the single separating one. Producing the named alternative actors from public E by positive turns uses 16 and 15 additional shared definitions respectively, checked separately. None of this counts physical installation, addressing, reset or compulsory response.

**Minimality.** Rank six is the first possible nontrivial binary frame compatible with part 2. Positive closure there forces the two contact graphs to be isomorphic. For E let
$$q(x)=\sum_i x_i+\sum_{i<j}B_{ij}x_ix_j\pmod2.$$
All generated words satisfy $q=1$ by polarization. With $s=\mathbf1$ all complements $s+e_i$ must therefore have $B(s,e_i)=q(s)$. Nondegeneracy forces this common bit to be one. Thus $Bs=s$, all degrees are odd, and the edge count is odd by $q(s)=1$. The complement matrix preserves B by direct expansion. The graph must be connected since every production stays in a single component and every five-set must be present. Five edges would give a tree with degrees $(5,1,1,1,1,1)$ or $(3,3,1,1,1,1)$. Either has two leaves with a common neighbor and hence identical pairing rows. This contradicts separation. Seven edges are minimal.

Separated alternating forms have even rank. Eight is therefore minimal for **nonisomorphic** graphs under both positive closure and mass-isometric parity lift. A disconnected rank-eight example cannot work. Its components have even sizes at most six and are individually nondegenerate. Every column of the rival frame is supported inside one component by positive production. After permutation each block is square by invertibility, and each is a weight-preserving binary frame modulo four. Blocks below six are permutations and the six-block calculation preserves its graph. Consequently seven edges for the smaller graph are minimal here as well. These minimality statements concern the declared interface. The original Dynamics 5/9-edge pair changes four columns by weight-three words and therefore already fails the price-isometric lift.

**Authentication limit.** The programs [Echo6](Echo6.obl) and [Echo8](Echo8.obl) evaluate explicitly supplied resident expressions twice. Both are legal symbolic experiments. A copy with identical profile at the return position makes exactly the same $T_v$ on every input. Substituting it changes the identity of a physical recipient without changing the function or any forced comparison. Hence the lifted prices, the full algebra and these echo tests cannot certify a source-bound port. A register that carries a genuine occurrence through both actions, together with permission and completion of those actions, is extra operational evidence. See the relation and progress requirements of Observer 39. Likewise the [protected receipt model](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Receipt.md) assumes an apparatus and matched reference. Its isometry and error probabilities do not follow from a signed price isometry. Our lower bound concerns positivity of a single allocation, before any disturbance budget.

## 6. Evidence

[Generator and native runner](check.py) · [independent reader](replay.py) · [frame ledger](lifts.csv) · [reflection](reflection.csv) · [resolution data](exposure.csv) · [primary log](check.log) · [second log](replay.log) · [Lean](Lift.lean) · [axioms](lean.log)

Set B to the native evaluator as in the enclosing replay. Run Python with assertions enabled. The generator enumerates orthonormal frames, constructs both lifts, checks the tables and tests all 28 native judgments, each also reversed in isolation. Passing --write regenerates ledgers and native sources. The second reader uses tetrahedron toggles, commutators, atom extraction, all 356 ordered physical pair costs, a separate bank closure and the corrected cubic expression for the echoes. The general classification and asymptotic estimates are written proofs. No global price comparison for unrestricted spectra is inferred.
