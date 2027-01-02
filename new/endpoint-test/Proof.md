# Endpoints without a clock

**Review Codex Sessions · 2 January 2027 · comparison dynamics**

## 1. What does Obelisk actually force?

The whole-change proof at f2ed1048 began with two different profiles. Remove them from the input. Keep the comparison law. Does a distinction follow? Does a particular change follow?

**The first distinction enters at F2.** Self-silence, symmetry and witnessed positivity say $D(a,a)=0$, $D(a,b)=D(b,a)$ and $D(a,b)=1$ for some witnesses. Self-silence forces those witnesses apart. Even their comparison profiles differ at $a$. Drop witnessed positivity and the one-object zero comparison satisfies the other two clauses. All its generated grades and displacements vanish. No initial difference has been derived from indifference.

**The exchange follows.** F7 fuses profiles by XOR. Work on the grade quotient with F8's separating alternating form $B$. Use the same letters for the witness profiles. Put $h=a+b$. Then $h$ is nonzero and $B(h,a)=B(h,b)=1$. The F18 turn gives

$$T_h(x)=x+B(h,x)h,\qquad T_h(a)=b,\qquad T_h(b)=a.$$

This requires no ordering. The two-port model with the off-diagonal ones is minimal by F2. Its grades are $0,a,b,h$. The turn fixes $0,h$ and exchanges $a,b$. Its one undivided action needs no proper intermediate. For example, $h$ as a proposed intermediate introduces $B(h,-)$ readings $1,0,1$ even though the ends agree. More generally a third grade cannot preserve every linear silence of the pair. Its offset from the first end would have to lie in $(h^\perp)^\perp=\langle h\rangle$.

**No temporal choice follows.** The turn itself preserves $B,h,T_h$ and the unordered pair, while interchanging its members. A relabeling-equivariant choice of a first member would have to be fixed by this exchange. Neither is. Even with fixed names the two opposite histories have identical symmetric records. This last statement uses only F15. A decoder receiving identical inputs cannot give distinct required answers.

\newpage

## 2. Derive all possible ends without choosing one

In the F12 formulation the cases are grades of a finite even rank $r\ge2$. The action is one given nonidentity turn $T$. By the act-identity argument its nonzero displacement $h$ is unique. This uses the entire mathematical map. Acquiring that map could be costly. No recipient or history is supplied.

There are $2^{r-1}$ unordered pairs with offset $h$. Each gives the same differences $B(z,h)$ on every linear question $B(z,-)$. Even $\{0,h\}$ fits, but both of those grades are fixed. The pairs that $T$ actually exchanges have $B(h,x)=1$. This cuts the count in half to

$$m=2^{r-2}.$$

**Intrinsic extraction.** In the finite question algebra $A=\mathbb F_2^V$ use F7 and F9 pointwise. Consider the operator

$$N(f)=f+f\circ T.$$

It has square zero, since $T^2=I$ in characteristic two. Its image consists precisely of indicators of unions of exchanged pairs. Indeed it vanishes on fixed grades and takes equal values on the two grades of any exchange. Conversely, choose one representative per desired pair in a proof of surjectivity and use their indicator as $f$. Thus the image is closed under product. Its minimal nonzero elements under $uv=u$ are **exactly the pair indicators**. No representative is needed to define this family.

There is an independent recovery from silence. The kernel $S$ consists of the questions constant on each orbit. A unital subalgebra between $S$ and $A$ splits some set of pairs. Any question splitting a pair can be multiplied by its indicator in $S$ to isolate one grade. XOR then isolates the other. This proves that the interval has $2^m$ members, and each maximal proper member leaves exactly one pair unresolved.

For $r\ge4$ there is no equivariant selection of one of the $m$ pairs from the unmarked turn. Given $x$ in one and $y$ in another, replace $y$ by $y+h$ if necessary to get $B(x,y)=1$. Then $T_{x+y}$ fixes $h$ and sends $x$ to $y$. The stabilizer is transitive. The counts and symmetry extend the use of f2ed1048, sections 7 and 8. The image and silence arguments recover the entire family.

\newpage

## 3. When does a scalar response have two ends?

Forget even the turn. Take a finite set $X$ of separated profiles and its full Boolean algebra of questions. Give a nonzero XOR-linear response $L$ with $L(1)=0$. This is a hypothesis on a mathematical response, without any promise of endpoints.

**Endpoint criterion.** There is a unique unordered pair of distinct profiles $x,y$ with $L(f)=f(x)+f(y)$ for every question if and only if

$$L(f)=L(g)=0\quad\Longrightarrow\quad L(fg)=0.$$

Necessity follows by equality of the two values of each question at the ends. For sufficiency choose any $p$ with $L(p)=1$ and define

