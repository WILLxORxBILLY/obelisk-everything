# REP-001 — A faithful exterior-algebra realization of a supplied ball

## Status, authority, and dependency scope

This is a concrete representation calculation for a supplied operational ball. It does not reconstruct that ball from arbitrary agent dynamics. The inner product below is an output to be supplied by the separate operational reconstruction, rather than a Hilbert-space premise in that reconstruction. The complex Hilbert space is constructed only after the ball has been specified.

The 10 December 2026 orientation, `upload/ORIENTATION(2).md`, is authoritative steering. It identifies existing information-to-Clifford, composition, and SymTFT developments in `WILLxORxBILLY/obelisk-v6`. This note neither assesses gaps in that repository nor makes a novelty claim. Comparison with its named modules and closed routes belongs to the baseline inspection and source integration. The finite-dimensional proofs here are self-contained and do not depend on an uninspected repository theorem.

**Named inputs inspected in this route:**

| Input | SHA-256 | Use here |
|---|---|---|
| `representation-research-1/target-contract.md` | `2dc2bd73dd18eabf15f9bb8bac76fc355d54cf4b6c4e6647e7d1f9433c3f3b5e` | Assigned conditional representation task and scope |
| `boundary-orthogonality-theorems.md` | `28b3e18c6b09f3f0ddc719361e41f5199eb6787866e6fc526b2667fba8beae54` | Preceding scalar-compression and known-sector entropy statements, reconstructed below |
| `boundary-composition-theorems.md` | `bfc7954b46f27b761a4b8c4a2bb30cb2725d4d1abbb7356951fe05808f4c0f41` | Context for distinguishing shared geometry from parallel products; no theorem imported |
| `stochastic-boundary-information.md` | `20425265e9e775923c6aa4e29eafeef3f0e60f5208eb6074942e1f897213248f` | Background distinction between boundary information and full-state information; no theorem imported |
| `upload/ORIENTATION(2).md` | `0ce205d05bee12683e3dc8b4982ff83a8ca99e14187d51f9feb731f85785b971` | Updated repository orientation and restraint on attribution |

The first input's hash identifies the version actually read, rather than any later integration edits. No simulation, numerical experiment, canonical repository edit, author verdict, or review verdict is used. The note's eventual frozen hash must be recorded outside its own bytes, to avoid a self-referential checksum.

## 1. Exact operational input

Let \(V\) be a finite-dimensional real inner-product space with

\[
d=\dim V\geq1,\qquad E=\mathbb R\oplus V,
\qquad K=\{(t,x):t\geq\|x\|\}.
\]

The order unit functional is \(u(t,x)=t\). The normalized state space is

\[
\Omega=\{(1,x):\|x\|\leq1\}.
\]

For a unit vector \(n\in V\) and \(a\in\{+1,-1\}\), define

\[
p_{n,a}=(1,an),\qquad
e_{n,a}(t,x)=\frac{t+a\langle n,x\rangle}{2}.
\tag{1}
\]

The primitive repeatable instruments considered here are positive linear maps on unnormalized states with outcome effects \(e_{n,a}\). The primitive reversible operations are

\[
R_g(t,x)=(t,gx),\qquad g\in O(V).
\tag{2}
\]

Probabilistic choice, outcome coarse-graining, finite sequential composition, and classical control by previous declared outcomes and settings are allowed. The control policy is part of the protocol. No arbitrary additional positive transformation or joint-system operation is assumed to belong to this generated class.

### All affine effects are already representable

Every real linear functional on \(E\) has a unique form

\[
f_{s,y}(t,x)=st+\langle y,x\rangle.
\]

It is positive on \(K\) if and only if \(s\geq\|y\|\): sufficiency follows from Cauchy–Schwarz, and necessity follows by testing \((1,-y/\|y\|)\) when \(y\ne0\). Consequently,

\[
0\leq f_{s,y}\leq u
\quad\Longleftrightarrow\quad
\|y\|\leq s\leq1-\|y\|.
\tag{3}
\]

An affine functional on the normalized ball extends uniquely in this way. These effects need no additional no-restriction postulate if all the tests (1), classical randomization, and deterministic acceptance/rejection are already available. Indeed, with \(r=\|y\|>0\) and \(n=y/r\),

\[
f_{s,y}=(s-r)u+2r e_{n,+}.
\tag{4}
\]

This is implemented by choosing deterministic acceptance with probability \(s-r\), the \(+\) outcome of the \(n\) test with probability \(2r\), and deterministic rejection with probability \(1-s-r\). These three nonnegative probabilities sum to one. For \(y=0\), use acceptance probability \(s\).

### Repeatability fixes the boundary instrument

Let \(J_{n,a}:E\to E\) be positive, have probability functional \(uJ_{n,a}=e_{n,a}\), and be repeatable in the operational sense

\[
e_{n,a}(J_{n,a}z)=u(J_{n,a}z)
\qquad(z\in K).
\tag{5}
\]

For \(J_{n,a}z=(t',x')\in K\), (5) says

