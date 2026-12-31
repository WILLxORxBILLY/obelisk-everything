# 18 · Which distinctions survive a future program?

[Verification and code](README.md) · [Report 17, fourth moments](../reuse/FOUR.md) · [December 21 sources](../../PROVENANCE.md)

[Interactive explorer](atlas.html) · [Complete context theorem](CONTEXT.md) · [Native feedback](native/README.md) · [Held-out verification](HOLDOUT.md) · [Single installed product](PACKED.md)

**Main result.** An explicit affine family can be recognized and factored without searching all its worlds. At fixed public inputs a single vector product can carry every distinction any base program can use. One scalar reply can carry just one parity. When gates connect components, tracing essential inputs gives an exact criterion for which switches matter, even after the answers cease to be affine.

![Compiled vector and its independent native check](figures/packed.png)

## 1. The contract

**Force** asks for agreement on a nonempty set of worlds. A single answer, universal continuation agreement, identifying a world, constructing a witness and establishing which resident answered are separate demands. Work over the binary field with a public nonsingular metric $g$ in orthonormal coordinates, characteristic unit $u=\sum e_i$, $r\ge1$. A world has an unordered orthonormal frame $F$, product and scalar response
$$
 x*_F y=\sum_{v\in F} v\,g(v,x)g(v,y),\qquad C_F(x,y,z)=g(x*_F y,z).
$$
The base language has all public vector constants, fixed public inputs, XOR, the unit and repeated use of **this same** product. Terminal readers are linear $g(z,-)$. Complement is XOR with the unit. This describes the coordinate Boolean fragment. The [compiler](normal.py) uses ordinary `.obl` `read`, `other` and `change` on bit columns. The host supplies initialized data. The [source study](../reuse/native/ROUTING.md) concerns the separate implementation of a product by turns.

Input is an **explicit** affine cube $C_p=C_0+\sum p_i D_i$, $p\in\mathbb F_2^d$, possibly redundant. Check symmetry, $C(x,x,y)=g(x,y)$ and $C(u,x,y)=g(x,y)$ on basis entries, with homogeneous laws for directions. Equivalently use the reference product plus $\binom{r-1}3$ alternating coefficients in the quotient dual basis $e_i^*+e_{r-1}^*$, as in [F4](../reuse/FOUR.md). The program takes these packed masks ordered by increasing index triples from the low bit. Charge $r$ at least in unary and charge every column. Affine restrictions may be reparameterized before recognition. Extracting every valid completion of arbitrary receipts is separate. F4 can return unresolved and [general extension](../reuse/hard/README.md) has hard instances.

## 2. Recognition with only d + 1 sample frames on acceptance

**Theorem 18.1.** The following are equivalent.

1. Every point is a frame cubic and every base term with any fixed reader is affine in $p$.
2. Every point is a frame cubic and all fourth moments $g(x*y,z*t)$ are affine.
3. There is a fixed orthogonal splitting into constant lines and changing subspaces. Each changing subspace has two disjoint orthonormal bases, selected by a nonzero linear row $\lambda p$. Rows can repeat or be dependent.
4. The following algorithm accepts.

Recover frames at $0,e_1,\ldots,e_d$ using [A2](../reuse/ACQUIRE.md) on the printed tensors. Compare **the complete cubic** of every result with its input. Reject on any failure. Over their union $A$ interpolate the unique affine incidence bits $I_v$ from those samples. For every distinct pair $v,w\in A$ with $g(v,w)=1$ require $I_v+I_w=1$ as affine functions. That finishes the test. No promise of validity elsewhere is needed.

**Proof.** The first two statements are equivalent by associativity in each frame and [F1–F2](../reuse/FOUR.md). Apply F1 to $0,p,q,p+q$ to make every incidence affine, including incidences outside the samples, hence identically zero there. Nonzero affine bits with disjoint supports must be complementary. A2 is complete on actual frames, which are unique since their singleton coordinates are precisely the minimal nonzero elements for $x*y=x$. Thus 2 implies 4.

