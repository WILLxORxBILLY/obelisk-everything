# 29.16 · A discarded system is forced by a future choice

Fix plus type, full shared orthogonal turns or a subgroup with the ordered pair orbits of 29.17. This includes the actual eight. Require the staged optimum $(N-1,a)$ with a single common second reader given only its new query and the residual carrier. In particular the reader is not told the previous answer or question. All continuing access to an external system would count as residual space.

**Theorem.** For each fixed first query, any isometric dilation of its outcome-forgotten channel needs an environment of dimension at least
$$
               e=(s-1)(s+2)/2.
$$
This is attainable when the final environment can be measured by a POVM. On the eight the minimum dimensions in temporal order are 255 before the question, 120 after the answer and **135 in the discarded factor**. This is the least Stinespring dimension for a channel implementing the task with the stated persistent widths. It does not count additional space for measuring the environment, holding a classical copy or a unitary implementation of a POVM.

**Residual rigidity.** At the second cut take one possible density per grade, one fixed matched effect per grade. Let $P_y$ project onto the fixed space of the latter. Every admissible density at $y$ lives there. The trace inequality of 29.7 for $h=1$ is tight at $a$. Therefore the chosen densities are pure, have squared overlap $c$ in every unequal pair and sum to $(N/a)I$. The return effect at $y$ has trace at most one by testing that sum. It is exactly the corresponding projector. Thus **all** histories with this grade, including every first request and answer leading to it, give the same pure residual. The legal turns permute its lines. The proof does not require the residual to have been encoded by a unitary applied to a fixed blank.

The next step determines the phases. Without this step the rank count on the discarded factor would not follow from the marginal return probabilities.

<!-- page -->

## 29.17 · Removing the phase ambiguity in every plus rank

Assume the ordered distinct nonzero pair orbits are indexed by the two charges and the pairing. Witt extension gives this for the full orthogonal group. On the eight [direct orbit closure](../28/rigidity.py) verifies it for the installed generators. Set $t=s/2$, $k=t^2$. Gauge the unit vectors to have positive overlap with the zero representative. As in [28.6](../28/FRAME.md) each turn then permutes the vectors up to one common scalar. Write $G=I+H/(s-1)$. Tightness gives $H^2=(N-1)I+2H$ with zero diagonal and unit off-diagonal moduli. Within-charge entries are signs by reversal symmetry. Counts for a fixed nonzero first label follow by Fourier summation, excluding itself and zero.

| First label | Odd silent | Odd hit | Even silent | Even hit |
|---|---:|---:|---:|---:|
| odd | $k-1$ | $k-t$ | $k-1$ | $k+t$ |
| even | $k-t$ | $k$ | $k+t-2$ | $k$ |

Write $A,B$ for the odd-odd signs and $C,D$ for the even-even signs. The common mixed phases are $z,w$ from odd to even. Testing $H^2$ against column zero, conjugating the second equation, yields
$$
 (k-1)z+(k+t)w=2-(k-1)A-(k-t)B,
$$
$$
 (k-t)z+kw=2-(k+t-2)C-kD .
$$
The first left side is $(t+1)/t$ times the second. If $C=D=1$ the second right side is $4-2k-t$ with modulus greater than $2k-t$. For both negative it is $2k+t$, also impossible. Thus the second right side is $t$ or $4-t$.

<!-- page -->

## 29.18 · The complement is an algebraic constraint

The first right side can only be $3-2k+t,1+2k-t,t+1,3-t$. For $t\ge4$ the scaled value of $4-t$ is $3-t+4/t$, strictly between $3-t$ and $t+1$ and distinct from the two extremes. Hence $A=C=-1,B=D=1$. The phase equation becomes $(t-1)z+tw=1$. Equality in the reverse triangle inequality gives $z=-1,w=1$. Exactly this Gram arises from $u_x$ of 29.8 after multiplying nonzero vectors by $2q(x)-1$. Undo that gauge. All optimal residuals are now in the canonical odd frame under one isometry.

For the fixed first query, let $W$ dilate the channel, retaining every discarded system in its environment for the proof. By 29.11 and purity at the two cuts one has
$$
                           W v_x=u_x\otimes h_x
$$
for unit environment vectors. The outcome can be read by a POVM on a dilation environment. For a minimal Stinespring dilation this follows by isometric comparison with the dilation carrying the classical outcome labels. Equivalently, any other Kraus list is an isometric mixing of a minimal list. In particular $|\langle h_x,h_y\rangle|\le1/(s-1)$ for $x\ne y$ by dividing input overlaps by the nonzero odd-frame overlaps. This already gives environment rank at least $a$ by 29.7's trace argument.

The input vectors have rank $N-1$ and just one linear dependence $\sum_x c_x v_x=0$ by the positive lower bound on $S$. Its support has at least $1+1/c$ labels by diagonal dominance. Its absolute coefficients are invariant under the turns, since these permute the input lines and preserve norm of the unique normalized dependence. At most $2s-2$ labels are missing. Both nonzero orbits are larger. Choose input phases so each nonzero coefficient is positive. **Only the zero label could have coefficient zero.**

<!-- page -->

## 29.19 · Why 134 is impossible

Taking components on the odd factor gives
$$
                  \sum_x \chi_i(x)c_x h_x=0 \qquad (i\in A).
$$
Thus the coordinate rows of $x\mapsto c_x h_x$ belong to the span of even characters, including the constant. Their row space $L$ is invariant under the turns. Indeed after fixing the dependence, any turn permutes the input vectors on its support up to one common scalar. The canonical $u_x$ are permuted exactly. Dividing Gram entries shows that $h_x$ on the support are permuted by an isometry. The zero columns outside it are harmless.

In even Fourier coordinates this representation is two trivial lines plus the two nonconstant eigenspaces in 29.8. The latter are irreducible and inequivalent over the complex numbers. On nonzero even grades alone the algebra of commuting matrices has dimension three by the diagonal and the two pair orbits. The three nonzero orthogonal spectral projections already exhaust it, so no further invariant splitting or equivalence is possible.

The dimension of $L$ is at least $a-1$ since at most one vector was removed. Either nonconstant eigenspace alone plus both trivial dimensions is too small for $s\ge8$. Thus $L$ contains both, giving dimension at least $e-1$. If $c_0\ne0$, evaluation at zero is nonzero on $L$. Both nonconstant subspaces vanish there, forcing an additional dimension.

If $c_0=0$ and $L$ has dimension exactly $e-1$, the span of the supported $h_x$ has no invariant line. Yet if $h_0$ lay in it, its line would be invariant. Indeed each input turn preserves the zero line. Dividing its Gram entries by the odd-frame entries, including at zero, makes the isometry on the supported $h_x$ preserve that line as well. So the environment must gain a dimension in this case too. This proves 29.16. The construction of 29.10 attains the bound, and uses only the specified odd and nonzero even coordinates. The proof does not assert uniqueness of the minimizing environment.