$$U(f)=L(pf),\qquad W(f)=L((1+p)f).$$

Both are additive, take 1 to 1 and sum to $L$. Write $a=U(f)$ and $b=U(g)$. The questions $pf+ap$ and $pg+bp$ are silent. Multiply and apply the criterion. Since $p^2=p$,

$$0=U(fg)+bU(f)+aU(g)+ab=U(fg)+ab.$$

The same argument works for $1+p$. Thus both responses preserve conjunction. Such a response must be evaluation at one point. The singleton indicators sum to 1, so at least one is positive. Two cannot be positive because their product is zero. Every question is a sum of these indicators.

Since $U(p)=1$ and $W(p)=0$, the points are different. For any representation by two evaluations, exactly one evaluates $p$ to 1 and that evaluation is forced to equal $L(p\,\cdot)$. This proves uniqueness up to exchange. Replacing $p$ by $1+p$ reverses the labels at will.

**Independent check.** Write $L$ as the parity of its supported singleton indicators. Its support has even positive size. For size at least four choose three supported points $i,j,k$. The indicators of $\{i,j\}$ and $\{j,k\}$ are silent while their product is positive. Only size two survives. This also shows why additive closure alone is too weak. The Lean proof verifies the multiplicative construction, the finite evaluation step and the obstruction to temporal decoding.

\newpage

## 4. Why the turn cannot select a scalar witness

Return to the turn. Require $L$ to vanish on all turn-invariant questions. This explicit compatibility condition implies silence on constants. Write $D_i(f)$ for the XOR of $f$ on pair $i$. The image proof shows that every compatible additive response has a unique representation

$$L_w(f)=\sum_{i=1}^m w_i D_i(f),\qquad w\in\mathbb F_2^m.$$

Indeed $N$ is onto the pair indicators with kernel $S$. A response vanishing on $S$ factors uniquely through it. Agreement with all linear differences $B(z,h)$ is equivalent to $w$ having odd weight. Every pair gives the same linear difference and some such difference is positive. Exactly $2^{m-1}$ possibilities survive. Exactly $m$ come from one pair.

**An obstruction stronger than failure to choose a pair.** An invariant compatible scalarization must have equal coefficients by transitivity. For $r\ge4$ both the empty and full masks have even weight. Thus the unmarked turn admits no invariant compatible scalarization agreeing with the linear differences, even allowing arbitrary mixtures. The vector of all changes remains perfectly well defined.

**Smallest failure.** Rank two has one exchange. In rank four use two independent alternating planes on the binary masks $1,2,4,8$, pairing $1$ with $2$ and $4$ with $8$. Take $h=1$. The pairs in chart order are

$$\{2,3\},\quad\{10,11\},\quad\{6,7\},\quad\{14,15\}.$$

The last pair alone and the parity of the first three agree on every quadratic and linear question. Use $p=B(2,-)$, $q_1=B(4,-)$ and $q_2=B(8,-)$. The two responses both report 1 on each of $p,pq_1,pq_2$. They give 1 and 0 respectively on $pq_1q_2$. In the three-pair case $p(1+q_1)$ and $p(1+q_2)$ are silent, yet their conjunction singles out one supported side. These are native Boolean constructions on supplied readings. A mixture is an alternative scalar report. No extra physical process is inferred.

\newpage

## 5. Exact acquisition and verification

**Access contract.** Fix $h$, a stable compatible odd $L_w$, and the ability to prepare a Boolean question $f$ and receive its one-bit response. No vector, individual endpoint reading, or mask is returned. The contract assumes noiseless access to the same functional. It is stronger than possession of a turn. All counts are worst-case deterministic.

Put $d=r-2$, so $m=2^d$. Choose $p=B(t,-)$ with $B(t,h)=1$ and let $q_j=B(z_j,-)$ for a basis of $h^\perp/\langle h\rangle$. The $q_j$ are constant on pairs and label them bijectively. Equal labels on two moving grades force their difference into $(h^\perp)^\perp$. On a pair $p$ toggles. Hence $f=p\,g(q)$ has difference mask $g$ on the labels. All parity queries on $w$ are available under this contract.

**Promised pair.** Exactly $d$ questions $pq_j$ identify it, meeting the counting bound. A single bit tied independently to which member preceded the other would settle the two opposite orders if such an order is given to exist. No number of symmetric readings supplies that bit.

**Certify and identify.** On any accepting leaf of a deterministic tree, the answers and known odd parity cut out an affine space of masks. Correct identification with rejection of all mixtures requires dimension zero there. Thus $m-1$ questions are necessary. Reading all but one coordinate suffices.