Connect distinct nonorthogonal atoms. Between connected components all vectors are orthogonal. In a nonsingleton component incidence alternates along edges, so all rows there have one nonzero linear part. The two lists have both appeared in samples. Each vector in one list expands in a sampled frame containing the other, and all terms outside this component vanish. Thus the lists span exactly the same space. An isolated vector belongs to every sample, since otherwise it is perpendicular to a basis. Consequently independent choices produce orthonormal frames, even at switch words that the parameter never attains. For the actual rows their cubic is affine by summing the incidence bits times fixed trilinear weights. It agrees on the generating samples, so agrees everywhere. This proves 3. Conversely local gate evaluation uses only the membership of each individual atom, giving 1.

**Negative certificate.** If the pair test fails, simultaneous incidence solves two consistent linear equations. Use at most two independent columns, hence a weight-two point (lower weights were samples). Either this point fails full frame comparison or the four actual frames on its generating square have odd incidence at some atom. By F1 some basis fourth moment has odd sum. Repeated legs and a unit leg reduce to affine cubics, so distinct non-anchor indices suffice. See [witnesses](normal.json) with rank-six masks $0;256,767$, legs $1,2,8,16$ and values $0,0,1,0$. For nonreuse one can also display a basis or pair-sum failure of $M_x^2=M_x$ by [reuse rigidity](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md). The graph uses at most $(d+1)r$ vertices before acceptance. Each sample uses polynomially many tensor operations plus an explicit coefficient check. The sample count concerns local computation on disclosed coefficients.

**Canonical and sharp.** These are the finest nonzero common ideals. An ideal for one frame is spanned by a subset of its atoms, by multiplication with each atom. Its orthogonal projector is diagonal in every frame. Distinct eigenvalues of a self-adjoint projector imply orthogonality, so a common ideal is a union of entire components. Conversely each union works. Components are intrinsic even when disconnected components share a switch. A changed component has dimension at least four. Through three, each norm-one vector is a coordinate vector or the characteristic vector in dimension three, which has no norm-one orthogonal partner. Hence with $h$ the switch rank,
$$
 h=\operatorname{rank}(p\mapsto C_p-C_0)\le \#\text{changed components}\le\lfloor r/4\rfloor,\qquad |A|\le 2r .
$$
The two ranks agree by frame uniqueness. Independent blocks of size four with bases $E=(1,2,4,8)$ and $H=(14,13,11,7)$ (integer bit masks) attain the bounds for $4\mid r$. Unused fixed lines extend the construction. An affine family of reusable cubics of larger dimension necessarily admits a nonlinear two-product reading.


## 3. Complete normal form, compilation and information

**Theorem 18.2.** At fixed public inputs the algebra of vector terms modulo equality on all worlds is exactly the Boolean algebra $\mathbb F_2^A$. Its constants $x$ have code $(g(v,x))_{v\in A}$, its operations are pointwise, and evaluation is
$$
 T(p)=\sum_{v\in A} T_v I_v(p)v .
$$
This is equivalent to storing one bit per fixed line and a completely arbitrary pair of local vectors per changed component. For sufficiency decode in the chosen orthonormal frame and induct over gates. Necessity follows since each $v$ appears somewhere and can be read there by $v$. For surjectivity build $\delta_v$ as the product over $i$ of $e_i$ when $g(v,e_i)=1$ and $u+e_i$ otherwise. It equals $v$ precisely where present and zero elsewhere. XOR the desired selectors. This also proves completeness under all later contexts with separating terminal readers. A lossless fixed-length **term** code therefore needs exactly $|A|$ bits. On an attained restricted fibre delete atoms absent throughout. For arbitrary uninstantiated data the pointwise code consists of functions of that data. Equality on all data need not be easy.

**Compilation.** `normal.code` uses one bit per active atom per live register. For a variable input DAG [lower](normal.py) instead emits each atom's circuit on columns, reconstructs both local vectors and selects $T_0+\lambda p(T_0+T_1)$ per component. XOR the components. Per lane this implementation uses $|A|m+rs$ `change` operations for $m$ product nodes and $s$ changing components including multiplications by zero. Public transforms use $O(r|A|)$ XOR per input, reconstruction $O(r|A|+rs+sd)$, and each XOR gate costs at most $|A|$ XOR. There is no claim of optimality for this lowering. With fully instantiated data the result instead costs only affine decoding after compilation. [Section.obl](Section.obl) contains 68 lanes, 397 read statements and 114 `change` statements. Its `p` data are initialized by the host. It does not discover a resident.

