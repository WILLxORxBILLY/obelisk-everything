# D · Designing cancellations at both spectral edges

The four-unit template in [08 A](../08/Orders.md) has a special exact property. **Every cut is blind at every even tick.** This is a constraint on an actual continuation, regardless of measurement precision. It suggests a family with simultaneous cancellations at both edges.

## A commutator in cut coordinates

Use positive right cut distances $1,\ldots,n-1$ and path adjacency $A$. For $a>b>0$ of equal parity set
$$
 F=e_a e_b^t-e_b e_a^t,\qquad X=AF-FA.
$$
Choose $n\ge a+2$. The lower triangular part of $X$ has unit contributions at $(a\pm1,b)$ and negative ones at $(a,b\pm1)$, omitting index zero. Turn each entry $w$ at $(i,j)$ into a rectangle $w(\delta_i-\delta_{i-1})\otimes(\delta_j-\delta_{j-1})$ in wall distances. Call the result $W(a,b)$. Each cell is legal since $i>j$. Its margins vanish and double prefix summation returns the chosen cut coordinates, with symmetrization giving $X$ in the [07 normalization](../07-walk/Acquisition.md). Thus this prescription uses ordinary table preparations. For signed linear combinations take the positive and negative parts **after** cancellation.

The support of $X$ is checkerboard odd. The actual prefix operator $(AX+XA)/4$ switches parity and diagonal taps see only even support. This proves the all-even blindness, also for every sum of these templates. Conversely, blindness at all even ticks on the installed taps forces the even part to vanish by the full rank theorem of 07 applied to that part.

For $x=\pi j/n,\ y=\pi l/n$ the unnormalized sine transform of $X$ is
$$
 2(\cos x-\cos y)(\sin(ax)\sin(by)-\sin(bx)\sin(ay)).
$$
The diagonal modes vanish identically. In fact among symmetric matrices, absence of the sine diagonal is equivalent to being a commutator with a skew matrix. Divide each off-diagonal entry in the sine basis by the difference of the two distinct eigenvalues. On the odd checkerboard this skew matrix may be taken checkerboard even by projecting its entries. This characterizes the real subspace. The displayed integer construction supplies a sublattice.

For $(a,b)=(3,1)$ one gets exactly the four-unit witness. The transform becomes
$$8\sin x\sin y(\cos x-\cos y)^2(\cos x+\cos y).$$
This also exhibits the eighth order directly. Double differencing to wall cosines multiplies by $4\sin(x/2)\sin(y/2)$. The paired high edge $(\pi-x,\pi-y)$ reverses the cut transform and negates the tick eigenvalue. The diagonal observation weights agree, giving cancellation at even time and doubling at odd time. [Numerical cross-check](checks.py) compares the factored expression against the original cell cosine sum to absolute tolerance $10^{-65}$ for 33 mode and size choices. At the central cut for distinct frequencies the contribution per unordered mode pair is the displayed transform times
$$
 4\sin(nx/2)\sin(ny/2)((\cos x+\cos y)/2)^t/(5n^2)
$$
for the padded experiment.

## An arithmetic rule for the family

For a signed combination, the order is exactly $2+d$, where $d$ is the first nonzero total Taylor degree of its cut transform about zero. At the low edge the two sine factors from differencing shift degree by two. At the high edge those factors are units but the odd-odd cost adds two. The sign reflection above applies termwise. Taylor coefficients of the symmetric wall transform are precisely the moment tests up to nonzero scalars, by expanding the two cosines at zero and at $\pi$.

Equivalently find the first nonzero determinant sum
$$
 \sum_{a,b} c_{ab}(a^{2u+1}b^{2v+1}-b^{2u+1}a^{2v+1}),\qquad u>v\ge0
$$
in increasing $u+v$. The exact order is $2(u+v)+6$ because the cosine difference starts at degree two and multiplication cannot annihilate a nonzero leading form. The first weights are $w=ab(a^2-b^2)$ and $w(a^2+b^2)$. This is a smaller arithmetic design problem with a direct physical compiler.

| Combination | Positive mass | Order |
|---|---:|---:|
| $W(3,1)$ | 4 | 8 |
| $W(6,2)+W(7,1)-W(9,1)$ | 6 | 10 |
| $W(5,1)+W(7,5)-W(8,2)$ | 10 | 12 |

For six the first weights are $384+336-720=0$. For ten the first weights are $120+840-960=0$ and the next sum is $120\cdot26+840\cdot74-960\cdot68=0$. See [compiler](wedges.py) and [all nontrivial tests through detection](wedges.json). In particular $K(6),K(7)\in\{10,12\}$. These examples do not assert that every extremal pattern lies in this subspace.

## Two comparisons with the recovered record

The [Dec 21 power means](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md#L63-L74) involve unequal lengths. Take $1,\ldots,7$ and multiplicities $(2,3,0,5,0,3,2)$ on the same grid. The mean differences vanish through five and equal $48/7$ at six. Cross multiplication and cancellation give weights $(1,-6,15,-20,15,-6,1)$. The tensor in [B](General.md) has mass 64 and order eight, with $M_{26}=-23592960$. Thus it really transfers but is far from mass-optimal. Neither a prime-length decoder nor a Beal equation follows in reverse. Ordinary projection in B preserves equal length and does not enforce a product collision at an arbitrary slope.

Over characteristic zero take a normalized homogeneous cubic kernel obeying $c(u,v)+c(u+v,w)=c(v,w)+c(u,v+w)$. Normalization leaves $Au^2v+Buv^2$. The $uvw$ coefficient forces $2A=2B$, sufficient by expansion. Thus up to scale the only nonzero kernel here is
$$ c(u,v)=uv(u+v)=((u+v)^3-u^3-v^3)/3. $$
With $u=x^2,v=y^2$ its signed evaluation is **exactly** $M_{24}$, equivalently one third the signed third power sum of $s$ by margins. In reverse it is necessary but insufficient. The six-cycle with positives $(5,3),(10,5),(13,0)$ and negatives $(5,5),(10,0),(13,3)$ in distance coordinates has $M_{24}=0$, $M_{11}=-1024$ and $M_{22}=18432$. This is a precise comparison under the stated additive law.

For a different, binary cubic comparison take the [recovered associative cocycle contract](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/recovery-20261228/reports/Codex-six-branch-moments-cocycles-and-Turok-AUDIT.md#L8-L12) on three bits, $f(x)=x_1x_2x_3$, $c(x,y)=f(x)+f(y)+f(x+y)$ over $\mathbb F_2$. This illustrative cubic has zero commutator. Associativity follows by telescoping. In a zero-margin table the comparison parity reduces exactly to $\sum D_{ab} f(L(a)+L(b))$ modulo two for a supplied labeling $L$. With binary distance labels the four-unit template gives zero. Swapping labels 1 and 3 gives one, since only $(4,1)$ now XORs to seven. Same wall order, opposite verdict. [Replay](checks.log) includes both. This demonstrates the missing label map. I could not identify a uniquely named cubic associative comparison kernel in the fetched reports, so I make no identification with a more specific kernel.
