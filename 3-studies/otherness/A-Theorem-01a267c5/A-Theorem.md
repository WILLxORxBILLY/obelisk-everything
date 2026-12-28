# A Theorem

*Otherness, comparison, and what survives a change*

A research synthesis of one conversation, 11–18 December 2026 · 84 recorded turns

The conversation began with “positivity exists.” It ended with an arrangement that has a future and no predecessor under the rule that acts on it. Between those two statements lies a question we asked in many forms. **When does the difference between two possibilities make a difference to anything the system can still do?**

A mere difference suffices for some purposes. To distinguish a pair from within a comparison table, one endpoint can be a witness. To distinguish two pasts after a transformation, a witness has to survive that transformation. To compel its survival, the system must still owe an answer that depends on it. These are three different claims.

The shortest statement I can defend across the entire session is this.

> A distinction is indispensable to a specified set of answers exactly when forgetting it would identify cases that require different answers.

The work of the session was to find the cases, construct the answers, and discover which answers our proposed foundation actually requires. The final example lets us do all three in one calculation. Nine positions on a cycle survive indefinitely. Six different shapes are compressed into one within two steps. Their separation can be retained by a record of exactly six values. The law proceeds perfectly well without that record.

This volume preserves the proposed title. It is a synthesis and a record of the investigation. The opening exchange withdrew permission to choose and draft a paper on the user's behalf. The theorem names organize this investigation and carry no claim of publication priority. [[1–5]]

## 01 / The sentence before the mathematics

The first three short entries were “positivity exists”, “two alternatives” and “there exist fields”. They were distinct contributions. The second was lost in a condensed view of the session. The response that attached two as a lower bound on the number of fields added a premise. Under one combinatorial reading, positivity and the existence of fields both instantiate nonemptiness. Equality of logical form supplies no identification of their witnesses. “Field” here remains unspecified until a model gives it a meaning.

Three later interventions determine how to read everything that follows.

> the dualities emerge

> it is just charge and otherness

> or does positivity imply that?

The first is a direction of derivation. The second proposes primitives. The third reopens even that proposal. The session never authorized silently replacing all three with a favorite mathematical model. [[6–18]]

### The One Other Theorem

On an inhabited set $E$, consider the proposed single operator

$$s(x)=y\quad\Longleftrightarrow\quad x\ne y.$$

Pick $x$. Then $s(x)\ne x$, and any element distinct from $x$ equals $s(x)$. Thus $E$ has exactly two elements and $s^2=1$. Conversely the swap on any two-element set satisfies the sentence. Its entire combinatorial content is an unmarked pair. It does not select a positive pole.

This sentence was proposed by the assistant. The user's two exchanges were the phenomena to recover. A fixed-point-free involution alone allows many pairs. A symmetric irreflexive relation allows arbitrary graphs. A positive instance of such a relation embeds one pair, without reducing the rest of the system to that pair. On a singleton, bare nonemptiness holds and the proposed operator is impossible.

### The Four Readings Theorem

Choose the Boolean algebra of possible supports on two alternatives. Equivalently, allow every truth table of one nonconstant Boolean question. An element is a pair of bits $(p,q)$. Complementing both bits gives the two exchanges the user supplied.

| Support | Reading | Complement | Signed excess |
|---|---|---|---|
| 10 | is | isn't | 0 |
| 01 | isn't | is | 0 |
| 00 | neither | both | −1 |
| 11 | both | neither | +1 |

The maps $X(p,q)=(q,p)$ and $Z(p,q)=(1-q,1-p)$ act on one pair each. Their product complements both coordinates. They commute here. The later signed matrices called $X,Z$ anticommute. That change of representation matters.

There are two ways to reach this table. Given a nonempty set $S$, the only subsets fixed by every permutation are $\varnothing,S$. A further power set produces the four supports. Alternatively, evaluate positivity on subsets, obtaining a nonconstant question, then close under Boolean operations. Both use the mathematics of possible questions. A single positive occurrence need not execute either construction.

## 02 / The boundary already forgets something

### The Neutrality Theorem

For a finite nonempty multiset let $i,j,b,u$ count is, isn't, both and neither. The two observed frequencies are

$$N=i+j+b+u,\qquad r=(i+b)/N,\qquad h=(j+b)/N.$$

Adding gives

$$r+h-1=(b-u)/N.$$

Consequently the boundary $r+h=1$ is equality of the counts of both and neither. Interior and exterior are the two signs of this imbalance. Holding one coordinate fixed gives the two boundary points $(1-h,h)$ and $(r,1-r)$. The exchange of both with neither induces $(r,h)\mapsto(1-h,1-r)$. The point $(0,1)$ is the all-isn't extreme. These are combinatorial statements about rational frequencies.

A scalar invariant under $X$ and odd under $Z$ must vanish on the two singletons and take opposite values on 00 and 11. This proves uniqueness up to scale for that specification. Choosing charge $2(p+q-1)$ doubles the last column above. The resulting mean is $2(r+h-1)$. A signed occurrence in a matching and electric charge in physics each require their own interpretation.

### The Missing Count Theorem