**Theorem 18.3 (one comparison per available parity).** The full scalar row space is precisely the span $H$ of the switches. Even a single scalar cubic request, with a public offset, can realize any row there if arbitrary triples are accessible. Pick independent components spanning $H$. In each changed component the two cubics differ by uniqueness, hence differ on a triple of distinct first-basis vectors by multilinearity and calibration. Choose such a witness, with reference answer zero. To add witnesses sum their first legs, their second legs and their third legs separately. Mixed terms vanish by orthogonality. This proves the claim and gives the algorithm `triple`. Conversely each response is affine with row in $H$. Thus a demand for parities can become an actual query schedule under this access contract. A restricted menu may require extra rows or make recovery impossible.


## 4. Force and composition

On a partial record $Bp=b$, eliminate first. Empty means infeasible. On an attained record let $K=\ker B$. A list of requested base answers $a+Dp$ is forced iff $D K=0$. Otherwise `force` returns opposing completions per free bit. With $S$ the row space of $B$ define $\rho(D)=\dim((S+\operatorname{row}D)/S)$. The answer image is an affine translate of $DK$, with $2^{\rho(D)}$ words and multiplicity $2^{\dim K-\rho(D)}$. Each independent answer is a full-cube coordinate, in the sense of [Escape and shared products](../../ALGORITHM.md). This gives exact additional fixed-bit record width, and exact worst-case scalar calls under 18.3 by binary branching and a basis of requests. For two lists the ranks add minus the dimension shared in the quotient. Sequentially add the second rank **after** conditioning on the first.

For **all** future base terms with terminal reader set $Z$, retain precisely the rows of components where some $z\in Z$ has nonzero projection. A missed component contributes nothing. On a hit component some $\delta_v$ exposes its switch up to a constant. Thus take exactly these rows for $D$, with all readers giving $H$. For an arbitrary nonempty fibre the same criterion is constancy of those rows on it. The sharp unrestricted encoding width is the ceiling log of the number of distinct restrictions, with no free algorithm to count them. A fixed menu of affine probes suffices on the affine fibre iff its span modulo $S$ contains the demand rows. With a finite menu even adaptive worst-case cost there equals the minimum number of menu entries with this property, since every accepting path for exact recovery needs such a span.

The three switches $p,q,p+q$ in [normal.json](normal.json) cost two bits together. Observing $p+q=1$ leaves both individual answers free but costs just one more bit to resolve. Observing conflicting copies of $p$ forces nothing. These statements concern a fixed fibre and replies. The code for a term, its actual output, its possible alternatives and a record of its historical execution serve different purposes.

## Further theorems in this report

* [5–9 · Exact agreement beyond affine terms](CONTEXT.md). Follow the essential input atoms of each possible output. This gives a complete class invariant, the exact maximum Boolean degree, exact adaptive and fixed widths and a construction realizing every affine decision tree with one fixed linear interface. Three independent three-leaf receivers even separate compressed storage from a list of program outputs.
* [Native theorem · What one public actor can do](native/README.md). With the product interface sealed, the minimum number of extra unit turns for separate scalar readings equals affine decision-tree depth with affine leaves and the available query rows. A quadratic scalar costs half its polar rank when the invisible kernel is isotropic. Otherwise it is impossible. The file proves both directions and accounts for the literal turn bodies separately. The addressing example separates a fixed printed circuit from fixed tests.
* [10–12 · Sharp held-out verification](HOLDOUT.md). The general calibrated law and the distinct promise needed to reduce it to a linear-code experiment. Two checks can leave a false-accept probability of exactly $1/7$ in three residual dimensions. A valid out-of-family substitute passes even the complete seven-row panel.
* [13–14 · One installed vector product](PACKED.md). A common pair of public legs simultaneously exposes every effective switch. An explicit affine decoder reuses that vector for an arbitrary fixed-input base term. The fixed native body obtains its switches exclusively through the installed comparison model.

All statements count resources under the interfaces indicated. The broadest semantic theorem uses fixed total maps on vectors. The native feedback theorem restricts that menu and prices its uses. Neither gives the receiver power to select the true source by mathematical inference alone.