\[
a\langle n,x'\rangle=t'\geq\|x'\|.
\]

Cauchy–Schwarz forces \(x'=t'an\); if \(t'=0\), positivity also gives \(x'=0\). Therefore

\[
\boxed{J_{n,a}=I_{n,a},\qquad
I_{n,a}(t,x)=e_{n,a}(t,x)(1,an).}
\tag{6}
\]

The equality first holds on \(K\), which spans \(E\), so it holds as a linear-map identity. Conversely, (6) is positive, has the required probability functional, and is repeatable. This is uniqueness of the map on the operational state space; it is not uniqueness of a quantum instrument on an enlarged carrier.

The nonselective operation is

\[
I_{n,+}+I_{n,-}:(t,x)\longmapsto
(t,\langle n,x\rangle n).
\tag{7}
\]

## 2. Build the Hilbert space and its Clifford operators

Complexify \(V\) to \(V_{\mathbb C}\), with the Hermitian inner product extending the given real inner product. Define

\[
\mathcal H=\bigoplus_{k=0}^{d}\Lambda^k V_{\mathbb C},
\qquad D=\dim_{\mathbb C}\mathcal H
=\sum_{k=0}^{d}\binom dk=2^d.
\tag{8}
\]

The exterior powers carry the inner product for which wedges of an orthonormal basis are orthonormal. For real \(v\in V\), let \(c(v)\) be exterior multiplication by \(v\) and let \(a(v)=c(v)^*\). On a decomposable \(k\)-vector,

\[
a(v)(w_1\wedge\cdots\wedge w_k)
=\sum_{j=1}^{k}(-1)^{j-1}\langle v,w_j\rangle
w_1\wedge\cdots\widehat{w_j}\cdots\wedge w_k.
\tag{9}
\]

The inner-product expression is understood with its Hermitian extension when the \(w_j\) are complex. Formula (9), linearity, and the alternating wedge product give

\[
\begin{aligned}
c(v)c(w)+c(w)c(v)&=0,\\
a(v)a(w)+a(w)a(v)&=0,\\
a(v)c(w)+c(w)a(v)&=\langle v,w\rangle I.
\end{aligned}
\tag{10}
\]

For example, in the last equality the first contraction term is \(\langle v,w\rangle\) times the original wedge, and all remaining contraction terms cancel the terms with the opposite order. The second equality is the adjoint of the first. Thus (10) is a consequence of the construction, rather than an assumed relation in the operational input.

Set

\[
\Gamma(v)=c(v)+a(v).
\tag{11}
\]

This is a real-linear self-adjoint operator family satisfying

\[
\boxed{\Gamma(v)\Gamma(w)+\Gamma(w)\Gamma(v)
=2\langle v,w\rangle I,\qquad
\Gamma(v)^2=\|v\|^2 I.}
\tag{12}
\]

Let \(Z\) be parity, equal to \((-1)^kI\) on \(\Lambda^kV_{\mathbb C}\). Both creation and annihilation change parity, so

\[
Z\Gamma(v)Z=-\Gamma(v).
\tag{13}
\]

For \(v\ne0\), (12) and (13) show that the spectrum of \(\Gamma(v)\) consists of \(\pm\|v\|\), with equal multiplicities \(D/2\). Parity gives a bijection between the two eigenspaces. In particular,

\[
\operatorname{Tr}\Gamma(v)=0.
\tag{14}
\]

Taking traces in (12) and using cyclicity gives

\[
\operatorname{Tr}(\Gamma(v)\Gamma(w))
=D\langle v,w\rangle.
\tag{15}
\]

These arguments apply also to \(d=1\); no second perpendicular vector is needed to establish the trace identity or balanced eigenspace dimensions.

### Lemma G: every PSD correlation matrix has a balanced finite realization

Let \(m\geq1\), and let \(G\) be a real symmetric positive-semidefinite \(m\times m\) matrix with \(G_{ii}=1\). There exist self-adjoint involutions \(A_1^G,\ldots,A_m^G\) on the fixed Hilbert space \(\Lambda^\bullet\mathbb C^m\), of dimension \(2^m\), such that

\[
\boxed{\{A_i^G,A_j^G\}=2G_{ij}I,\qquad
\operatorname{Tr}A_i^G=0.}
\tag{G1}
\]

Each involution has \(+1\) and \(-1\) eigenspaces of dimension \(2^{m-1}\). In particular, they are proper sharp binary observables.

**Proof.** By the real symmetric spectral theorem, choose a real \(m\times m\) matrix \(B\) with \(B^TB=G\), for example the positive-semidefinite square root of \(G\). Its columns \(n_i\in\mathbb R^m\) satisfy \(\langle n_i,n_j\rangle=G_{ij}\), and \(G_{ii}=1\) makes every \(n_i\) a unit vector. Apply (8)–(15) with \(V=\mathbb R^m\), and set \(A_i^G=\Gamma(n_i)\). Equations (12)–(15) prove all assertions. Singular \(G\) causes no difficulty; the vectors can lie in a proper subspace. The same construction can instead use \(\mathbb R^{\operatorname{rank}G}\), but the uniform dimension \(2^m\) works for every such \(G\). \(\square\)

