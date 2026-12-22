# What the fusion boundary tells a turning sensor

**Scope correction.** The [argument from otherness](../otherness/Otherness.html) grants no angular coordinate. This chapter adds a first harmonic and uses a particular representation in [the pairing algebra](../chatgpt-intake/ObeliskV6/Analysis/Substrate/PairingSpace.lean). Its determinant-zero set characterizes contrast under those conditions. That identification alone cannot locate a physical fusion process in a cell.

11 December 2026 · Companion to [The turn the cell did not take](../cell-and-milieu/CELL.md)

**Fix the brightness straight ahead and straight behind. How different could the two sideways views be?** For a particular family of angular responses the answer is exact. The greatest difference is attained precisely on the determinant-zero boundary of the real Obelisk pairing law.

## One cell, two roles

In *Magnetospirillum gryphiswaldense*, a [membrane-bound protein helps align a chain of magnetic particles with the axis of motion](https://www.nature.com/articles/s41564-019-0512-8). The field gives the bacterium an axis along which to move. [Popp et al.](https://pubmed.ncbi.nlm.nih.gov/25394370/) found that oxygen sensing influences which pole tends to lead. Changes in oxygen could reverse the overall swimming direction of a population. These are distinct functions of orientation and regulation. Neither observation establishes internal rehearsal of alternatives.

## The mathematical identification

Consider the response family

$$r(\phi)=a+x\cos\phi+y\sin\phi,\qquad a\geq 0,\quad x^2+y^2\leq a^2.$$

This is a proposed sensor model, independent of the magnetic example above. It is nonnegative at every angle. Put $u=(\cos(\phi/2),\sin(\phi/2))$. Double-angle identities give

$$r(\phi)=u^\mathsf{T} M u,\qquad M=\begin{pmatrix}a+x&y\\ y&a-x\end{pmatrix}.$$

This is exactly [Obelisk’s pairingOp](../chatgpt-intake/ObeliskV6/Analysis/Substrate/PairingSpace.lean#L46) on the coordinates $(a,x,y)$. The unit-vector representation uses a half angle. Rotating the physical sensor once changes $u$ to $-u$ and leaves the quadratic reading unchanged. That sign is a feature of this parametrization. No physical spinor has been measured.

In the project’s Ising model, four endpoints admit two fusion channels, $1$ and $\psi$, when two $N$ lines fuse. The two diagonal entries of $M$ are the readings at 0° and 180°, denoted F and B. [Changing the pairing](../chatgpt-intake/ObeliskV6/Analysis/Substrate/PairingSpace.lean#L145) exchanges x and y. The diagonal entries in the second pairing are the readings at +90° and −90°, denoted L and R. This identification concerns the two pairs of readings. The full exchange is a reflection. A physical quarter-turn of the coordinate axes would also change one sign.

$$F=a+x,\quad B=a-x,\quad L=a+y,\quad R=a-y.$$

Multiplication gives the sharp constraint

$$4FB-(L-R)^2=4\det M\geq 0.$$

For fixed nonnegative F and B choose $a=(F+B)/2$, $x=(F-B)/2$ and $y=\pm\sqrt{FB}$. Both signs attain the bound. In particular, the exact determinant-zero condition is equivalent to $|L-R|=2\sqrt{FB}$. At the all-zero apex there is no signal. Even away from the apex, one dark front or back view forces L and R to agree.

## The question that gets lost

| Scene | F | B | L | R | det M |
| --- | ---: | ---: | ---: | ---: | ---: |
| Light from the left | 1 | 1 | 2 | 0 | 0 |
| Light from the right | 1 | 1 | 0 | 2 | 0 |
| Weaker contrast | 1 | 1 | 1.5 | 0.5 | 0.75 |
| Light straight ahead | 2 | 0 | 1 | 1 | 0 |

The first two scenes agree in one pairing and separate maximally in the other. Their matrices are twice [the two recoupled channel projectors](../chatgpt-intake/ObeliskV6/Analysis/Substrate/PairingSpace.lean#L164). Knowing that a point is on the boundary and knowing F and B gives the magnitude of the missing component y. **One further sign determines which way the contrast points** when FB is positive. In the interior its magnitude is also missing if only F and B are given.

A distinction I previously missed is that the earlier [one-bit detector](../cell-and-milieu/CELL.md) also specifies the contrast. In this notation its known contrast fixes $x^2+y^2$ at any background. Once x is given, only the sign of y can remain unknown, even in the interior. The boundary is sufficient for that reduction at fixed F and B. Knowing the contrast separately also suffices. We can now ask whether an organism or artificial agent retains the missing distinction, can access it before turning, and uses it to choose. These require a write, a read and a causal route into action. A passive detector can satisfy the same equality. The model alone supplies neither a biological realization of topological fusion nor a threshold for cognition.

The first-harmonic assumption matters. For example, the nonnegative function $r(\phi)=(1+\sin\phi)^2$ gives F = B = 1, L = 4 and R = 0, violating the bound. It has a second harmonic.

## Verification

[Turn.lean](Turn.lean) imports the existing [pairing law](../chatgpt-intake/ObeliskV6/Analysis/Substrate/PairingSpace.lean). It checks the polynomial form of the half-angle relation for a unit vector, nonnegativity, both pairs of readings, the identity, equality criterion, attainability, the mirrored channel pair and two separating examples. [Lean 4.36.0 passed with warnings treated as errors](check.txt). All eight results use only the three standard axioms. The trigonometric interpretation, biological discussion and proposal about cognition are outside the formal result. The project supplies the Ising recoupling convention. This standalone companion does not modify Obelisk’s registry of results.

Run from the workspace root with the existing compiled dependencies at chatgpt-intake revision bcc0082ba77e69a513a7da940a16c0c6ee299566.

~~~sh
cd chatgpt-intake
lake env lean -DwarningAsError=true ../fusion-turn/Turn.lean
~~~
