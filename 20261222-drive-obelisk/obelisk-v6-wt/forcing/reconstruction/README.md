# From the two exchanges to a complex qubit

**A detector that respects three definite outcomes of the original exchanges has exactly the complex qubit form, once bounded quadratic pooling is assumed.** Calibration then fixes every transition probability. Neither a complex scalar nor a third question appears in the detector test.

The shortest route through the proofs is [the signed records](Odd.lean), [the six comparisons](Sectors.lean#L101), [the calibrated rule](Reconstruct.lean#L53) and [the opposite predictions](Phase.lean). The comparison of two possible preparations is exact. The argument makes no claim about how many experimental trials can estimate a probability.

## What comes from exchange

The [one exchange law](../axiom/README.md) with three distinct ports gives a [fixed-point-free partner map](../consequences/Partner.lean). Choose one pair of partners. A mark picks either partner or both. In two slots there are eight records after dropping the one that picks both partners twice. Let $X$ swap slots, $Z$ reverse the second mark, and $C$ reverse both. The [combinatorial calculation](../consequences/Quarter.lean) gives

$$
XZ=CZX,\qquad (XZ)^2=C .
$$

Identifying opposite records gives the four names. On these names $X$ exchanges *is* with *isn't* and $Z$ exchanges *both* with *neither*. The two actions commute on the names. Keeping the two records behind each name preserves the difference between the two orders.

## Where the real numbers enter

We now choose real differences $g(s)=f(s)-f(Cs)$ on these records. This is additional structure. Every such $g$ is odd under $C$, and every odd assignment occurs by taking $f=g/2$. The discarded record would contribute zero. The four independent values are those at the representatives

$$
(\mathrm{here},\mathrm{pair}),\quad(\mathrm{pair},\mathrm{here}),\quad
(\mathrm{here},\mathrm{here}),\quad(\mathrm{here},\mathrm{there}).
$$

Write the values as $(a,b,s,t)$. The actions are $(b,a,s,-t)$ and $(a,-b,t,s)$. We take the counting inner product, summing products once per opposite pair. This choice supplies a squared norm $n(v)=v\cdot v$ **at the level of the representation**. The primitive ports still carry no metric.

In the orthogonal basis $v=(a,b,c,d)$ with $c=(s+t)/\sqrt{2}$ and $d=(s-t)/\sqrt{2}$, the two exchanges act by

$$
Xv=(b,a,d,c),\qquad Zv=(a,-b,c,-d),\qquad XZ=-ZX .
$$

[Odd.lean](Odd.lean) checks the identification and change of basis in both directions. The later theorems concern this finite representation. They use the mark operations and can be applied wherever these operations occur. They do not need the full strength of the original exchange law.

## One condition on definite answers

Imagine giving a detector two preparations for which $Z$ is certainly positive. Can that detector tell how this same answer was prepared? Require it to give the same normalized response in that sector. Make the same demand separately for negative $Z$ and positive $X$. Each sector can have its own response. Agreement on negative $X$ will follow.

Here is the complete hypothesis for a detector calibrated at a unit input $u$. A weight $w$ is defined on all real contrasts, including unnormalized ones.

* **Bounds.** $0\le w(v)\le n(v)$.
* **Pooling.** $w(v+t)+w(v-t)=2w(v)+2w(t)$ for every $v,t$.
* **Definite answers.** In each of $Zv=v$, $Zv=-v$, $Xv=v$, the weight is a constant times $n(v)$.
* **Calibration.** $w(u)=1$ and $w(r)=0$ for some unit $r$. The impossible input is left unspecified.

The first two assumptions imply that $w(v)=v\cdot Av$ for a unique real symmetric $A$. [Pooling.lean](Pooling.lean) proves this by polarization. The bound controls the additive cross term on bounded intervals, which gives real linearity. Quadratic pooling is a substantial premise.

### Six scalar comparisons suffice

Use the aligned real basis $e_1,e_2,e_3,e_4$. Take each of the following pairs $(s,t)$.

| Definite answer | $s$ | $t$ |
|---|---|---|
| $Z$ positive | $e_1$ | $e_3$ |
| $Z$ negative | $e_2$ | $e_4$ |
| $X$ positive | $e_1+e_2$ | $e_3+e_4$ |

For each row check only

$$
w(s)=w(t),\qquad w(s+t)=2w(s).
$$

These compare three equal normalized responses per row. [Sectors.lean](Sectors.lean#L81) proves equivalence to the full definite-answer condition under bounds and pooling. For each row the restriction of $A$ has equal diagonal entries and zero off-diagonal entry in that orthogonal equal-length basis. The first two rows require $A_{11}=A_{33}$, $A_{22}=A_{44}$, $A_{13}=A_{24}=0$. The last gives $A_{12}=A_{34}$ and $A_{14}=-A_{23}$. Thus exactly four parameters survive,

$$
A=\begin{pmatrix}
p&x&0&y\\
x&q&-y&0\\
0&-y&p&x\\
y&0&x&q
\end{pmatrix}.
$$

Writing $\psi_v=(a+ic,b+id)$ makes this precisely the action of
$\left(\begin{smallmatrix}p&x-iy\\x+iy&q\end{smallmatrix}\right)$.
[ComplexForm.lean](ComplexForm.lean) verifies the correspondence with every Hermitian two-by-two matrix. The bounds further restrict which ones are detector effects.

### Why six is minimal in this class

This paragraph is a separate dimension argument. Lean checks sufficiency and the matrix form above.

Consider any fixed list of homogeneous linear equalities on weight values, independent of the calibration input, that accepts every calibrated qubit transition. Those transitions span the four-dimensional space just displayed. Indeed the sum of an antipodal pair gives $n$, and the differences for the three axes give the $X,Y,Z$ scores. Fewer than six equalities on the ten-dimensional space of real symmetric quadratic forms leave at least five dimensions. Take a surviving form $f$ outside the displayed four-dimensional space.

Its minimum $m$ and maximum $M$ on the unit sphere exist and differ, since a constant there would give $f=mn$. Then $(f-mn)/(M-m)$ still passes every equality because $n$ passes. It satisfies pooling and the bounds, attains one at some unit input and zero at another, yet lies outside the qubit space. Thus at least six such comparisons are needed even with calibration free to vary. This count allows arbitrary fixed homogeneous linear comparisons. It says nothing about nonlinear tests, adaptive tests, or tests designed for a single known $u$.

## What the missing sign measures

In the aligned frame the unique symmetric involution anticommuting with both $X$ and $Z$, up to reversal of its answers, is

$$
Yv=(d,-c,-b,a).
$$

[Axes.lean](Axes.lean#L87) proves uniqueness. It also checks $ZXY=K$, where $Kv=(-c,-d,a,b)$. Multiplication by $i$ in the complex encoding is precisely $K$. The earlier turn $XZ$ also squares to $-I$ but anticommutes with both exchanges. A complex scalar must commute with them. [Third.lean](Third.lean) proves the general correspondence between a third sharp anticommuting observable and a commuting orthogonal complex structure for a fixed pair.

There is an independent characterization of the same four parameters. Call a change $F$ hidden from the original exchanges if it preserves the real inner product of every pair of inputs and commutes with $X$ and $Z$. [Squares.lean](Squares.lean) classifies all such changes as the same orthogonal transformation on each of $(a,c)$ and $(b,d)$.

| Requirement on a symmetric score | Exactly the surviving scores | Full normalized response space with mixing |
|---|---|---|
| $w(Fv)=w(v)$ for every hidden $F$ | span of $I,X,Z$ | disk |
| $w(FGv)=w(GFv)$ for every hidden $F,G$ | span of $I,X,Y,Z$ | ball |

The second requirement is equivalent to the six comparisons under bounds and pooling. To see the mechanism, take $D(a,b,c,d)=(a,b,-c,-d)$ and $T=(I+K)/\sqrt 2$. Both are hidden. Comparing their orders at $DTv$ gives $w(Kv)=w(v)$, since $T^2=K$ and $DTDT=I$. Polarization forces $AK=KA$. Conversely a hidden change preserves the $Y$ coefficient or reverses its sign, and these signs multiply in either order. [Comparisons.lean](Comparisons.lean) proves both classifications. Treating every hidden change as individually invisible would erase $Y$.

## Why calibration fixes the probability

For any unit $v$ let $v^\perp=(-b,a,d,-c)$. The matrix form gives $w(v)+w(v^\perp)=p+q$. Applying the bounds at the certain and impossible inputs gives $p+q=1$, hence $w(u^\perp)=0$ even though the impossible input was unspecified.

A positive quadratic form vanishing at $z$ has zero cross term against $z$. Otherwise varying $t$ in the value at $v+tz$ would make it negative. Apply this to $w$ at $u^\perp,Ku^\perp$ and to $n-w$ at $u,Ku$. These four vectors are an orthonormal basis. [Calibration.lean](Calibration.lean) and [Reconstruct.lean](Reconstruct.lean#L37) give both directions of the result,

$$
\boxed{w_u(v)=(u\cdot v)^2+(Ku\cdot v)^2=|\langle\psi_u,\psi_v\rangle|^2.}
$$

For unit inputs this is the Born transition probability. The quantities
$r(v)=(2(ab+cd),2(ad-bc),a^2+c^2-b^2-d^2)$ give the three exact expectations. Then $2w_u(v)=1+r(u)\cdot r(v)$ for unit inputs. [Ball.lean](Ball.lean) proves that the full set of unit inputs covers the sphere and finite convex mixtures cover precisely the closed ball. Every mixture has the same triple as a mixture of two antipodes. These descriptions of a full state space assume access to the indicated inputs, mixing and allowed questions.

## A direct test by forcing

Take $\psi_+=(1,i)/\sqrt 2$ and $\psi_-=(1,-i)/\sqrt 2$. They agree on the squared magnitudes of **every original record** and on every symmetric score invariant under all hidden changes. Their $X,Z$ scores both vanish. Their $Y$ scores are opposite. The detector calibrated at $\psi_+$ gives one on $\psi_+$ and zero on $\psi_-$.

[Phase.lean](Phase.lean) proves that the retained data cannot recover this detector. The two possible preparations give a disagreement, while two identical copies give agreement. On independent copies this yields the surjective disagreement projection used by [the Cohen argument](../Cohen.lean#L200), relative to countably listed dense requirements. The witness already establishes the single-input failure. In the other direction the three exact expectations recover every calibrated transition. No random physical outcomes are generated by the forcing argument.

## Which premises matter

* [Dropping the comparisons](Phase.lean#L63) permits $w(v)=a^2$, bounded, pooled and calibrated at $e_1$. It gives zero at $Ke_1$ where the transition formula gives one.
* Dropping pooling allows $w(v)=n(v)h(w_{e_1}(v)/n(v))$ off zero and $w(0)=0$, with $h(t)=3t^2-2t^3$. This increasing function fixes zero and one. The new weight retains the bounds, calibration and definite answers. At $e_1\pm\sqrt3 e_2$ each value is $5/8$, so the pooled sum is $5/4$ instead of $2$. This is a direct calculation.
* Dropping the impossible input permits $w=n$. Dropping the lower bound permits the $Z$ score itself, which reaches one and zero but can be negative.

The unresolved foundational step is the origin of the real contrasts, their normalization and pooling, and the rule for definite answers. The calculation leaves the [incidence counterexample](../consequences/Countermodel.md) intact. A physical interpretation would also require a preparation and detection mechanism. Composition of systems, measurement updates and dynamics are open here.

## Companion results for System O

[Normal.lean](Normal.lean) treats a general anticommuting pair of real linear involutions. Using the positive eigenspace $L$ of the first, the map $(p,q)\mapsto p+Vq$ identifies the space with two copies of $L$. It preserves the sum inner product for symmetric involutions. The full linear commutant acts by the same arbitrary endomorphism on both copies. This proves the real normal form and multiplicity statement in the operator part of the repository's T5 question.

[Operational.lean](Operational.lean#L123) proves the real O2 equivalence for symmetric involutions with nonscalar second observable. Constant normalized positive-outcome weights on each first-outcome sector are equivalent to $UV+VU=2\kappa I$ for some real $\kappa$. The nonscalar condition matters because a scalar second observable has constant weights for every first question.

## Replay

The [recorded replay](check.txt) used Lean 4.36.0 and a built Obelisk v6 checkout at commit `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8`. From this directory run

```sh
shasum -a 256 -c SHA256SUMS
./check.sh /path/to/obelisk-v6
```

The script builds the 28 listed modules into a fresh temporary directory using the checkout's built dependencies, treats warnings as errors and rejects reported proof placeholders. The archive includes the prior local sources and explanatory notes. The main checkout is unchanged.

Some links in the earlier studies refer to files in the separate Obelisk v6 checkout. Place the extracted project next to that checkout to follow their relative paths.