Consequently, if \(G\) and \(H\) are two different PSD unit-diagonal completions of the same partial matrix, the direct-sum family

\[
A_i=A_i^G\oplus A_i^H
\quad\text{on}\quad
\Lambda^\bullet\mathbb C^m\oplus\Lambda^\bullet\mathbb C^m
\tag{G2}
\]

is balanced and satisfies

\[
\frac{\{A_i,A_j\}}2
=G_{ij}I_{2^m}\oplus H_{ij}I_{2^m}.
\tag{G3}
\]

Every common specified entry therefore gives the prescribed scalar anticommutator. Any entry where the two completions differ gives a nonscalar anticommutator in this same actual-operator realization. This conclusion only needs the two stated completions; it makes no automatic gluing claim for arbitrary families of operators.

## 3. State and effect representations

Define the state embedding and the effect embedding by

\[
\boxed{\Phi(t,x)=\frac{tI+\Gamma(x)}{D},\qquad
\Psi(f_{s,y})=sI+\Gamma(y).}
\tag{16}
\]

For \(x\ne0\), the two eigenvalues of \(\Phi(t,x)\) are

\[
\frac{t+\|x\|}{D},\qquad
\frac{t-\|x\|}{D},
\tag{17}
\]

each with multiplicity \(D/2\). For \(x=0\), every eigenvalue is \(t/D\). Therefore

\[
\boxed{\Phi(t,x)\geq0\iff(t,x)\in K,\qquad
\operatorname{Tr}\Phi(t,x)=t.}
\tag{18}
\]

Thus \(\Phi\) is an order embedding: it identifies \(K\) with the intersection of the full positive-semidefinite cone and its real linear image. It is injective because trace first recovers \(t\), and then (12) recovers \(x\) from \(\Gamma(x)\). Equivalently, for an orthonormal basis \(v_1,\ldots,v_d\),

\[
x_j=\operatorname{Tr}\bigl(\Gamma(v_j)\Phi(t,x)\bigr).
\tag{19}
\]

The same spectral argument shows

\[
\Psi(f)\geq0\iff f\geq0\text{ on }K,
\qquad
0\leq\Psi(f)\leq I\iff0\leq f\leq u.
\tag{20}
\]

From (14)–(15),

\[
\boxed{\operatorname{Tr}\bigl(\Psi(f_{s,y})\Phi(t,x)\bigr)
=st+\langle y,x\rangle=f_{s,y}(t,x).}
\tag{21}
\]

All affine effects, all their probabilities, and all probabilistic preparation mixtures are consequently represented exactly. The assertion is an ordinary order embedding of finite-dimensional real ordered spaces; it is not a complete-order assertion selecting a tensor product.

For the designated binary test, define

\[
P_{n,a}=\Psi(e_{n,a})=\frac{I+a\Gamma(n)}2.
\tag{22}
\]

These are complementary orthogonal projections, each of rank

\[
r_0=D/2=2^{d-1}.
\tag{23}
\]

The operationally pure state \(p_{n,a}\) has representative

\[
\Phi(p_{n,a})=\frac{2}{D}P_{n,a}
=\frac{P_{n,a}}{r_0}.
\tag{24}
\]

It is the maximally mixed density operator on the indicated sector. It is a Hilbert-space pure state only when \(d=1\). No identification of operational purity with carrier purity is made.

## 4. Exact instrument intertwining

The Clifford relation implies the compression identity

\[
\boxed{P_{n,a}\Gamma(x)P_{n,a}
=a\langle n,x\rangle P_{n,a}.}
\tag{25}
\]

To see this, sandwich
\(\Gamma(n)\Gamma(x)+\Gamma(x)\Gamma(n)
=2\langle n,x\rangle I\)
between \(P_{n,a}\), and use
\(\Gamma(n)P_{n,a}=aP_{n,a}\).

The completely positive, trace-nonincreasing quantum branch

\[
\mathcal L_{n,a}(A)=P_{n,a}AP_{n,a}
\tag{26}
\]

then satisfies

\[
\begin{aligned}
P_{n,a}\Phi(t,x)P_{n,a}
&=\frac{t+a\langle n,x\rangle}{D}P_{n,a}\\
&=\frac{e_{n,a}(t,x)}{D}(I+a\Gamma(n))\\
&=\Phi\bigl(I_{n,a}(t,x)\bigr).
\end{aligned}
\tag{27}
\]

In particular,

\[
\boxed{\mathcal L_{n,a}\Phi=\Phi I_{n,a}.}
\tag{28}
\]

This is an identity of unnormalized linear maps, including zero-probability branches. It implies the normalized update whenever the branch probability is nonzero, without introducing any convention on a null event.

## 5. Every orthogonal transformation has an exact unitary implementation

