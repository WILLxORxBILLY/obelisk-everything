# From replaceable witnesses to the Pauli gates

Obelisk · 12 December 2026

**A witness can be dispensed with exactly when three comparisons on the original witness family can carry the eight signed basis records of a complex two-component system.** Reversing the inputs to a quarter-turn produces a second quarter-turn that acts as multiplication by $i$ for the chosen gates.

[Main equivalence](Interface.lean#L30) · [Three-dimensional boundary](boundary.html) · [Verification log](verify-all.log)

Start with [the completed comparison algebra](input/minimum-recovery/identity/Identity.lean#L55). The comparison $B$ is symmetric, separating and has a zero diagonal. Joining profiles means XOR of answers to the same probe. Write $F_d$ for all witnesses of a distinction $d$, meaning $B(d,t)=1$. Write $J(t)=t+d$ for the [partner](input/minimum-recovery/witness/Family.lean#L53). Composition acts from right to left. The identity is $\mathbf1$. The letter $I$ below designates a particular quarter-turn.

The separate [exchange sentence](sources/Axiom.lean#L14) is the source for the port model below. The common scalar results begin at the completed algebra. This work does not establish that the exchange sentence alone forces that completion or an interpretation as a physical quantum state.

## The Witness Register Theorem

**Choose any witness of $d$. It can be omitted from some internally separating, join-closed subsystem containing $d$ if and only if the whole witness family admits the register specified in [Interface.lean](Interface.lean#L13).** The equivalence concerns the entire family before deletion. It does not claim the smaller subsystem retains the register.

The repo's [single-cell criterion](input/minimum-recovery/witness/Cells.lean#L129) locates the transition. Beyond one cell we can find $a,b$ with $B(d,a)=B(d,b)=0$ and $B(a,b)=1$. They are a positive pair of profiles that both miss $d$. A witness $p$ can be chosen silent on both. The three answers

$$x=B(t,b),\qquad y=B(t,a),\qquad k=B(t,p)$$

take all eight values. Adding $a,b,d$ toggles $x,y,k$ respectively. Every $t$ has a unique decomposition $t=s+xa+yb+kd$ with all three answers zero on $s$. The residual witness $s$ stays fixed under both quarter-turns and their common square. In the other direction, if the particular witness were indispensable, there would be only two witnesses and no surjection onto eight records.

The proof uses no finite-rank assumption. It also identifies the precise role of extra structure in larger spaces. Each residual labels another eight-record set. Discarding the residual can lose information.

[Lean equivalence](Interface.lean#L30) · [Probe construction](Encoding.lean#L38) · [All eight records](Encoding.lean#L79) · [Recovery](Encoding.lean#L50) · [Unchanged residual](Encoding.lean#L114)

## The Scalar Turn Theorem

Define $X(t)=t+a$ and $Z(t)=t+B(t,b)d$. These are involutions on the witnesses. Put

$$R=XZ,\qquad R(t)=t+a+B(t,b)d,\qquad I(t)=t+b+B(t,a)d.$$

**Both turns square to $J$. Reversing the parameters makes $I$ commute with $X$ and $Z$.** The original gates obey $ZX=JXZ$. The flip at $a+b$ exchanges $a,b$, fixes $d$, and conjugates $R$ to $I$. No additional profile is required.

| Action | New three-bit record |
|---|---|
| $X$ | $(1-x,y,k)$ |
| $Z$ | $(x,y,k\oplus x)$ |
| $R$ | $(1-x,y,k\oplus x)$ |
| $I$ | $(x,1-y,k\oplus y)$ |
| $J$ | $(x,y,1-k)$ |

The algebraic distinction is essential. On odd readings, $J$ is negation. A square root of negation supplies a complex structure. To serve as the scalar for a chosen collection of gates, it must commute with those gates as well. The first root has the square, the second also has the commutation.

[Order of the gates](Gates.lean#L43) · [Square and commutation](Gates.lean#L55) · [Conjugation](Symmetry.lean#L19) · [Odd readings](Root.lean#L146)

## The Two-Flip Theorem

**Two comparison flips with one fixed join between them execute $R$ on the same witness.** Write $T_e(t)=t+B(t,e)e$ for the [comparison-preserving flip](input/minimum-recovery/origin/Origin.lean#L68). Then

$$R(t)=T_{b+d}\big(T_b(t)+a\big).$$

The first control bit is $x=B(t,b)$. After the join, the second control bit is again $x$, since $B(t,d)=B(a,b)=1$ and the two contributions cancel. Both copies of $xb$ cancel, leaving $t+a+xd$. All intermediates remain witnesses. Exchanging $a,b$ gives the circuit for $I$. A fixed join is available in this circuit model. Flips by themselves preserve every comparison, whereas [every square root changes a comparison](Root.lean#L89).

![All eight exact paths through the two flips](circuit-plate.svg)

**Minimum in this model.** Constants, copies and XOR joins are free. Directions of comparison flips are fixed before the input arrives. With at most one flip, every branch before that flip is a constant or the input plus a constant. After recombination, the output is a constant plus a possible copy of the input plus a possible term $B(t+w,e)e$. [Lean excludes this entire form](Gates.lean#L190). An injective output on eight witnesses needs the input term. Comparing inputs differing by $a$ then forces $B(a,e)e=d$. This would give $e=d$ and $B(a,d)=1$, impossible.

[Lean circuit](Gates.lean#L139) · [Intermediate witnesses](Gates.lean#L157) · [8192 × 5120 plate](circuit-plate-8k.png)

## The Two-Exchange Theorem

**On a fixed port encoding, each of $R,I$ costs exactly two ternary exchanges. $J$ costs one.** The local requirements are diagonal skip and two reciprocal swaps on four distinct ports. The port frame is additional to the completed comparison algebra. Its laws come from the stated [diagonal convention](sources/One.lean#L15) and [fourth-port theorem](sources/Axiom.lean#L46) given three distinct starting ports under the separate exchange law.

Encode $x,y$ on one pair and $k$ on its opposite pair. To execute $R$, use the constant zero port and the current $x$ port as anchors to toggle $k$ just when $x=1$. Then exchange the $x$ port using both opposite anchors. For $I$ use $y$ instead. The cost counts one output per gate. Free copies, wiring and fixed constants cannot supply either of the two new, different output functions. Encoding and decoding are outside this count.

[Frame](Ports.lean#L44) · [Implementation on witnesses](Encoding.lean#L94) · [Gate costs](Ports.lean#L159) · [Lower bounds](Ports.lean#L211)

## The Relative Answer Theorem

**If the only permitted state changes are the three native question updates, exactly two adaptive questions suffice with calibrated replies. Exactly three suffice with disagreements alone. No fixed word of questions works.**

This is a different cost model. Use the four states $(x,k)$ on a fixed $y$ slice. The [native question machine](sources/After.lean#L12) reads before acting. $Q_X$ reads $x$ and flips $k$, $Q_Z$ reads $k$ and flips $x$, $Q_Y$ reads $x\oplus k$ and flips both. These question labels differ from the gate labels above.

* With calibrated replies ask $Q_X$. Follow a zero with $Q_Y$ and a one with $Q_Z$.
* With relative replies ask $Q_Z,Q_Y$. The state is now $(x,1-k)$. The two replies disagree exactly when $x=0$. Ask $Q_Y$ on disagreement and $Q_Z$ on agreement. A common reversal of every answer leaves this decision unchanged.

Every fixed word acts by translation, whereas $R$ changes the difference between some inputs. With only disagreements the first two questions must be chosen without learning a distinguishing bit. Both lower bounds allow early stopping. This protocol for $I$ requires the analogous questions on the $(y,k)$ slice.

[Fixed-word obstruction](Queries.lean#L55) · [Observation model](Queries.lean#L71) · [Programs and minima](Queries.lean#L88)

## The Two Orientations Theorem

**In the smallest example, twelve permutations square to $J$. Exactly two commute with both $X$ and $Z$, and they are inverses.** This count is specific to eight witnesses. Fix $d=1000,a=0010,b=0001,p=0100$ with the ordinary alternating binary form on two cells. The printed witness is $k1xy$.

There are four $J$-pairs. A root pairs them into two four-cycles. Three matchings times two orientations per cycle give twelve roots. Commuting with $Z$ makes its four fixed points invariant. The two partner pairs there have exactly two square roots of their swap. Commuting with $X$ fixes the extension to the other four points. Both extensions work and equal $I$ and $JI$.

![All twelve roots in inverse pairs](scalar-plate.svg)

[Exact finite check](gate_check.py) · [8192 × 5120 plate](scalar-plate-8k.png)

## The Local Scalar Theorem

**Every proposed root fails for some other admissible choice of gates.** At any given witness $t$, let $f^2=J$ and set $c=t+f(t)$. Translation by $c$ exchanges $t$ and $f(t)$. Thus translating after $f$ returns $t$, while applying $f$ after translating reaches $Jt$. The proof also finds a compatible positive partner of $c$ whose controlled gate fails to commute at that same witness. This rules out one permutation root serving all such gate choices simultaneously. The Shared Scalar Theorem below decides which finite collections can share a scalar.

[Pointwise obstruction](Symmetry.lean#L70) · [General statement](Symmetry.lean#L104)

## The Third Axis Theorem

**The product $Y=IR$ is an involution. Each pair of $X,Y,Z$ reverses order up to $J$.** The same eight records admit a faithful description

$$\psi(x,y,k)=(-1)^k i^y e_x.$$

This notation represents the already computed permutations. Equivalently the columns use ordinary pairs of rationals for real and imaginary parts. $X$ exchanges components, $Z$ negates the second, $I$ acts as multiplication by $i$ and $Y$ takes $(u,v)$ to $(-iv,iu)$. The eight records are signed coordinate vectors, with phases distinguished. They do not by themselves give a continuum of superpositions.

On this eight-record example the generated group has sixteen elements. On odd readings its rational span has dimension eight and equals the full algebra commuting with $I$, hence has dimension four over $\mathbb Q(i)$. These dimension and group counts use exact finite computation.

[Third involution](Gates.lean#L94) · [Faithful action](Pauli.lean#L29) · [Literal port gates](Pauli.lean#L55) · [Matrix rank check](gate_check.py#L99)

## The Three-Axis Boundary Theorem

**Reading the two basis columns of the gates gives the actual Pauli matrices in v6.** Their rational combinations with the identity give the Hermitian form

$$H=\tau\mathbf1+xX+yY+zZ,\qquad \det H=\tau^2-x^2-y^2-z^2.$$

Here $x,y,z$ are coefficients, distinct from the earlier register bits. Applying the v6 positivity test requires $\tau\ge0$ and a nonnegative determinant. The identification of all four columns, the determinant and the positivity criterion use [the actual v6 definitions](input/core/ObeliskV6/Forms/Hermitian.lean#L50). Selecting positive forms as physical states and assigning probabilities remain additional steps.

![The fixed scalar sphere and the cone across scalar values](boundary.svg)

At $\tau=0.80,x=0.48,z=0.36$ the two-axis determinant is $0.28$. Setting $y=0.60$ takes it to $-0.08$. The real wireframe shows the continuous extension of the polynomial boundary. Its horizontal coordinate $\xi$ in the right panel runs along the projection into the $XZ$ plane. The plotted point uses $\xi=\sqrt{x^2+z^2}$.

[Lean matrix identity](V6.lean#L17) · [Lean boundary](V6.lean#L36) · [Rotate the diagrams and change coefficients](boundary.html) · [8192 × 5120 plate](boundary-8k.png)

## The Shared Scalar Theorem

**A common quarter-turn exists exactly when some change invisible to every control cannot be made from the available translations and the partner swap.** This tests arbitrary permutations, even ones with no linearity assumption.

Take finite lists of directions $a_i,b_j$ perpendicular to $d$. They need not be independent or paired. Let $X_a(t)=t+a$ and $Z_b(t)=t+B(t,b)d$. Put

$$A=\operatorname{span}(d,a_1,\ldots),\qquad C=\operatorname{span}(d,b_1,\ldots),\qquad D=C^\perp.$$

The exact test for existence of $f^2=J$ commuting with all these gates is

$$\boxed{D\setminus A\ne\varnothing.}$$

**Necessity.** Fix any witness $t$ and put $u=t+f(t)$. Both terms witness $d$, so their sum misses $d$. A root is a permutation since its fourth power is the identity. Commuting with $Z_b$ preserves its fixed set and its complement, so $B(t,b)=B(f(t),b)$. Thus $u\in D$. Commuting with $J=f^2$ and all $X_a$ implies commuting with translation by every element of $A$. If $u\in A$, then $f(f(t))=f(t+u)=f(t)+u=t$. This contradicts $Jt\ne t$.

**Sufficiency.** Pick any $u\in D\setminus A$. The repo's [finite span separation theorem](input/minimum-recovery/origin/Span.lean#L93) gives $v\in A^\perp$ with $B(u,v)=1$. Then

$$f(t)=t+u+B(t,v)d.$$

The control $B(t,v)$ reverses on each step, so two steps add $d$ exactly once. Every marked translation misses $v$, and adding either $u$ or $d$ leaves each marked control unchanged. Consequently $f$ commutes with every gate in the lists. This construction even works in an infinite ambient space. Finiteness is used for the list of translations in the span argument.

![How a second data bit eliminates a common phase](shared-plate.svg)

For the eight witnesses, all $2^{24}$ subsets of the 24 possible ordered gate pairs fall into 14 distinct records when grouped by the two spans and the surviving root permutations. We propagated the multiplicity of both choices for each pair at every step. The empty set admits 12 roots. Exactly 90 nonempty choices admit two. The remaining 16,777,125 admit none.

[Lean displacement](Common.lean#L48) · [Lean construction](Common.lean#L89) · [Lean equivalence](Common.lean#L112) · [Exhaustive subset check](common_check.py) · [8192 × 5120 plate](shared-plate-8k.png)

## The Reciprocity Theorem

**In finite rank, a single unequal pair of transposed entries in any real operator commuting with all the gates is enough to construct a shared quarter-turn.** Thus passing from witness permutations to arbitrary real linear operators on the odd readings gives exactly the same existence test for a common square root of minus the identity.

Choose one unit basis vector $e_t$ per partner pair and write $e_{Jt}=-e_t$. Every gate acts by a signed permutation. For a commuting operator $L$ write $M(t,s)=\langle e_t,L e_s\rangle$. Swapping either witness for its partner changes the sign. Applying the same gate to both indices leaves the entry unchanged.

Suppose $M(t,s)\ne M(s,t)$. Every control reads the same value at $s$ and $t$. Otherwise its gate would reverse just one sign and both entries would vanish. Hence $u=t+s$ belongs to $D$. If $u\in A$, translation by $u$ would exchange $t,s$ and force equality. So $u\in D\setminus A$. This is the exact direction needed by the previous construction.

If the test fails, every commuting real matrix is symmetric. Then $\langle w,L^2w\rangle=\lVert Lw\rVert^2\ge0$ for every $w$, ruling out $L^2=-\mathbf1$ on this nonzero space. If the test passes, the permutation root induces an orthogonal operator squaring to $-\mathbf1$ on the odd basis. Its transpose is its inverse, which is its negative. This proves both implications.

The [Lean proof](Reciprocity.lean#L59) verifies the entry argument and [constructs the root](Reciprocity.lean#L89) from a single asymmetry. It uses involutive negation with at most one fixed scalar. The real inner product argument and the dimension and counting arguments below are written proofs.

## The Commutant Dimension Theorem

**One count measures how many independent real operations remain available. Another measures how many of them are skew-symmetric.** Let $m=|d^\perp|/|A|$ and $h=|A\cap D|$. In finite rank the space $\mathcal L$ of commuting real operators satisfies

$$\dim\mathcal L=m|D|/2,\qquad \dim\{L\in\mathcal L:L^T=-L\}=m(|D|-h)/4.$$

To see this, choose one witness as origin and a linear complement to $\langle d\rangle$ in $d^\perp$ to orient the signed basis. Translations act as ordinary shifts up to a constant sign, which cancels between the two matrix indices. A nonzero entry must connect labels differing by a displacement in $D/\langle d\rangle$. Each such displacement has $m$ independent row orbits under translation by $A$, with the entry constant on an orbit. These are all the constraints. Transposition fixes precisely the orbits whose displacement lies in $A/\langle d\rangle$ and exchanges the others in pairs. Each exchanged pair gives one free skew entry.

[Exact signed matrix equations in two basis orientations](linear_check.py) · [Results](verify-all.log)

## The Root Count Theorem

**The same two spans give the number of distinct shared permutation roots.** Set $s=|D|/h$. If $s=1$ there are none. Otherwise the count is

$$\left[\frac{s!}{2^{s/2}(s/2)!}\,h^{s/2}\right]^{m/s}.$$

There are $m$ translation orbits on the witnesses. A commuting root moves every point of any one orbit by the same displacement in $D$. Thus it can reach $s$ orbits, including its own. Reachability is an equivalence relation, with $m/s$ classes. The square $J$ preserves each orbit, but a root cannot preserve one because a fixed displacement applied twice cancels. Thus each class needs a perfect matching. For each matched pair choose one side first. There are $h$ possible displacements $u$ to the other side. The return displacement has to be $u+d$. Every choice works since both displacements miss all controls. Multiplying these independent choices gives the formula.

[Exact counts and explicit rank-six permutations](root_count.py)

## The Phase Capacity Theorem

**For $n$ independent data bits in binary rank $r$, one shared scalar exists exactly when $n\le r-3$.** Independence here means $B(a_i,b_j)=\delta_{ij}$ with all the directions perpendicular to $d$. Each data gate $X_{a_i}$ toggles exactly one readout $x_i=B(t,b_i)$. The associated $Z_{b_i}$ changes the sign when that bit is one.

In this case $\dim A=\dim C=n+1$ and $A\cap D=\langle d\rangle$. Indeed testing a linear combination of the $a_i$ against the $b_j$ recovers all its coefficients. Thus $\dim D=r-n-1$, and the shared scalar test becomes $r-n-1>1$. The bound is attainable by choosing directions from a basis and its dual in the nondegenerate quotient $d^\perp/\langle d\rangle$. An alternating nondegenerate space has even rank, so the minimum allowable rank for a specified $n$ is the least even integer at least $n+3$.

![Eight data addresses with four phases at each, then sixteen data addresses with two signs at each](capacity-plate.svg)

At rank six take $d=32$, pair adjacent bits, and take prefixes of $(8,4),(4,8),(2,1),(1,2)$. There are always 32 witnesses. Each row uses exactly the same family.

| Data bits | Witnesses per data value | Shared permutation roots | Real commuting dimension | Skew dimension |
|---:|---:|---:|---:|---:|
| 1 | 16 | 1,680 | 64 | 28 |
| 2 | 8 | 12 | 16 | 6 |
| 3 | 4 | 2 | 4 | 1 |
| 4 | 2 | 0 | 1 | 0 |

[All 32 witnesses](common_check.py) · [Root enumeration](root_count.py) · [Matrix equations](linear_check.py) · [8192 × 5120 plate](capacity-plate-8k.png)

## The Saturation Theorem

**At $n=r-3$, the gates determine the orthogonal complex structure up to sign. Choosing either orientation gives the full complex matrix algebra on $2^n$ basis addresses.**

Here $m=s=2$ and $h=2$. The skew dimension is one. Any orthogonal complex structure must be skew since its inverse is its negative. A shared one exists, and the only multiples with square $-\mathbf1$ are $I$ and $-I$. Orthogonality matters for this uniqueness.

Choose a witness with data value zero by toggling the nonzero data bits of any witness. It and its image under $I$ lie in different partner pairs. Translate both by all the data words. The resulting $2^n$ pairs of real basis vectors form $2^n$ complex basis lines under $I$. The products of $(\mathbf1\pm Z_{b_j})/2$ project onto individual data addresses. Composing these projectors with the appropriate $X$ words moves one selected address to any other. This gives every matrix unit. Real linear combinations and multiplication by $I$ now give $M_{2^n}(\mathbb C)$. With rational coefficients the same construction gives $M_{2^n}(\mathbb Q(i))$.

This gives a direct link to [P5 and P6 in v6](sources/THEORY.md#L53). For the chosen ordered data bits, label the basis by $x=(x_1,\ldots,x_n)$. Sending its vector to $e_{x_1}\otimes\cdots\otimes e_{x_n}$ intertwines $X_j,Z_j$ with the single-bit operators on factor $j$, since they respectively toggle $x_j$ and multiply by $(-1)^{x_j}$. The shared $I$ supplies one scalar action for the entire tensor representation.

The reduction concerns an operator algebra for chosen data comparisons. It supplies neither a preferred factorization nor a preparation or probability rule. The geometric boundary above uses an additional positivity test.

## Backend interface

[scalar.py](scalar.py) works with a binary comparison matrix supplied as row masks, an active direction and the two lists of gate directions. It uses binary elimination. A positive result contains $u,v$ and applies the turn directly. A negative result gives a basis of $C^\perp$ and expresses each of its vectors in the supplied translation directions together with $d$. Either certificate can be checked without enumerating witness permutations.

The six-bit example uses the low bit as coordinate zero. Each matrix row mask tells which bits contribute to its parity.

```python
from scalar import Obstruction, Turn, solve

rows = (2, 1, 8, 4, 32, 16)
phase = solve(rows, 32, moves=(8, 4, 2), controls=(4, 8, 1))
assert isinstance(phase, Turn) and (phase.u, phase.v) == (1, 2)
assert [phase.apply(t) for t in (16, 17, 48, 49)] == [17, 48, 49, 16]

blocked = solve(rows, 32, moves=(8, 4, 2, 1), controls=(4, 8, 1, 2))
assert isinstance(blocked, Obstruction) and blocked.expansions == ((32, 1),)
```

Here the only remaining silent direction up to span is $d=32$, which is already a translation. [Certificate tests](solver_check.py) cover 768 examples, invalid inputs and the capacity threshold at ranks 6, 64 and 256.

## Verification and sources

Run **bash verify-all.sh** with Lean 4.36.0 and Python 3.9 or newer. The replay builds in a temporary directory. The seven compiled comparison dependencies and eight v6 modules under **input** are source snapshots. The v6 checkout was at b52ee00427ee9f7ac1e694f1b616ac3aac4450c8. The extra extracts under **sources** locate the interface assumptions for the port and adaptive models. They are contextual sources, separate from the compiled dependencies. The script checks the local hypotheses of those models.

The new Lean files compile with warnings treated as errors. Two unmodified upstream v6 modules report unused-variable or unused-simplification warnings. The [log](verify-all.log) retains those diagnostics and the dependency reports. The earlier [witness derivation](Witness.md) supplies the root construction and its information bounds. The [earlier group minimization](Reduction.md) uses separate written arguments.