The first memory collision was already present in turn 8. The records {is, isn't} and {both, neither} have identical $(N,r,h)=(2,1/2,1/2)$. Their compositions differ. For fixed $N$ and integer marginals $a=Nr$ and $c=Nh$, the entire fibre is

$$\max(0,a+c-N)\le b\le \min(a,c),\qquad (i,j,u)=(a-b,c-b,N-a-c+b).$$

Every integer in that interval gives one composition. By `Obelisk.recovery_iff_constant_on_fibres` the target “which composition?” needs exactly the interval's number of values on that fibre. Recording the offset of $b$ achieves it. The worst fibre has $\lfloor N/2\rfloor+1$ elements. The target “which side of the boundary?” needs no extra value. This is the first example of the same record being complete for one question and incomplete for another. [[8–13]]

The word *cone* acquired two meanings. The frequency diagram has a straight neutral boundary. In the real symmetric matrix model, positivity of $tI+xX+zZ$ with the signed Pauli matrices gives $t\ge\sqrt{x^2+z^2}$ through its eigenvalues. That construction adds a real vector space and matrix positivity. Neither meaning determines a physical light cone.

## 03 / A theorem about every record

### The Fibre Theorem

Let $H$ be the admissible cases or histories, $R:H\to Y$ the available record, and $T:H\to Z$ the required answer. A decoder need only be defined on attained records. The exact form used throughout this volume is `Obelisk.recovery_iff_constant_on_fibres`.

$$\exists d:\operatorname{im}R\to Z,\ d(Rx)=T(x)\ \forall x
\quad\Longleftrightarrow\quad
Rx=Ry\Rightarrow T(x)=T(y).$$

Necessity follows by applying $d$. For sufficiency assign to each attained record the common answer of all cases producing it. A collision is a pair agreeing on $R$ and differing on $T$. It refutes that decoder with no probability model.

For finite nonempty $H$, if an arbitrary supplementary symbol can be computed before erasure, its smallest possible alphabet is

$$K(R,T)=\max_{y\in\operatorname{im}R}\bigl|\{T(x):R(x)=y\}\bigr|.$$

**Proof.** A largest fibre of answers needs that many distinguishable symbols by the same fibre theorem. Number the distinct answers separately inside each fibre and keep the local number. Given $y$ the local list decodes the answer. A fixed-length binary record costs $\lceil\log_2 K\rceil$ bits. The numbering may depend on labels and on the fibre. Requiring symmetry, a prescribed menu of probes or causal acquisition can raise this cost.

For a fixed menu of probes, each conflicting pair must be separated by at least one chosen probe. The minimum subset is the smallest set hitting every such pair. With adaptive probes, choose a decision tree whose leaves have constant target. With a reversible register, each update must also be a permutation. Confusing these costs explains several apparently conflicting numbers later in the session. [[26–37]]

### The Common Future Theorem

If the record must be reusable, take as target the table of required responses under all allowed future experiments. Include whether each experiment is permitted whenever permission is observable or operationally required. Equal result tables define the coarsest sufficient partition. For deterministic experiments closed under prefixing, equal tables stay equal after any common next action. Append every remaining test after that action to prove it.

Conversely, once two histories give literally the same complete state, a common deterministic policy operating only on that state has the same first observation, chooses the same action and reaches the same next state. Induction gives identical adaptive transcripts. Extra time does not recover what the state already erased. A fresh external record, a new readout of a surviving variable or a different law changes the problem. [[30–38]] [[44–49]] [[68–74]]

The physical question is which future experiments the world must support. The mathematical question can be settled as soon as that family is supplied.

## 04 / From two signs to distance, entropy and commutation

### The Neutral Pairing Theorem

Use $2n$ labelled occurrences of signs $+1,-1$ with zero total. Allow sign flips and insist on preserving neutrality. A smallest nonempty neutral change flips one occurrence of each sign. Two distinct such flips sharing an occurrence fail independence, since their joint application flips two like signs. Disjoint flips may be applied in any subset. A maximal independent family must use every occurrence, since unused signs come in balanced numbers. It is a perfect matching of opposites.

This derives the pairing within the neutral independent-change model. It locates exactly what was supplied beyond two alternatives. In the converse direction, a matching permits one independent orientation per pair. Fixing a single background charge assignment restricts the available matchings to the bipartite ones. Allowing all assignments recovers all perfect matchings. [[19]]

### The Alternating Components Theorem

Superpose two matchings $P,Q$, retaining the two edge colors and counting a common edge as a doubled component. Every vertex has one edge of each color. Following them alternately partitions the occurrences into cycles of lengths $2\lambda_1,\ldots,2\lambda_c$. The partition $\lambda$ of $n$ completely classifies the ordered pair up to relabeling, since equal colored components admit a vertex-by-vertex identification.

Let $F_P$ denote the sign assignments reversing across every pair of $P$. Each alternating component leaves one independent sign. Thus $|F_P|=2^n$ and $|F_P\cap F_Q|=2^c$. A move replacing two pairs by a different pairing of their four endpoints changes the component count by at most one. Splitting a longer cycle toward $Q$ gains one until only double edges remain.

### The Distance and Rank Theorem

$$d(P,Q)=n-c
=\log_2\frac{|F_P|}{|F_P\cap F_Q|}
=\operatorname{rank}\left(\beta|_{L_P\times L_Q}\right).$$

For the last equality take the space of even subsets of the $2n$ occurrences under symmetric difference, modulo global complementation. Its dimension is $2n-2$. Intersection parity $\beta$ is alternating and has zero radical after the quotient. Pair unions for $P$ span a maximal isotropic subspace $L_P$ of dimension $n-1$. Common unions are unions of whole alternating components, of dimension $c-1$ after quotienting. The kernel on $L_P$ is $L_P\cap L_Q$, giving rank $n-c$.

The count is an entropy difference under uniform sign assignments. Choosing a symplectic basis represents the same pairing by Pauli commutation modulo phases. A metric, an information count and a commutator rank have therefore been calculated from the very same alternating components. This is a precise bridge between the early geometry and the later recovery question.

### The Six Occurrences Theorem

At six occurrences, 15 two-element subsets serve as points and 15 perfect matchings as lines, with three incidences each way. A point outside a line is disjoint from exactly one pair on it. In the symplectic representation these are the 15 nonzero two-qubit Pauli classes and 15 maximal commuting triples. If the signs are fixed, only six matchings remain. Their swap graph is $K_{3,3}$, with permutations split by parity. Two vertices on the same side have three distinct midpoints. An isometric embedding of this shortest-path metric in ordinary Euclidean space is impossible by uniqueness of the midpoint.

This distinguishes the six-occurrence geometry from *six ports*, *six probes*, *six predecessor tables* and *six shapes* in later calculations. An equal integer alone establishes no correspondence.

## 05 / Eight ports and the critical exponential

### The Reconstructed Ports Theorem

The session went forward from occurrences to comparisons, then ran the reconstruction backward. In the selected three-cell model the 30 maximal totally singular subspaces of a binary hyperbolic space of dimension six are the candidate bosonic boundaries. At eight occurrences a fixed balanced charge assignment gives $4!=24$ opposite-sign perfect matchings. The remaining six boundaries form the exceptional configuration selected by a mark. They are extra boundaries in this representation. [[20–23]]

In the archived incidence calculation there are 35 possible marks. Compare their six-boundary sets by disjointness and take the binary span of the response profiles. The span has 64 words. The 28 words of weight 20 carry the intersection graph of the edges of a complete graph on eight vertices. Eight maximal stars of size seven recover the ports. To see why the stars work, take two intersecting edges. Any third meeting both either shares their common vertex or completes a triangle. The triangle admits no fourth edge meeting all three.

In these recovered coordinates, zero, 35 balanced four-versus-four splits and 28 pairs account for $1+35+28=64$. On even subsets modulo complement the unmarked refinement $q_0(S)=|S|/2\bmod 2$ gives zero on the splits and one on pairs. A transvection $T_v(x)=x+\beta(x,v)v$ for a pair toggles its two positions precisely when exactly one is present. It is a swap. This explains how a generator expressed as a 3-to-1 signed quartet in an earlier presentation can become a two-port exchange after a change of coordinates.

Keep the charge marking explicit. For balanced signed occurrences, $q_{\pm}(S)=(|S_+|-|S_-|)/2\bmod2$ differs from $q_0$ by the linear term $|S_-|\bmod2$. In particular a mixed-sign pair is singular for one choice and nonsingular for the other in the same subset coordinates. A change of refinement or coordinates must be tracked when carrying a label between models. The polarization stays the same.

The reverse calculation also recovered three cells from the ten exceptional game labels in the tested incidence model. Its 840 decompositions were compared with 840 tetrahedra. Identifying one balanced mark among 35 required six direct binary comparisons, eight adaptive boundary-membership queries or ten fixed boundary-membership queries. These are three specified probe menus. The original finite check tested all 14,307,150 sets of nine fixed boundary questions.

### The Critical Kernel Theorem

A linear report $r:V\to\mathbb F_2^d$ must register every difference in $W$ as nonzero. Apply `Obelisk.recovery_iff_constant_on_fibres` to the zero case versus the required differences, or to pairs of inputs whose difference must be seen. For linear reports a collision is precisely a required vector in the kernel.

$$d(W)=\dim V-\max\{\dim K:K\le V,\ K\cap W=\varnothing\}.$$

A quotient by a largest avoiding subspace attains the bound. A minimum-width report has full rank. If some nonzero report never appeared on $W$, quotienting out that line would save a bit. This is the precise point where the size of the full binary alphabet is forced.

| Required differences in the unmarked six-dimensional model | Largest allowed kernel dimension | Width | Alphabet |
|---|---:|---:|---:|
| 28 exchange labels | 3 | 3 | 8 |
| 35 nonzero split labels | 2 | 4 | 16 |
| All 63 nonzero words | 0 | 6 | 64 |

The 30 optimal exchange kernels in the archived enumeration are the 30 bosonic boundaries. The 56 optimal split kernels each have three nonzero exchange words. Under the chosen signed lift the three words give a quaternion group with the central signs. Eight reports can register all 28 exchanges because registration asks whether a change occurred. Four disjoint pairs share each nonzero report. Identifying which exchange occurred is a different target.

For $q(a,b)=a\cdot b$ in dimension $2n$, a subspace missing the $q=1$ words is totally singular, of dimension at most $n$, attained by $b=0$. A subspace all of whose nonzero words have $q=1$ has dimension at most two. Otherwise three independent such words must have pairwise polarization one, and the sum of the three has value zero. A plane is attainable for $n\ge2$, for example by spanning $e_1+f_1$ and $e_1+e_2+f_2$ in a hyperbolic basis. Hence the three alphabets are $2^n$, $2^{2n-2}$ and $2^{2n}$ for $n\ge2$.

## 06 / The signed branch

### The Two Port Sign Theorem

Choose a signed function space on $\{+1,-1\}$. Let $Xf(q)=f(-q)$ and $Zf(q)=qf(q)$. Then $X^2=Z^2=I$ and $XZ=-ZX$. The sign enters because the second operation multiplies by the very quantity reversed by the first. On unsigned supports such a minus sign is unavailable.

Write $W(a)=X^{a_2}Z^{a_1}$. Multiplication has exponent $\omega(a,b)=a_1b_2$. Its commutator exponent and square exponent are

$$B(a,b)=\omega(a,b)+\omega(b,a),\qquad q(a)=\omega(a,a).$$

In the SymTFT interpretation these data encode the vacuum, electric, magnetic and composite labels and their linking signs. The higher construction in turn 20 also chose $G=\mathbb Z_2^2$, the meridian subgroup $H=\langle(0,1)\rangle$ and a candidate four-cocycle $\pi(a,b,c,d)=a_1 b_2 c_2 d_2/2\bmod1$. Its restriction to $H$ vanishes and there are two double cosets. These elementary checks leave the categorical classification, nontriviality claim and physical bulk interpretation dependent on additional results and data. This synthesis has not independently verified that classification. [[20–22]]

### The Two Channel Theorem

On formal sums of $+,-,*$, let $\psi$ swap the signs and fix the unsigned orbit. Let $N$ send either sign to $*$ and $*$ to the sum of the two signs. Applying the maps twice gives

$$\psi^2=1,\qquad \psi N=N\psi=N,\qquad N^2=1+\psi.$$

A positive dimension character has $d_\psi=1$ and $d_N=\sqrt2$. This gives the Ising fusion ring. It leaves the associator, braiding, positivity structure and physical realization to be specified.

The same distinction appears in the earlier matching transform. For cyclic binary difference $\partial$ on alternating components, the columns $D_{y,x}=2^{-n/2}(-1)^{y\cdot\partial x}$ coincide exactly on cosets of $\ker\partial$ and otherwise are orthogonal by cancellation. The kernel has $2^c$ elements. The transform has rank $2^{n-c}$, and $D^\dagger D$ sums translations by kernel elements. Here the information lost by the transform is $c$ bits while the output rank exponent is $n-c$. This is a useful check on which side of a quotient an exponent measures.

### The Ninth Matching Theorem

Eight endpoints have fourteen planar matchings. Suppose their loop Gram data with a common positive weight $d$ must fit in the eight-dimensional report space. The session calculated a nested pair of determinants

$$\det G_8=d^8(d^2-1)^{12},\qquad
\det G_9=d^{10}(d^2-1)^{12}(d^2-2).$$

The ninth matching was $(12)(38)(47)(56)$. Rank at most eight forces the second determinant to vanish. Independence of the first eight excludes $d=1$, leaving $d=\sqrt2$. The archived eight-endpoint change of basis intertwines the seven generators. Agreement of dimensions alone would have been insufficient. [[23–25]]

A local route starts with $D=\operatorname{diag}(1,0)$ and the two-by-two all-ones matrix $U$. Then $DUD=D$, $UDU=U$, $U^2=2U$. Scaling as $e_1=\alpha D,e_2=\beta U$, straightening gives $\alpha\beta=1$. Requiring a common loop weight gives $\alpha=2\beta$, hence $\delta^2=2$. The next chapter identifies exactly when transport already forces that uniformity.

### The Signed Crossing Theorem

Choose neighboring signed reversals $J_i$ with square $-I$, adjacent anticommutation and distant commutation. The braid equation for $aI+bJ_i$ reduces to $b(a^2-b^2)(J_i-J_{i+1})=0$. With the session's unitary normalization and phase choice the nontrivial crossings are $(I\pm J_i)/\sqrt2$. Over the complex numbers $e_i=(I+iJ_i)/\sqrt2$ satisfies $e_i^2=\sqrt2 e_i$ and $e_ie_{i\pm1}e_i=e_i$.

The chosen normalized trace closure on $m$ strands was $(\sqrt2)^{m-1}\tau(R_\beta)$. The archived examples give 1 for the unknot, $\sqrt2$ for the two-component unlink, 0 for the Hopf link and −1 for the trefoil and figure-eight. These are conditional model outputs. A plain endpoint swap has no choice of overcrossing or undercrossing. The signed lift, ordering, trace and closure supply that information. The wider knot classification was not re-proved here.

## 07 / The triangle that carries three different questions

### The Completed Comparison Theorem

Let $D$ be symmetric, irreflexive and binary, with some $D(a,b)=1$. A participant supplies the row $r_a(t)=D(a,t)$. A positive pair supplies a two-symbol encoding $e(0)=a,e(1)=b$ with $D(e(i),e(j))=i\oplus j$. Reversing both choices works equally well. No orientation is selected intrinsically.

Allow formal XOR sums of rows. Equivalently start from the free binary vector space on the participants with pairing matrix $D$ and divide by its radical. This makes the induced alternating form $B$ nondegenerate and identifies identical rows. For $B(x,y)=1$, the formal sum $z=x+y$ is distinct from both and

$$B(x,y)=B(y,z)=B(z,x)=1,\qquad x+y+z=0.$$

One edge in a two-vertex graph shows that no third original participant is compulsory. The third *question* exists in the completion. Whether a participant realizes it and whether it can be asked are separate issues. [[25–26]] [[37–44]] [[65–68]]

### The Odd Return Theorem

In the closure model, straightening assigns positive weights satisfying $d_xd_y=2$ on each positive edge. Transport therefore sends $a$ to $2/a$. An odd closed walk returns with weight $2/a$. If the same vertex has a single weight then $a=\sqrt2$. A connected bipartite component permits alternating values $a,2/a$. An isolated vertex is unconstrained. Retaining the two sheets of the walk allows unequal values to coexist at one endpoint at a cost of one binary choice when both are attainable.

The path $12\to23\to13\to12$ has exchange labels $39,18,53$, with $39\oplus18=53$. Its label returns. A starting sheet 1 arrives on sheet 2. A return of the label and a return of the sheet answer different questions. The odd triangle forces equality of positive weights only after imposing the product and single-value laws.

### The Internal Comparison Theorem

For a history $R=(r_i)$ define

$$s(R)=\bigoplus_i r_i,\qquad m(R)=\bigoplus_{i<j} B(r_i,r_j).$$

The first is what external linear probes see. The second counts internal positive comparisons modulo two. Concatenation gives

$$(s,m)\star(t,n)=(s+t,m\oplus n\oplus B(s,t)).$$

The empty record and $(x,y,x+y)$ have identical total zero and internal readings zero and one. Against `Obelisk.recovery_iff_constant_on_fibres`, retaining $m$ is a necessary and sufficient one-bit supplement to $s$ when the internal answer is required. Projection to $s$ alone still respects composition. This gives an explicit lawful erasure for the restricted family of external questions.

For every common continuation $T$, $m(RT)=m(R)\oplus m(T)\oplus B(s(R),s(T))$. The empty continuation reads $m$ directly. Singleton continuations then read every pairing with $s$, which determines $s$ in the radical quotient. Thus $(s,m)$ is the exact reusable record for these answers. If only cross comparisons are asked, $s$ suffices. [[26–38]]

### The Quadratic Change of Coordinates Theorem

A quadratic refinement satisfies $q(x+y)=q(x)\oplus q(y)\oplus B(x,y)$. Repeated substitution gives

$$m(R)=q(s(R))\oplus\bigoplus_i q(r_i).$$

There is an immediate synthesis. Send $(s,m)$ to $(s,m\oplus q(s))$. This turns the history law into ordinary coordinatewise addition. The remaining bit is additive in these coordinates. The information cost of dropping it remains one bit on the collision above. By contrast the ordered signed product uses the generally nonsymmetric exponent $\omega$. Its commutator is $B$. Conflating $B$ and $\omega$ would incorrectly make the signed operator algebra commutative.

On the 28 elementary labels with $q=1$, the second coordinate is length parity. A question and its complement, each aggregated by XOR **before** discarding the entries, recover that parity. A single split outside this sector defeats the rule. The equal-length histories $(39,18,53)$ and $(39,38,1)$ have total zero and internal readings one and zero. All the original linear probes and their aggregated complements agree.

For a single entrywise bit aggregated by XOR on the full vector space, the zero-total triple forces the quadratic identity. Indeed the extra aggregate on every such triple must equal its internal bit because both internal outcomes occur at total zero and the empty record has aggregate zero. Conversely the displayed formula supplies a decoder. This answers why a quadratic choice arises and why a particular refinement is not uniquely forced. [[31–36]]

### The Silent Bit Theorem

The residual $\varepsilon=(0,1)$ pairs trivially under cross-only comparisons. A linear probe on the additive history coordinates contributes the missing distinction precisely when it is nonzero on $\varepsilon$. If the pairing must remain alternating and all old directions are already orthogonal to $\varepsilon$, a separating partner lies outside the old space. It can be adjoined. The cross-only model shows that the partner is optional.

The enlarged construction used operations $K(v,t)$ obeying $K(v,t)K(w,u)=K(v+w,t+u+B(v,w))$. With elementary parameter one, a suitable extra probe reads length parity XOR internal parity. This separates the two equal-length examples. In the original completed table the eleven-step walk

$$39,9,19,13,1,41,19,63,1,9,53,39$$

returns all 64 transported probes with internal parity one. It uses a balanced split. The archived Lean work checks the witness. The shortest-length claim rests on a separate argument and finite search. One construction changes what operates on the state, the other tests what survived in the old frame. There is no contradiction. [[26–37]]

## 08 / What the parentheses cost

### The Regrouping Theorem

A comparison of two entire histories can mean $m(AB)$ or only the cross term $B(s(A),s(B))$. These agree for two singleton histories. In the first rule, recursively comparing the groups in $((AA)B)$ and $(A(AB))$ by accumulating node comparisons can produce zero and one for $D(A,B)=1$. A single primitive table therefore admits distinct extensions to blocks.

If a flattened score must equal the sum of its child scores and a crossing $C$, consistency of the two ways to combine three blocks requires

$$C(A,B)\oplus C(AB,C')=C(B,C')\oplus C(A,BC').$$

Every binary tree rotation is such a move. Repeated rotations reduce a tree to a fixed comb, so this condition suffices. With the empty block neutral and the singleton law $C([x],R)=\bigoplus_{y\in R}D(x,y)$, peeling off the first symbol forces exactly the cross term. Its normalized potential is $m$.

The full-history comparison $\mathcal D(A,B)=m(AB)$ instead permits reading internal memory by comparing with the empty block. For $k$ blocks the XOR over block pairs counts each internal score $k-1$ times. Flattening wants it once. The discrepancy is $(k\bmod2)\bigoplus_i m(R_i)$. Adding one empty block when $k$ is odd repairs the parity. The empty history has become an operand, an additional operating choice. [[37–40]]

### The Parenthesis Theorem

An ordered tree contains grouping information absent from its leaf string. Under the recursive whole-history experiment, the contribution of a leaf pair is the parity of the number of internal groups containing it. Each labeling therefore interrogates a binary matrix of the tree. In the session's four-leaf test the difference between $a((bc)d)$ and $(a(bc))d$ is

$$D(a,b)\oplus D(a,c)\oplus D(b,d)\oplus D(c,d)
=\Delta(a,b,c)\oplus\Delta(b,c,d),$$

where $\Delta(a,b,c)=D(a,b)\oplus D(b,c)\oplus D(c,a)$. All such triangle parities vanish exactly when $D(x,y)=D(x,o)\oplus D(y,o)$ for one reference $o$. Substitution proves both directions. In the displayed test an odd triple suffices by setting $d=b$. A two-symbol inequality table hides the difference. A three-way mutually positive comparison reveals it. The broader archived reconstruction argument uses repeated relabelings, an extra power beyond one evaluation. [[40–42]]

Three expressions involving triangles should now be kept distinct. An odd XOR on a triple of a complete answer table obstructs reference encoding. An odd cycle of positive edges obstructs a two-coloring. An odd return in the weight transport fixes the positive loop weight. A positive triangle illustrates all three in compatible models. The hypotheses are different.

## 09 / A witness, a carrier and a permitted question

### The Moving Witness Theorem

For a positive pair put $W_{ab}(t)=D(a,t)\oplus D(b,t)$. In the completed symplectic model, let $F=T_{a+b}$. Then

$$B(t,Ft)=B(t,a+b)^2=W_{ab}(t),\qquad W_{ab}(Ft)=W_{ab}(t).$$

The first identity compares the two ends of a displacement. The second says the same question may be evaluated at the current participant if the pair remains available. Equivalently $W_{ab}(t)=1\oplus\Delta(a,b,t)$. A visible triangle provides a present witness. A lone current position with no retained pair, operation or address generally does not. [[42–48]]

The implication $D(a,b)=1\Rightarrow a\ne b$ uses the zero diagonal. The two rows differ at $a$ and $b$. Each argument is essential to the joint truth table. These facts establish mathematical distinguishability. A schedule, the simultaneous presence of both objects and an executed two-body interaction require their own conditions.

Suppose the first participant disappears before the second is chosen. To compute $D(x,y)$ for every future $y$, two first participants may share a record exactly when their rows agree. The minimum alphabet is the number of distinct rows by `Obelisk.recovery_iff_constant_on_fibres`. If only a specified later question is possible, fewer states may suffice. If a reversible register must leave only the comparison bit, then for fixed second input the final update cannot merge two different acquired states. On a positive triangle the two nonreference vertices agree against the reference and disagree elsewhere. A third visit to uncompute, or a surviving extra distinction, becomes necessary in the specified reversible protocol.

### The Selector Theorem

The quantifier order was decisive. On two disjoint edges the rows 0100 and 1000 sum to 1100, which is absent. A fixed participant representing the difference for every probe can fail to exist. Yet for each probe $t$, write $u=D(A,t),v=D(B,t)$. Select $t$ when the bits agree, and otherwise select the positive endpoint. Its single comparison with $t$ equals $u\oplus v$. [[65–68]]

In the menu $\{t,A,B\}$ the possible final answers are $0,u,v$. If the first read gives $u=0$, choose $B$. If it gives $u=1$, the desired answer is $1-v$. None of the three options implements that function of the unread bit. By symmetry the other first query fails too. Two preliminary reads suffice in the worst case, counting the final comparison separately. This proof depends on the menu, the four possible bit pairs and the absence of a precomputed answer.

### The Permission Theorem

A table can determine the answer to every question without saying which questions can be executed. A device that admits either query initially, then permits only repetition of the chosen one, needs three distinct permission histories. The initial state and the two choices have different legal futures. If both queries remain permitted by an unchanged, sufficient permission record, execution of the first cannot disable the second.

Let $T(A,B)$ mean the endpoints have a common neighbor. The rules $P=D$ and $P=D\land T$ agree on the comparison table as data and can disagree on permission at a particular edge. Given a *specified* law, the whole table may determine permission even when the endpoint subtable cannot. With an anonymous pair-local rule, a positive prerequisite and at least one grant on distinct endpoints, there is only one permitted positive two-point type. These extra conditions force $P=D$ there. [[68–70]]

### The Silent Participant Theorem

For a single fixed law, write $I$ for existence of an isolated participant and set $P=D\land[T\leftrightarrow I]$. Altering an outsider's links can change $I$ while leaving both endpoints and their common-neighbor status unchanged. The outsider influences permission without occupying either endpoint. In a finite table, requiring invariance under each deletion of a nonendpoint makes repeated deletion down to the pair valid. That additional law eliminates this kind of contextual dependence.

For $n$ potential witnesses, present existence needs two values, anonymous attrition with the session's count semantics needs $n+1$, and arbitrary named deletions require $2^n$ when every subset is possible. For two different subsets keep a single name in the symmetric difference by deleting all the others. The future answers differ. Retaining the subset attains the bound. This is the common-future theorem applied to *permission*. [[69–73]]

### The Pivotal Outsider Theorem

On a triangle the common neighbor $Z$ can be pivotal for permitting $AB$ and have exactly the row $C=A\oplus B$ representing their comparison. Causal relevance under deletion gives neither a new participant nor a forced positive edge between the outsider and the comparison. The five-participant controls preserve independent representation after deletion and still disagree on that edge.

For complementary expressions $I,J$ with endpoint profiles 10 and 01, the endpoints themselves distinguish them. This does not settle $D(I,J)$ or make their disagreement set equal to that of $A,B$. In the refinement experiment write $Q=I\oplus J$ and $R=C\oplus Q$. On its stated permission law $P(C,t)=C(t)$, so $R(t)=Q(t)\oplus P(C,t)$. This decoder needs access. The paired eleven-participant examples agree on the internal record yet lose different witnesses. A copy elsewhere and a route to that copy are two distinct resources. [[71–73]]

## 10 / Persistence, parity and routes

### The Schedule Theorem

With three left and three right participants, the three cyclic matchings let everyone meet every eligible partner. They omit every odd permutation. Thus individual possibilities do not compose freely. With four untyped occurrences the three perfect matchings have pairwise disjoint edges. A change can replace everything. In the fully relabeling-invariant untyped model with at least three pairs, the session uses a relabeling fixing the source and moving a target, followed by reciprocal and transitive reachability, to obtain elementary switches. Switches generate all matchings. The left-right model has different symmetry and admits the four-pair translation example on $\mathbb F_2^2$. [[49–51]]

On six untyped participants the 15 pairings fall into six possible schedules of five pairings covering each link once. Each pair of schedules shares one pairing. Suppose every pairing is an admissible state, the current pairing exhausts the state, reachability is an equivalence relation and every participant can meet every other from each state. If each nontrivial change replaces all links, every equivalence class must be a schedule. A partition into disjoint schedules is impossible. At least one relationship must sometimes survive, or the current pairing omits predictive information. Dropping the operating conditions revives the counterexamples.

### The Erased Edge Theorem

An edge belongs to a cycle exactly when deleting it leaves another path between its endpoints. If edge answers are differences of vertex bits, XOR along that path recovers the deleted answer. In an arbitrary comparison table the same path says nothing decisive about a missing independent chord. The six-person enumeration found up to 18 tables with the same complete matching record under the stated partner-change filter. Five freely computed bits can name 18 possibilities. The archived fixed raw comparison test required six. [[52–54]]

On the full binary cube, one stored check bit correcting any single **known-position erasure** must flip across every cube edge. Starting at zero and flipping each occupied coordinate proves it is total parity up to a constant. If no check is stored and the admissible set itself permits such recovery, adjacent cube vertices cannot both occur. Pairing vertices along one coordinate bounds the size by half the cube. A parity class attains that bound.

### The Parity Theorem

A single relationship can change under a reversible equivariant rule on a suitable orbit of tables. Preventing single changes does not by itself force all changes to be even. In a graph, the vector of incident edge-change parities determines total change parity for all edge subsets exactly when the graph is bipartite. On a bipartite graph sum the local parities on one side. On an odd cycle toggling the entire cycle and toggling nothing have identical local parities and opposite global parities. The missing information is exactly one bit. [[55–57]]

An edge flips the two endpoint answers. A consistent bit that flips on **every** positive crossing exists precisely when no odd closed walk occurs. Otherwise the state $(v,p)$ with $p$ the path parity supplies the two-sheet lift. The bit is necessary wherever both parities reach the same vertex and must be reported. This is the combinatorial form of the earlier closure obstruction.

### The Route Theorem

Exchanging $A$ and $B$ leaves the action on the rest undetermined. Both $(AB)$ and $(AB)(CD)$ exchange the pair. Endpoint transpositions around $A\to B\to C\to A$ fix $A$ and act as $(BC)$. Such loops generate all permutations of the other participants, giving $(n-1)!$ possible rooted transformations on a complete exchange system. This counts actions. An unmarked table with the corresponding symmetries can hide them all.

If one instead requires bijections exchanging the endpoints and satisfying $T_{BC}T_{AB}=T_{AC}$ for all triples, choose an origin $O$. The translations $T_{Ox}$ are involutions and their pairwise products are involutions, hence they commute. Evaluation at $O$ is transitive, and a commuting transformation fixing $O$ fixes every point. Products therefore coincide with the unique translation to their value at $O$. This gives an elementary abelian binary group, with $x+y=T_{Ox}(y)$. The direct-route axiom is doing genuine mathematical work. [[58–61]]

### The Silent Exchange Theorem

A literal transposition fixes every outsider-to-outsider entry. A third participant hears the exchange exactly when it distinguishes the endpoints. Adjacent true twins have identical closed neighborhoods and need no such witness. An alternative reversible local update $(u,v)\mapsto(u\oplus v,u)$ cycles the three nonzero patterns and can leave a trace on incident links alone.

A deterministic operation commuting with endpoint exchange must send a symmetric input such as 11 to a symmetric output. If it is bijective and fixes 00, it fixes 11. Differentiating a perfectly shared positive answer requires further structure, for instance an orientation. An incident change, a global return, a closed route and an observable residue thus belong to four distinct tests. [[62–64]]

## 11 / What it means for an interaction to survive

### The Omission Theorem

Compare acting on $(A,B)$ by swap with doing nothing. If the retained answer is $A\oplus B$, both results agree. A distinguished probe that sees a difference can witness a single pulse. A second swap can undo it. “Did anything ever occur?” is a different target from “is the present parity odd?”

For a horizon $H$ consider a detector with injective active updates. Take the $H+1$ histories that idle for $i$ steps and then act for the rest. If two such final states agree, cancel their common injective active suffix. The all-idle prefix and a prefix ending with a nonempty active block agree at that time. Appending the same idle suffix hides the entire block at the horizon. Thus detecting every nonempty block needs $H+1$ states. A counter modulo $H+1$ attains it. If parity is already recorded, the additional register needs $\lfloor H/2\rfloor+1$ states, by the largest same-parity group and the counter that increments on every second pulse. A permanent latch solves the unbounded yes/no question only by allowing an irreversible update. [[74]]

### The Third Witness Theorem

The three-cycle on nonzero endpoint patterns can recur exactly while passing through stages where two internal roles have identical rows. The scheduling test in turn 75 separately asked if the next act remains permitted. Its four-firings criterion belongs to that specific law. Indefinite permission, distinguishable roles and returning to the original table are three different demands.

For a simple symmetric table the transposition $\sigma=(xy)$ preserves the table exactly when every third participant sees $x$ and $y$ alike. An equivariant injective update preserves this test in both directions. Indeed $F(D)=\sigma F(D)=F(\sigma D)$ forces $D=\sigma D$. Dropping injectivity allows a rule based only on whether each participant lies in a triangle, $D'(x,y)=T(x)\oplus T(y)$, to merge many arrangements. The old table can even be changed in a way that keeps all participants identifiable while losing a difference between arrangements. [[75–77]]

### The Outside Record Theorem

On the eight-participant example, the local rule sends $(x,y)$ to $(x\oplus y,x\oplus y)$. Thus 10 and 01 coincide despite sensitivity to both inputs. The complete output in the tested family admits six prior tables of two shapes. Three arbitrary bits recover the labelled input, one computed bit the shape. Under the specified equivariance restriction, individual scalar annotations fail on four mixed cases. Four auxiliary undirected links suffice for all six, and the prior search excluded zero through three for the mixed cases.

Consider the same table law $F$ with a second Boolean table initialized to zero. The erasing realization outputs $(F(D),0)$. A reversible one puts $S=D\oplus M$ and acts by

$$U(D,M)=(D\oplus S\oplus F(S),\ M\oplus S\oplus F(S)).$$

The XOR of the two components stays $S$, so applying the transformation twice cancels it. At $M=0$ the first component is $F(D)$ and the second is $D\oplus F(D)$. The two realizations agree on every visible first output. To infer conservation outside the table would require choosing an extended state law. On subsequent applications the reversible realization can use $M$. Requiring the first component always to evolve by $F$ independently of $M$ is much stronger. [[77–79]]

### The Vanishing Route Theorem

On a decagon, have every vertex write an edge between its two old neighbors. The next table is the off-diagonal Boolean square, evaluated synchronously. All old edges disappear. Two five-cycles result. Repeating the rule alternates between two tables on those components. Every participant can continue executing a rule derived from the present table. The next program is reproducible while the previous program is ambiguous.

In the specified executable family eleven predecessor tables coincide, ten rings and one disconnected arrangement. By `Obelisk.recovery_iff_constant_on_fibres` the previous table needs eleven extra values, or four binary bits. The program for the next step needs none. Under the equivariant auxiliary-edge restriction, the antipodal matching of five links suffices for a ring and the empty auxiliary relation identifies the disconnected case. Symmetry forces coverage of every vertex on the ring, giving the lower bound of five. The matching has returned as a repair to a later loss, by a different argument from neutral flips.

Two edges sharing a vertex do not force a third edge. They define a possible two-step comparison. Choosing distance three instead on the ten-cycle returns the ring after two steps since $3^2=-1\bmod10$. Iterated squaring can double a walk length at each step where its composition semantics apply. That exponential has a different meaning from the cardinality of a report alphabet. [[80–81]]

## 12 / The two ways to lose an arrangement

### The Symmetry Boundary Theorem

Let a group of renamings act on an admissible collection of tables closed under renaming. Let $F$ commute with the action. Then $\operatorname{Aut}(D)\subseteq\operatorname{Aut}(F(D))$. Every symmetry of the input fixes its output. Along an exact periodic orbit these inclusions must all be equalities.

For the complete labelled output to recover the complete input, two requirements are jointly necessary and sufficient, by `Obelisk.recovery_iff_constant_on_fibres`.

1. Every stabilizer stays equal. No new symmetry appears within an orbit of names.
2. Different input orbits map to different output orbits. No distinct shapes become isomorphic.

**Proof.** If $F$ is injective, cancellation gives both assertions. If $F(D)=F(E)$, the second condition gives $E=gD$ for some $g$. Then $g$ fixes $F(D)$ and the first condition makes it fix $D$. Hence $E=D$. The first obstruction can be witnessed by renamed copies of one shape. A counterexample to the second needs genuinely different shapes. [[81–82]]

### The Empty Fibre Theorem

Take all Boolean tables on 19 participants. For distinct $i,j$ propose a link if $D_{ij}=0$ and the two rows have a positive even number of common positive columns. Set the diagonal to zero. Accept the proposal if it introduces no new symmetry, otherwise keep the old table. This is the previous guarded law $F$. Its guard is a global comparison of symmetries. No locality or physical implementation is claimed.

Use arithmetic modulo 19 only to present examples. Write $[a,b,c]$ for the table of links at signed spacings $\pm a,\pm b,\pm c$. Then

$$C=[6,7,8]\longrightarrow A=[1,2,4]\longrightarrow Q=[3,5,6]
\longleftarrow B=[1,4,9].$$

The shapes of $A$ and $B$ differ. All four tables have the same 38 symmetries. The two immediate inputs $A,B$ show the second obstruction in isolation. $A$ never returns, even though $C$ produces it. Failure to return is weaker than having no predecessor.

If $F(D)=C$, rejection would imply $D=C$, impossible because $F(C)=A$. Every rotation and reflection of $C$ must fix $D$. Its entire table therefore depends on nine spacing bits and one diagonal bit, including when the original domain allows directed entries. The proposed new spacings 6, 7 and 8 must all have been absent. Of the remaining 128 inputs only the two diagonal variants of $[1,2,5,9]$ produce all three. Both produce spacing 3 as well. Hence the fibre above $C$ is empty.

The separate minimum test classifies the target versus all 112 raw proposal patterns in the reduced family. Read spacings 3, 6, 7, 8 and accept exactly 0111. Omitting each test admits a proposal matching the other eight spacing bits. The respective near misses are $[3,6,7,8]$, $[7,8]$, $[6,8]$, $[6,7]$. The prior Lean proof establishes this four-probe minimum directly by `Obelisk.recovery_iff_constant_on_fibres`. Four is the cost in that menu. It is not the number of memory bits needed to invert $F$. [[83]]

### The Finite Balance Theorem

For a deterministic map of a finite set into itself let $n_y=|F^{-1}(y)|$. Since $\sum_y n_y=|X|$,

$$\#\{y:n_y=0\}=\sum_{y:n_y>0}(n_y-1).$$

Each excess preimage on the right contributes to the exact deficit on the left. The earlier existence equivalence follows. A full-input recovery collision occurs somewhere if and only if a state has no predecessor somewhere. Neither implication singles out a first physical moment. A cycle can continue forever in both directions within the very same model. On the natural numbers the successor map demonstrates the finite hypothesis.

## 13 / Nine surviving phases and six erased shapes

### The Phase and Shape Theorem

**New synthesis from the archived 19-participant law.** Fix the labelled nine-cycle containing $Q$. Its basin means every table that eventually enters that particular cycle, including the cycle itself. On the loop-free basin the previous guarded update is exactly equivalent, by a bijection of finite sets, to

$$\begin{aligned}
\mathbb Z/9\mathbb Z\times\{0,1,2,3,4,5\}&\longrightarrow\mathbb Z/9\mathbb Z\times\{0,1,2,3,4,5\},\\
(p,j)&\longmapsto(p+1,\tau(j)),\\
(\tau(0),\ldots,\tau(5))&=(0,0,1,1,1,1).
\end{aligned}$$

The first coordinate remembers a position relative to a chosen origin on the travelling cycle. The second is the graph's shape up to relabeling. The names of the four transient source shapes can be permuted. Choosing $Q$ for phase zero is conventional.

**Exhaustiveness.** Any table reaching a cycle state must have the same full symmetry group, by the guard. Its rotations and reflections reduce it to a distance table with an optional constant diagonal. A rejected update is stationary and cannot enter this moving cycle. For a set of spacings $S$, take $L=\{\pm s:s\in S\}$ modulo 19. The complete proposal is the set of $k=1,\ldots,9$ outside $L$ for which $|L\cap(k+L)|$ is positive and even. Enumerate the 1,024 sets, including both diagonal options, and take the inverse closure of the cycle under this proposal.

**Acceptance.** The calculation independently compares the spacing rule to all ordered row intersections. For every candidate it enumerates the automorphisms fixing 0 by extending partial permutations preserving adjacency and common-neighbor counts. Exactly identity and reflection remain. Composing with the 19 translations exhausts the group. Thus every candidate and successor has the same 38 symmetries, so the guard accepts them all. This gives both directions for the basin. No restriction to initially undirected inputs was needed in that argument.

**Shapes.** The following six representatives each have nine images under nonzero multiplication modulo 19, identifying a multiplier with its negative. Each row lists the actual successor for the displayed representative.

| Kind | Spacings | Next table | Steps to the cycle |
|---|---|---|---:|
| 0 | 3, 5, 6 | 1, 2, 8 | 0 |
| 1 | 1, 2, 4 | 3, 5, 6 | 1 |
| 2 | 6, 7, 8 | 1, 2, 4 | 2 |
| 3 | 3, 5, 6, 7, 8 | 1, 2, 4 | 2 |
| 4 | 3, 5, 7, 8 | 1, 2, 4 | 2 |
| 5 | 5, 6, 7, 8 | 1, 2, 4 | 2 |

The six multiplier orbits are disjoint and cover all 54 loop-free states. To see why these are exactly the isomorphism classes, any relabeling between them must normalize their common dihedral group. The translations are its unique subgroup of order 19. Conjugation therefore sends translation by 1 to translation by some nonzero $a$. A permutation $g$ doing this satisfies $g(i+1)=g(i)+a$, so $g(i)=ai+b$. Translations already fix the tables. Multiplication is the entire remaining freedom.

**Coordinates.** Number the cycle by $Q_i=F^i(Q)$. If $D$ first reaches $Q_i$ after $h$ steps, put $p=i-h\bmod9$. For each kind and phase there is exactly one table. Before arrival the remaining distance decreases by one. On the cycle the index advances by one. In both cases $p$ advances by one, and the table above gives $\tau$. This proves the product formula.

**Diagonal extension.** All 54 diagonal variants also occur. A uniform loop can affect the row intersection for $i,j$ only via an old edge between them, which already disqualifies that output edge. No proposal writes a loop. The full basin thus has 108 states with one additional bit mapped to zero by the first update. A loop-free definition of otherness uses the 54-state result.

### The Two Step Memory Theorem

The product formula yields the full minimum repair table. The target is the original labelled table, the record is the present labelled table, and elapsed time is known. Additional symbols may be computed from the original input. Every cost here follows directly from `Obelisk.recovery_iff_constant_on_fibres` by counting distinct inputs within each output fibre.

| Domain and elapsed time | Attained tables | Absent tables | Largest fibre | Minimum fixed bits |
|---|---:|---:|---:|---:|
| Simple, initial | 54 | 0 | 1 | 0 |
| Simple, one step | 18 | 36 | 4 | 2 |
| Simple, two or more steps | 9 | 45 | 6 | 3 |
| With diagonal, initial | 108 | 0 | 1 | 0 |
| With diagonal, one step | 18 | 90 | 8 | 3 |
| With diagonal, two or more steps | 9 | 99 | 12 | 4 |

At one step, nine cycle outputs each have two simple inputs. Nine transient outputs each have four. Thus $9(2-1)+9(4-1)=36$, exactly the number of sources. The largest one-step fibre needs four symbols. The comparison menu 3, 5, 6 at $A$ instead needs three separate yes/no tests. At two steps every surviving output has six simple inputs. The earlier two-choice recovery at $Q$ and four-choice recovery at $A$ were both correct for their own fibres.

**One decoder for every known time.** Retain the initial shape $j$ and, if applicable, the initial loop bit. Subtract elapsed time from the observed phase modulo nine. The retained shape and recovered phase index exactly one original table. For every time at least two, all six original shapes at that phase have the same output. Fewer than six symbols cannot work. The shape tag is itself invariant under renaming, even though it enables recovery of a labelled input together with the labelled output.

**What survives without memory?** The eventual phase partition is the finest information transportable by a reversible factor of this basin. If $u(Fx)=G(u(x))$ and $G$ is injective, equal phases give $F^2x=F^2y$. Cancelling $G^2$ forces $u(x)=u(y)$. Conversely phase itself advances by a permutation. Every such reversible reading therefore factors through phase by the fibre theorem. It is positional information in this labelled basin. An anonymous shape-only observer cannot tell apart the nine relabelings of the cycle.

**What an observer can never add.** Suppose an extended state has surjective projection onto the old states, and its update is itself onto. If projection always commutes with the old update, every old state must have a predecessor, by projecting a predecessor of any lift. The missing fibre of $C$ rules this out. A reversible device can realize the visible rule on a prepared slice as in chapter 11, but sustaining an autonomous projection at every step would require a change of assumptions.

These are written deductions and a fresh finite calculation in `basin.py`. The previous Lean study verifies the law, the sample collision, the source obstruction and finite recovery equivalence. The new basin enumeration and product decomposition have not been formalized in Lean. [[82–84]]

### The Eventual Equality Theorem

There is a general form of the phase calculation. It puts the earliest question about a single exchange and the last question about a first state in the same notation. Take one set $X$ and one total operation $F:X\to X$. Equality is the only test used to form the following relation.

$$x\sim y\quad\Longleftrightarrow\quad\exists n\ge 0,\ F^n x=F^n y.$$

Both sides use the **same** number of applications. Two positions on the same cycle that never coincide at equal times remain distinct. For transitivity take the larger of two witness times. Applying $F$ to representatives induces a map $\bar F$ of the quotient. It is injective because equality of the images after $n$ further applications is equality of the original states after $n+1$ applications.

If $uF=Gu$ with $G$ injective, then $x\sim y$ implies $G^nu(x)=G^nu(y)$, hence $u(x)=u(y)$. Directly by `Obelisk.recovery_iff_constant_on_fibres`, $u$ has a unique decoder from the quotient. Thus this quotient retains **every** reading whose evolution can be injective. This part needs no finiteness.

For finite $X$, the descending chain of images stabilizes at some $X_*=F^h(X)$. The restriction of $F$ to $X_*$ is a permutation. Therefore $x\sim y$ exactly when $F^h x=F^h y$. Earlier equality persists, and later equality cancels back on $X_*$. Each class contains exactly one periodic representative because $F^h$ is bijective there. The quotient is precisely the recurrent part, with its phase preserved. For any desired original answer $T$, after stabilization the necessary and sufficient unrestricted tag alphabet is

$$\max_{C\in X/{\sim}} |T(C)|,$$

where $T(C)$ is the set of answers attained in class $C$. Use the fibre theorem for $R=F^h$. At later known times the same tag suffices since the recurrent part moves bijectively. This also proves the bound is attained simultaneously for all known earlier times by first evolving an earlier record to time $h$.

| Session model | What is identified | What remains |
|---|---|---|
| A single exchange on two alternatives | Nothing at equal times | Both alternatives, exchanged forever |
| A nontrivial constant reset | Every pair after one step | One class |
| Projecting $(s,m)$ to $(s,0)$ as an idempotent update | Histories differing only in the lost bit | The profile, with identity dynamics |
| The guarded rule on the simple 54-state basin | Six shapes per eventual phase | Nine classes with a cyclic permutation |

The projection example deliberately turns a readout into an idempotent update. A readout in isolation is not a law of motion. The theorem accepts any supplied endomap and answers a structural question about it. It does not choose that map from positivity or otherness.

## 14 / The twenty-one requested structures

This is the original list, one by one. The derivations in rows 1 through 14 use a specified finite pairing model. Charge signs and bare otherness do not by themselves stipulate finite multiplicity, neutrality, independent flips, all matchings, or a law of motion. [[19–20]]

| Structure | Strongest warranted conclusion and input |
|---|---|
| 1. Relative distinction | Partner agreement at an occurrence is defined from two pairings. Two signs also admit $(1-q_iq_j)/2$. |
| 2. Closure and recurrence | Fixed perfect matchings are involutions. A product of two on a finite set is a permutation of finite order. This says nothing about the return of an arbitrary table update. |
| 3. Independent components | Superposition gives disjoint alternating cycles. Their sign orientations can be chosen independently. |
| 4. Relative shape | Cycle half-lengths survive relabeling. |
| 5. Complete classification of two-combination structures | The half-length partition is complete for two perfect matchings with unrestricted simultaneous renaming. Extra marks change the equivalence relation. |
| 6. Incidence geometry | Pairs and matchings form a containment structure. |
| 7. Points and lines of a finite geometry | At six labelled occurrences, 15 pairs and 15 matchings give the point-line geometry in chapter 4. |
| 8. Symmetry groups | Renamings preserving a structure form a group. A single matching allows independent pair flips and permutations of the pairs. The full dynamics need not respect every label choice. |
| 9. Minimal-disagreement adjacency | Two different pairings disagree on at least four occurrences. A two-pair switch attains this. Choosing that adjacency is a definable convention. |
| 10. Discrete distance | Shortest paths for that adjacency give $n-c$. |
| 11. Geodesics and multiple intermediates | Successive cycle splitting is shortest. The three midpoints in the six-site example witness nonuniqueness. |
| 12. Symplectic representation | Even subsets modulo global complement give dimension $2n-2$ with the intersection form. |
| 13. Quantum commutation geometry | A symplectic basis identifies the form with Pauli commutation modulo phases on $n-1$ qubits. This does not specify preparations or probabilities. |
| 14. Obstruction to Euclidean realization | Three distinct metric midpoints exclude an isometric Euclidean realization of the stated shortest-path metric. Other embeddings and metrics remain possible. |
| 15. A unique physical metric | Undetermined. Even on a graph, shortest-path and square-root shortest-path metrics agree on unit steps and can disagree beyond them. |
| 16. Continuous space | Undetermined. A fixed finite model has only finitely many configurations. A limit or completion would be another construction. |
| 17. Three spatial dimensions | Undetermined. Four real coordinates summing to zero give a three-dimensional representation. Selecting four sites, real amplitudes and a spatial interpretation adds premises. |
| 18. Physical time | Undetermined. Iteration orders applications once an update is chosen. A duration or clock is absent. |
| 19. Causal direction | Undetermined. The unmarked ordered pair of matchings can be relabeled to its reverse by a one-position rotation on each alternating component. The directed rule in chapter 12 is additional. |
| 20. Gravitational dynamics | Undetermined. No law coupling sources to a varying physical geometry has been derived. |
| 21. Full quantum mechanics | Undetermined. A sign algebra, a fusion ring and a braid representation do not specify the full theory of states, measurements, probabilities and evolution. |

## 15 / What can be removed

There is no single minimal structure independent of the requested task. Here are the smallest objects used in the decisive examples, with the consequence lost when a hypothesis is removed.

| Object or demand | What it buys | Control |
|---|---|---|
| An inhabited carrier | A witness of existence | A singleton has no internal positive pair under irreflexivity. |
| One positive pair in a symmetric, silent-diagonal table | Two distinguishable rows and an encoding of XOR | The two-vertex table lacks a third row realizing their sum. |
| Full Boolean supports on two alternatives | The four readings and complementary exchanges | An unexpanded pair has two elements. |
| Independent neutral sign flips | Matchings and their alternating components | An arbitrary nonempty sign assignment can fail neutrality. |
| Linear completion of comparisons | A third formal question, transvections and an odd triangle | Completion does not supply an accessible participant. |
| A prescribed answer and record | A decidable factorization question in finite cases | The same frequencies determine the side of the boundary and hide the composition. |
| An operational menu and allowed futures | Exact costs of selection, permission and reusable memory | Two histories can agree on every present answer and differ after named deletion. |
| An injected sign or crossing convention | Commutation phases, braid operators and trace experiments | The unsigned four-readings permutations commute. |
| A fixed finite deterministic endomap | Equivalence between a merger and a missing predecessor | Identity has neither. The guarded 19-participant map has both. |
| An injective surviving factor | A reversible observable of the remaining state | The final basin admits phase, while no reversible reading on that basin can separate its six shapes at fixed phase. |

The earliest and latest examples are the same proof with different targets. Given the frequencies, which composition occurred? Given the comparison total, what was the internal parity? Given the new table, which input shape acted? Each answer varies within a fibre that is invisible to the stipulated record. A richer carrier can preserve it. The necessity of carrying it comes from the family of answers one insists on keeping.

This is where the user's direction, “the dualities emerge”, places the burden of proof. The four readings do emerge in the closed Boolean model. Their signed and compositional realizations require identifiable choices. What survives all of those choices is a method for locating the exact missing distinction, proving when it must be carried and showing what can proceed without it.

## 16 / Reading and verification

The dialogue companion contains the public message texts in chronological order, including mid-turn corrections, progress updates, the opening choice prompt and all annotation text. A program read the three message streams in full, indexed every whitespace-delimited word, and kept each message verbatim. Close reading and mathematical review focused on the claims, corrections and supporting evidence. The stored session records split one interrupted request across turns 78 and 79. The final entry is the request for this synthesis. Navigation uses recorded turn numbers. The transcript preserves earlier mistakes and provisional statements so the reader can distinguish a conjecture from a later correction. The screenshot is an attachment to the opening message, outside the word count.

The session is the primary source here. Earlier session reports of other threads, computations, literature and Lean verification are historical evidence. The present work extracted and cross-checked the dialogue, inspected study materials, and performed the independent basin calculation. It did not repeat every old proof, external reference check or fixture. In particular, earlier descriptions of physical and categorical interpretations remain conditional. The worked proofs in this volume explain their own premises.

For direct inspection use `Dialogue.txt` for continuous text, `record.json` for exact message boundaries and source locations, `Turns.tsv` for the per-turn concordance, `Evidence.tsv` for study files and their hashes, and `basin.py` with `basin.json` for the new calculation. The offline reader embeds the book, the diagrams and the exact message texts. In the reader, turn references open the original words. Claims about completed and interrupted turns refer to stored session events through the latest user message.