For \(g\in O(V)\), its complexification \(g_{\mathbb C}\) is unitary. Define

\[
U_g=\bigoplus_{k=0}^{d}\Lambda^k g_{\mathbb C}.
\tag{29}
\]

It is unitary, and the functorial identity for exterior powers gives the exact group law

\[
\boxed{U_gU_h=U_{gh},\qquad U_I=I,\qquad U_g^*=U_{g^{-1}}.}
\tag{30}
\]

Exterior multiplication satisfies

\[
U_gc(v)U_g^*=c(gv).
\]

Taking adjoints gives the corresponding annihilation identity; hence

\[
\boxed{U_g\Gamma(v)U_g^*=\Gamma(gv).}
\tag{31}
\]

Consequently,

\[
\operatorname{Ad}_{U_g}\Phi=\Phi R_g,
\qquad
U_gP_{n,a}U_g^*=P_{gn,a}.
\tag{32}
\]

This covers all of \(O(V)\), including orientation-reversing elements, and has no projective phase ambiguity. It is a chosen nonminimal realization. It is faithful as a representation of \(O(V)\) because its degree-one summand is \(g_{\mathbb C}\) itself. The determinant sign simply acts in the top exterior degree; it does not obstruct (30).

For completeness, normalized cone automorphisms of this ball also have precisely the form (2). Their restrictions to \(t=1\) are affine automorphisms of the unit ball. Such an automorphism fixes its center: a bounded centrally symmetric body has a unique center, since two distinct centers would make it invariant under a nonzero translation. Its affine translation term therefore vanishes. Its linear part maps the unit ball onto itself, preserves the norm, and preserves the inner product by polarization. No larger reversible group is asserted without a different operational definition of reversibility.

## 6. Generated finite and adaptive protocols are preserved exactly

Take any finite protocol built from preparations, the instruments (6), reversibles (2), finite classical randomization, and sums of branches. A terminal affine effect may also be applied. For each history \(h\), let \(T_h:E\to E\) be its unnormalized operational branch map. Replace each primitive by (26) or unitary conjugation (32), and make the same classical choices; denote the resulting completely positive branch map by \(\mathcal A_h\).

Induction over the protocol tree gives

\[
\boxed{\mathcal A_h\Phi=\Phi T_h.}
\tag{33}
\]

The induction uses (28) and (32) for a new primitive, linearity for randomization or coarse-graining, and the elementary rule

\[
\mathcal A_2\Phi=\Phi T_2,\quad
\mathcal A_1\Phi=\Phi T_1
\quad\Longrightarrow\quad
\mathcal A_2\mathcal A_1\Phi=\Phi T_2T_1.
\]

Thus for normalized \(z\),

\[
\Pr(h\mid z)=u(T_hz)
=\operatorname{Tr}\bigl(\mathcal A_h\Phi(z)\bigr),
\tag{34}
\]

and a terminal effect \(f\) gives

\[
f(T_hz)
=\operatorname{Tr}\bigl(\Psi(f)\mathcal A_h\Phi(z)\bigr).
\tag{35}
\]

For an adaptive protocol, the next operation and any randomized setting probabilities are functions of the declared history. Apply the induction separately on each history with those same choices. Equations (33)–(35) preserve the entire joint law, including settings, outcomes, branch stopping, and final effects. Conditional probabilities agree whenever the conditioning event has positive probability. This establishes all finite depths and all finite adaptive histories; no infinite-horizon convergence assertion is required.

### Operational faithfulness, including maps

The normalized states span \(E\): they include \((1,0)\), and their differences supply every direction \((0,v)\). The effects separate \(E\), since \(u\) detects the first coordinate and the directional tests detect the second.