**Decision only.** An accepting affine space has at most two units. Three distinct units force their sum, of weight three, into that space. Hence at least $m-2$ questions are needed for $d\ge2$. Group labels in doublets differing only in the last bit. Learn all doublet parities using $m/2-1$ queries and known total parity. Reject unless exactly one doublet is odd. Inspect one coordinate in each even doublet, rejecting if any is positive. The odd doublet has exactly one unit. This attains $m-2$.

With fixed nonadaptive queries, any nonzero invisible even vector must translate the unit set to itself. Weight two fails on a unit outside its support and larger weights fail on every unit. Thus fixed decision costs $m-1$. For $r=2$ all three tasks cost zero.

\newpage

## 6. Exact preparation costs

Allow XOR, constants and linear probes as inputs. Price F9 conjunction gates separately from scalar calls. Take $d\ge2$. Write $M_J(q)=\prod_{j\in J}q_j$. Across all pair labels the $m$ squarefree monomials are a basis by triangular evaluation on subsets. A query $pM_J$ costs $|J|$ ANDs.

**Degree barrier.** On moving grades use the affine coordinates $(p,q)$. Taking the difference on the pair removes $p$ from every term containing it and kills the rest. An input of degree $s$ gives a mask of degree at most $s-1$. Every mask of degree less than $d$ has even truth-table parity. Therefore an odd mask $w$ and its complement have identical responses to all questions of degree at most $d$. A unit and its complement have opposite verdicts. Degree $d+1=r-1$ is necessary and sufficient.

A Boolean circuit with $k$ ANDs has degree at most $k+1$. Replace the first AND by a fresh bit, apply induction, multilinearize, then substitute its quadratic expression. Each monomial gains at most one degree. A query yielding mask degree $j$ needs at least $j$ ANDs.

**Separate preparation.** Identification with rejection needs full row rank including the known constant. At each level $j=1,\ldots,d$, at least $m-\sum_{i<j}\binom di$ independent rows must have degree at least $j$. Summing gives a cost of $dm/2$, attained by all nonconstant monomials. For decision a full accepting leaf costs at least as much. A dimension-one accepting leaf has two units differing in one or more label bits. Its rows lie in the hyperplane of functions equal there. Among masks of degree below $j$ this condition removes one dimension for every $j\ge2$, since a linear bit separates the two labels. Only $j=1$ saves a row. The lower bound is $dm/2-1$.

**Attainment.** Read all nonconstant monomials on the first $d-1$ bits. Invert their subset sums with total parity to find the odd doublet $b$ or reject. Then read $q_d(M_J(q)+M_J(b))$ as masks for all nonempty subsets of the first bits. These span every high-side test zero at $b$. The cost omits exactly the last degree-one mask. Accept if all second-stage answers vanish.

\newpage

## 7. Resource ledger and limits of the conclusion

With shared preparation, compute the signals $pM_J$ from smaller subsets with one new AND each. For adaptive decision retain first-stage signals and apply $q_d$ to $pM_J+M_J(b)p$. Each additional gate creates at most one new independent difference mask, since all input linear masks are constant. The sharp shared costs equal the respective scalar counts. These count logical gates to prepare the question circuits. Applying a circuit on two separately acquired sides can require two evaluations. A physical call price is unknown.

| Rank eight with known turn | Calls | ANDs, fresh | ANDs, shared |
|:---|---:|---:|---:|
| Identify a promised pair | 6 | 6 | 6 |
| Decide, adaptive | 62 | 191 | 62 |
| Decide, fixed | 63 | 192 | 63 |
| Certify and identify | 63 | 192 | 63 |

An accepting leaf for promised identification must also have $d$ informative rows on its path in the worst case by counting, each needing an AND. With sharing, $k$ gate masks permit at most $2^k$ different signatures on a fixed menu. Adaptively a dependent query cannot branch given earlier gate values if those are already queried. More generally expose each new gate's parity to a stronger simulator, one bit per gate. All outputs are XORs of exposed bits and constants. This proves the same lower bound.

Gaussian elimination constructs the chart in $O(r^3)$ bit operations and $O(r^2)$ storage with a supplied pairing. With raw basis readings each linear form uses at most $r-1$ XORs. Subset inversion uses $O(dm)$ bit operations and $O(m)$ bits. Sharing can retain $O(m)$ intermediate signals per input. These bounds exclude obtaining the pairing or a stable response in the first place.

**Scope.** Finite separating probes generate the full question algebra with a unit by point indicators. Without a unit they generate the functions vanishing at zero. Restriction to moving grades supplies a local unit $B(h,-)$. All constructive turn tests can use it. F9 still requires joint availability. F14 through F17 distinguish agreement on records from realization. F20 supplies no temporal witness here. An extra asymmetric configuration can label roles. Neither a role convention nor an odd scalar oracle follows from the naked turn.