Therefore two operational maps \(T,T'\) are equal if and only if

\[
f(Tz)=f(T'z)
\quad\text{for all }z\in\Omega\text{ and all allowed terminal effects }f.
\tag{36}
\]

If \(T\ne T'\), some normalized input gives a nonzero difference, and a separating effect supplies a finite experiment distinguishing them. For instruments, retain the branch label as well. The construction is thus faithful on observable operational maps, and not just on a single list of transition probabilities.

Different descriptions of a protocol can induce the same map \(T\). Their full quantum superoperators need not be equal away from \(\Phi(E)\). The invariant representation is the restriction to \(\Phi(E)\), or equivalently the quotient of generated quantum maps by equality of observable action. No well-defined injective choice of a full quantum extension for every operational equivalence class is silently asserted.

## 7. The full carrier has an exact boundary quotient

The scope of hidden states can be made stronger and more precise than preservation on the chosen image alone. For every Hermitian carrier operator \(A\), define

\[
q(A)=\left(\operatorname{Tr}A,
\sum_{j=1}^{d}\operatorname{Tr}(A\Gamma(v_j))v_j\right),
\tag{37}
\]

where \(v_1,\ldots,v_d\) is any orthonormal basis of \(V\). The vector is basis independent because its pairing with \(v\) is \(\operatorname{Tr}(A\Gamma(v))\).

If \(A\geq0\), then for every unit \(v\),

\[
\left|\operatorname{Tr}(A\Gamma(v))\right|
\leq\operatorname{Tr}A,
\]

because \(-I\leq\Gamma(v)\leq I\). Taking the supremum over \(v\) gives \(q(A)\in K\). Equations (14)–(15) give

\[
\boxed{q\Phi=\operatorname{id}_E.}
\tag{38}
\]

Thus every full carrier density has a well-defined boundary state, and every boundary state has the canonical density representative (16).

For every Hermitian \(A\), cyclicity and (25) give

\[
\begin{aligned}
\operatorname{Tr}(P_{n,a}AP_{n,a})&=e_{n,a}(q(A)),\\
\operatorname{Tr}(P_{n,a}AP_{n,a}\Gamma(v))
&=a\langle n,v\rangle e_{n,a}(q(A)).
\end{aligned}
\]

Likewise (31) yields the reversible identity. Therefore

\[
\boxed{q\mathcal L_{n,a}=I_{n,a}q,
\qquad q\operatorname{Ad}_{U_g}=R_gq.}
\tag{39}
\]

The same induction as above proves, for every generated branch,

\[
\boxed{q\mathcal A_h=T_hq.}
\tag{40}
\]

Also \(\operatorname{Tr}(\Psi(f)A)=f(q(A))\). Consequently two full carrier density operators are indistinguishable by every allowed finite adaptive boundary protocol if and only if they have the same \(q\). Sufficiency follows from (40); necessity follows from the separating first-step tests. This is exact operational equivalence, not a claim that the full densities coincide.

On generated quantum maps, equality of restriction to \(\Phi(E)\) is equivalent to equality of their \(q\)-observable action on all Hermitian inputs. Indeed, both are equivalent to equality of the induced \(T\), by (38) and (40). This quotient respects mixture and composition.

### Arbitrary states within a known source sector

If \(\rho\geq0\), \(\operatorname{Tr}\rho=1\), and

\[
\rho=P_{n,a}\rho P_{n,a},
\]

then (25) implies

\[
\boxed{q(\rho)=(1,an).}
\tag{41}
\]

All density operators in that sector therefore produce the same complete boundary-record law for every declared protocol. For \(d>1\) this includes many distinct mixed and pure densities. They can carry internal information which the allowed boundary observations do not resolve.

The qualification on the controller is essential. If a hidden label \(Z_0\) changes only the preparation within a fixed \(q\)-fiber, and the policy selects settings by the same history-dependent rule independent of \(Z_0\), then the complete observed record has the same conditional law for every \(Z_0\). If the controller instead chooses its setting using \(Z_0\), the displayed setting can itself reveal \(Z_0\). That changes the protocol input and lies outside the claimed indistinguishability premise. Full-state Markovianity is neither assumed to imply this boundary sufficiency nor inferred from it.

### Explicit nonuniqueness of full quantum implementations

The boundary map (6) also has the measure-and-prepare extension

\[
\mathcal C_{n,a}(A)
=\operatorname{Tr}(P_{n,a}A)\frac{P_{n,a}}{r_0}.
\tag{42}
\]

This is completely positive and trace-nonincreasing. In an orthonormal basis \(w_1,\ldots,w_{r_0}\) of the sector, Kraus operators
\(r_0^{-1/2}|w_j\rangle\langle w_k|\)
for all \(j,k\) give (42), and their adjoint-square sum is \(P_{n,a}\). It satisfies

\[
\mathcal C_{n,a}\Phi=\Phi I_{n,a},\qquad
q\mathcal C_{n,a}=I_{n,a}q.
\]

When \(r_0>1\), (42) erases arbitrary internal sector states whereas (26) preserves them on that sector. The operational repeatability theorem does not choose between those different full-carrier updates. This is also why the entropy identity in the next section must specify the Lüders extension (26).

There are invisible unitary changes as well. For a unit \(n\), let \(h_n v=2\langle n,v\rangle n-v\). Equation (12) gives

\[
\Gamma(n)\Gamma(v)\Gamma(n)=\Gamma(h_nv).
\]

Hence \(W=\Gamma(n)U_{h_n}^*\) commutes with every \(\Gamma(v)\). Its conjugation fixes \(\Phi(E)\) pointwise and leaves \(q\) unchanged. It is not a scalar unitary: it sends the vacuum \(1\in\Lambda^0V_{\mathbb C}\) to the orthogonal vector \(n\in\Lambda^1V_{\mathbb C}\). This is an explicit ambiguity in full-carrier extensions, not an assertion that this extra unitary has been added to the declared primitive operation set.

## 8. Spectrum, entropy offset, and the known-sector identity

All entropies in this section use logarithms base two. Put

\[
h_2(p)=-p\log_2p-(1-p)\log_2(1-p),
\qquad0\log_20=0.
\]

For a normalized state \(z=(1,x)\), write \(r=\|x\|\). Its carrier spectrum consists of

\[
\frac{1+r}{D}\text{ repeated }D/2\text{ times},
\qquad
\frac{1-r}{D}\text{ repeated }D/2\text{ times}.
\tag{43}
\]

At \(r=0\), these coincide. Grouping each repeated block gives

\[
\boxed{S(\Phi(1,x))
=\log_2(D/2)+h_2\left(\frac{1+r}{2}\right)
=(d-1)+h_2\left(\frac{1+r}{2}\right).}
\tag{44}
\]

The binary spectral entropy of the operational ball state is the second term. The first is the multiplicity entropy of this chosen realization. Operational pure states have carrier entropy \(d-1\), and the neutral state has carrier entropy \(d\).

This offset is not an intrinsic operational information cost. Tensoring all represented states with any fixed ancillary density \(\tau\), effects with the ancillary identity, and operations with the ancillary identity channel preserves all protocol probabilities and adds \(S(\tau)\) to the represented state entropy. Thus no uniqueness of full-carrier entropy follows from operational faithfulness.

### Transition probabilities from a known source sector

Fix unit \(n,m\in V\), a source outcome \(a\), and

\[
P=P_{n,a},\qquad Q_b=P_{m,b},\qquad
\kappa=\langle n,m\rangle,\qquad
\lambda_b=\frac{1+ab\kappa}{2}.
\tag{45}
\]

Equation (25) gives both scalar compressions

\[
\boxed{PQ_bP=\lambda_bP,\qquad
Q_bPQ_b=\lambda_bQ_b.}
\tag{46}
\]

Every normalized density \(\rho=P\rho P\), including arbitrary hidden sector densities, has the same next-outcome law

\[
\Pr(B=b\mid\rho,n,a,m)=\lambda_b.
\tag{47}
\]

Its Shannon entropy is

\[
\boxed{H(B\mid n,a,m)=h_2\left(\frac{1+\kappa}{2}\right).}
\tag{48}
\]

The sign \(a\) only exchanges the two probabilities. A prior history can be included in the conditioning when it supplies the known source setting and outcome; (48) still holds for the actually chosen next setting. If settings are randomized and then discarded, the entropy of that mixture is a different quantity.

### Entropy increment for the specified nonselective Lüders channel

Assume first \(|\kappa|<1\). Define

\[
W_b=\frac{Q_bP}{\sqrt{\lambda_b}}.
\]

By (46),

\[
W_b^*W_b=P,\qquad W_bW_b^*=Q_b.
\tag{49}
\]

The two ranges are orthogonal and exhaust \(\mathcal H\). Therefore

\[
J:P\mathcal H\otimes\mathbb C^2\longrightarrow\mathcal H,
\qquad J(\psi\otimes|b\rangle)=W_b\psi
\tag{50}
\]

is unitary. Viewing \(\rho\) as a density on \(P\mathcal H\),

\[
\begin{aligned}
\Lambda_m(\rho)&=\sum_bQ_b\rho Q_b\\
&=\sum_b\lambda_bW_b\rho W_b^*\\
&=J\left(\rho\otimes
\operatorname{diag}(\lambda_+,\lambda_-)\right)J^*.
\end{aligned}
\tag{51}
\]

If \(\mu_j\) are the nonzero eigenvalues of \(\rho\), the output eigenvalues are \(\lambda_b\mu_j\). Expanding \(-\sum_{b,j}\lambda_b\mu_j\log_2(\lambda_b\mu_j)\) now proves directly

\[
\boxed{S(\Lambda_m\rho)-S(\rho)
=H(B\mid n,a,m)
=h_2\left(\frac{1+\kappa}{2}\right).}
\tag{52}
\]

If \(|\kappa|=1\), then \(m=\pm n\); the outcome is deterministic and \(\Lambda_m\rho=\rho\). Hence (52) also holds at both endpoints without using an undefined \(W_b\).

In particular,

\[
\kappa=0\quad\Longleftrightarrow\quad
H(B\mid n,a,m)=1
\quad\Longleftrightarrow\quad
S(\Lambda_m\rho)-S(\rho)=1.
\tag{53}
\]

This is a finite-dimensional equality for a specified channel and a known source sector. It is not a universal equality of entropy notions, a thermodynamic production statement, or an implementation-cost theorem. For example, on the neutral density \(I/D\), every binary test is fair but \(\Lambda_m(I/D)=I/D\); the outcome entropy is one while the von Neumann increment is zero.

For general canonical input \(\Phi(1,x)\), equations (7) and (44) instead give

\[
S(\Lambda_m\Phi(1,x))-S(\Phi(1,x))
=h_2\left(\frac{1+|\langle m,x\rangle|}{2}\right)
-h_2\left(\frac{1+\|x\|}{2}\right).
\tag{54}
\]

### Internal information can survive this entropy increase

For \(|\kappa|<1\), define recovery Kraus operators

\[
K_b=\frac{PQ_b}{\sqrt{\lambda_b}}.
\]

Equation (46) gives \(\sum_bK_b^*K_b=\sum_bQ_b=I\), so
\(\mathcal R(A)=\sum_bK_bAK_b^*\)
is trace preserving. Since the \(Q_b\) are orthogonal, substitution in (51) gives

\[
\mathcal R\Lambda_m(\rho)
=\sum_b\lambda_b\rho=\rho
\qquad(\rho=P\rho P).
\tag{55}
\]

The recovery depends on the known source sector; it is not a recovery of arbitrary unknown coherences between both source sectors. At \(|\kappa|=1\), the identity channel already recovers these states. The equalities explain why (52) is compatible with protected internal information.

## 9. The one-dimensional case

If \(d=1\), choose a unit \(v\in V\). Then

\[
\mathcal H=\Lambda^0V_{\mathbb C}\oplus\Lambda^1V_{\mathbb C}
\cong\mathbb C^2,
\qquad
\Gamma(v)=\begin{pmatrix}0&1\\1&0\end{pmatrix}
\]

in the vacuum/one-particle basis. The normalized operational interval has endpoints represented by rank-one projections. Every normalized state is the usual convex mixture of those two orthogonal endpoint densities.

The nontrivial element \(-I\in O(1)\) is represented exactly by parity

\[
U_{-I}=\begin{pmatrix}1&0\\0&-1\end{pmatrix}.
\]

There are only two labeled unit directions, \(v\) and \(-v\), representing the same test with opposite outcome names. For any two settings, \(\kappa=\pm1\); a known-sector transition is deterministic and (52) gives zero. Thus this case has no pair of orthogonal settings and no one-bit known-sector transition. All representation and faithfulness claims remain valid.

## 10. The three-dimensional ball and the minimal qubit reading

For \(V=\mathbb R^3\), a smaller representation of the same single-system ball is

\[
\Phi_2(t,x)=\frac{tI+x_1\sigma_1+x_2\sigma_2+x_3\sigma_3}{2},
\tag{56}
\]

where

\[
\sigma_1=\begin{pmatrix}0&1\\1&0\end{pmatrix},\quad
\sigma_2=\begin{pmatrix}0&-i\\i&0\end{pmatrix},\quad
\sigma_3=\begin{pmatrix}1&0\\0&-1\end{pmatrix}.
\]

Direct multiplication gives

\[
\sigma(v)\sigma(w)
=\langle v,w\rangle I+i\sigma(v\times w),
\quad\sigma(v)=\sum_jv_j\sigma_j.
\tag{57}
\]

The same state, effect, and instrument calculations apply with \(D=2\). This representation fills all Hermitian \(2\times2\) matrices, and operational pure states are Hilbert-space pure states. Dimension one cannot support an injective representation of this four-dimensional real ordered space, so two is the minimal carrier dimension for this state/effect realization. This statement does not assert minimality for an exact unitary representation of the entire \(O(3)\) action.

### Rotations versus all orthogonal transformations

Every rotation by angle \(\theta\) about \(n\) is implemented by

\[
U=\cos(\theta/2)I-i\sin(\theta/2)\sigma(n),
\tag{58}
\]

as expansion using (57) gives Rodrigues' rotation formula for \(U\sigma(v)U^*\). Thus \(SO(3)\) acts exactly on density operators by unitary conjugation. Its individual two-dimensional unitary implementers have a phase ambiguity; an exact group homomorphism choosing those implementers is not obtained.

There cannot in fact be such an exact choice on the qubit. The rotations by \(\pi\) about the first and second coordinate axes commute in \(SO(3)\). Any implementer of the first is a scalar multiple of \(\sigma_1\), and any implementer of the second is a scalar multiple of \(\sigma_2\): an operator commuting with all three Pauli matrices is scalar. But these two implementers anticommute for every choice of their phases. They cannot be images of commuting group elements under a homomorphism. The conjugation channels themselves do commute as required, since a scalar sign disappears under conjugation.

No orientation-reversing \(g\in O(3)\) is implemented by qubit unitary conjugation. If it were, conjugation of
\([\sigma(v),\sigma(w)]=2i\sigma(v\times w)\)
would give both

\[
2i\sigma(g(v\times w))
\quad\text{and}\quad
2i\sigma(gv\times gw)
=2i\det(g)\sigma(g(v\times w)).
\]

Taking independent \(v,w\) forces \(\det(g)=1\). Complex conjugation implements the reflection \((x_1,x_2,x_3)\mapsto(x_1,-x_2,x_3)\) antiunitarily, and composition with rotations covers the orientation-reversing elements. That is a different type of implementation from the unitary requirement here.

The exterior construction uses \(D=8\) for this same \(d=3\) ball. Its exact \(O(3)\to U(8)\) action satisfies (30), while its pure operational states have rank four and entropy two. There is no inconsistency: it is a deliberately larger carrier with a restricted observable sector. No general optimal dimension is claimed.

## 11. Independent parallel products on a declared generated cone

The local theorem has an exact parallel consequence once the state and effect cones are declared. It does not choose a unique composite theory.

For finitely many systems \(E_i=\mathbb R\oplus V_i\), put

\[
E_{\parallel}=\bigotimes_i E_i,\qquad
u_{\parallel}=\bigotimes_i u_i,
\qquad
K_{\mathrm{sep}}=
\operatorname{cone}\{z_1\otimes\cdots\otimes z_N:z_i\in K_i\}.
\tag{59}
\]

This is the cone generated by independent preparations and shared classical mixtures. It is closed in finite dimensions: its normalized base is the convex hull of the compact set of normalized product states. Here normalization of a nonzero product factors because a nonzero element of each ball cone has strictly positive \(u_i\).

For effects, declare the cone

\[
F_{\mathrm{sep}}=
\operatorname{cone}\{f_1\otimes\cdots\otimes f_N:f_i\in K_i^*\},
\tag{60}
\]

and use effects \(f\) for which both \(f\in F_{\mathrm{sep}}\) and \(u_{\parallel}-f\in F_{\mathrm{sep}}\). Product tests and finite local measurement protocols with classical randomization, feedforward, and coarse-graining have effects in this interval. The full dual interval of \(K_{\mathrm{sep}}\) is not silently included.

Define

\[
\mathcal H_{\parallel}=\bigotimes_i\mathcal H_i,
\qquad\Phi_{\parallel}=\bigotimes_i\Phi_i,
\qquad\Psi_{\parallel}=\bigotimes_i\Psi_i.
\tag{61}
\]

Tensor products of injective finite-dimensional maps are injective. Positive product states map to positive product operators, and their conic sums map to positive operators. Positive product functionals likewise map to positive operators. If \(f\) and its declared complement are in (60), their representatives sum to \(I\), so \(0\leq\Psi_{\parallel}(f)\leq I\).

For product inputs and effects, factorization of the trace and (21) give the pairing identity. Multilinearity extends it to every tensor:

\[
\boxed{\operatorname{Tr}\bigl(\Psi_{\parallel}(f)
\Phi_{\parallel}(z)\bigr)=f(z).}
\tag{62}
\]

Trace is exactly \(u_{\parallel}\). All local instruments and local orthogonal operations intertwine by tensoring (28) and (32) with identities. The same tree induction proves preservation of every finite local adaptive protocol on all states in \(K_{\mathrm{sep}}\), including classically correlated preparations. In particular, independently chosen local protocols on product inputs have exactly product outcome probabilities; shared-randomness mixtures of such independent protocols have exactly the corresponding mixtures of products. Cross-system feedforward is covered by preservation of the joint history law and does not imply independent records.

Product normalized states span \(E_{\parallel}\), and product effects span its dual. Thus this preservation is faithful on states and induced operational maps in the declared parallel theory. The product orthogonal group has the exact unitary action

\[
(g_1,\ldots,g_N)\longmapsto\bigotimes_iU_{g_i}.
\tag{63}
\]

There is a necessary order qualification. The isomorphism here is between \(K_{\mathrm{sep}}\) and its **declared image cone** \(\Phi_{\parallel}(K_{\mathrm{sep}})\). It has not been asserted that

\[
\Phi_{\parallel}(K_{\mathrm{sep}})
=\Phi_{\parallel}(E_{\parallel})\cap
\operatorname{Pos}(\mathcal H_{\parallel}).
\tag{64}
\]

Nor has positivity of a tensor product of the quotient maps \(q_i\) on arbitrary entangled carrier states been assumed. Choosing additional composite states, effects, or entangling operations requires further specification and verification. The proof establishes exact independent product preservation on the explicitly generated cones (59)–(60); it does not identify all quantum entanglement with operational boundary states or establish uniqueness of a GPT composite.

## 12. Precisely established representation statement

For every supplied finite-dimensional real ball \(\Omega\) with \(d\geq1\), the exterior-algebra construction (8)–(16) supplies a trace-normalized order embedding into complex Hermitian operators of dimension \(D=2^d\). It preserves all affine effect probabilities, the uniquely determined repeatable sharp binary boundary instruments, every declared \(O(V)\) operation, mixtures, sequential composition, and all generated finite adaptive protocols. The unitary \(O(V)\) action obeys the exact group law.

The carrier-to-boundary map \(q\) makes the operational equivalence precise even for arbitrary carrier densities. It identifies exactly what the declared protocols observe and commutes with every generated branch. Faithfulness and uniqueness refer to this observable action; full hidden quantum implementations are not uniquely fixed. The entropy offset, known-sector entropy identity, \(d=1\) exception to fair orthogonal transitions, and minimal-qubit symmetry obstruction have been proved explicitly. Independent parallel preservation holds on the stated product-generated cones and operation class.

The construction supplies no claim of a minimal carrier in general, a representation of every positive boundary transformation, a preferred composite, arbitrary quantum operations, or a conclusion about which additional substrate hypotheses establish the supplied ball. Those questions cannot be settled by changing the meaning of the representation just proved.

