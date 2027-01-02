# 31.4 · The ambient frame and its unused coordinates

Use the integral lift from [30.15](../30/WEYL.md). In formulas, $U_a$ is the induced unitary on the 35-dimensional space of complex traceless symmetric eight-by-eight matrices, $D_x$ the projection on the seven diagonal directions in frame $x$, and $P_a$ the line projection on the centered root tensor. The Hilbert product is Hilbert–Schmidt. Root reflections act by real orthogonal conjugation. The 135 frames come from the 1,080 antipodal lines of squared length four. They transform by the eight specified turns. [lift.py](lift.py) uses integer matrices scaled by 8, 128 and 28 for $U,D,P$ respectively. It checks the actions and normalizations. Its basis consists of the seven nonconstant Walsh diagonals and the symmetric off-diagonal pairs multiplied by two, all divided by $\sqrt8$.

Let $S$ be the real span of the $P_a$ in the Hermitian matrices and $N=S^\perp$. Write $J$ for an all-ones matrix of the relevant size and $R$ for the normalized blind projection on position coordinates. Explicitly $108R=36I-9C+4J$, where $C_{xz}=B(x,z)$ on nonzero singular labels. The exact frame calculations are
$$
 \begin{aligned}
 (\langle P_a,P_b\rangle)&=(48I+J)/49,\\
 (\langle D_x,D_z\rangle)&=9(I-J/135-R)+189J/135,\\
 \sum_x D_x&=27I,\qquad D_x\in S .
 \end{aligned}
$$
Thus $S$ has dimension 120 and contains identity. Its 1,105-dimensional orthogonal complement includes every purely imaginary Hermitian matrix. Both spaces are invariant under the eight commands. The inclusion and both Gram identities are checked by integer products in [channel.py](channel.py). Here and below directions are real Hermitian directions, allowing complex quantum devices.

<!-- page -->

## 31.5 · Only fifteen starting comparisons

Use pullback order to name rows. A terminal wait word pulls detector 1 back to charged label $a$. The product with the first sign is $\chi_f$ with $f=1\mathbin{\mathrm{xor}}a$, where $\chi_f(x)=(-1)^{B(f,x)}$. There are 115 possible $a$ and 58 such $f$ that are singular and nonzero. For $f=0$ or charged, the entire product is visible. For a singular $f$ its blind component is
$$
                         R\chi_f=16R e_f
$$
by the binary comparison table. A prelude now acts on this label. The same fixed detector and the same two endpoints are used throughout.

Let $h(f)$ be the shortest suffix length for $1\mathbin{\mathrm{xor}} f$. If a turn takes $f$ to a singular label of strictly smaller $h$, use that label as parent, taking the first available turn in numerical order. Iteration reaches one of these roots.

| $h$ | Starting labels | Remaining prelude length |
|---:|---|---:|
| 2 | 6, 18, 20 | 4 |
| 4 | 9, 15, 33, 40, 51, 65, 72, 85, 96 | 2 |
| 6 | 189, 219, 231 | 0 |

Starting from a root, pulling the probe along the reverse of the parent descent realizes the required blind row. Each descent step saved at least one unit of suffix budget. Thus concatenating the requested prelude in pullback order stays within the root budget. This is a reuse of matrices in the design, and the device never requests an extra turn. No inverse command is inferred. The supplied turns happen to be involutions.

The ordinary breadth-first search and [allocation table](data/lift.json) verify this reduction. The 396 probe rows on the next page cover 107 distinct singular labels when all admissible preludes are included. Labels alone discard the route. Different rows reaching the same label can be physically different.

<!-- page -->

## 31.6 · A short nonstationary representation

For each starting label $f$ choose a Hermitian seed in $N$ fixed by every supplied turn silent on $f$. Generate all its conjugates while moving $f$ by the same commands through the allotted depth. Keep one copy per equal (matrix, label). The exact seeds in [lift.py](lift.py) and [solver.py](solver.py) yield

| Starting level | Number of seeds | Rows per seed | Total |
|---|---:|---|---:|
| 2 | 3 | 92 | 276 |
| 4 | 6 and 3 | 10 and 19 | 117 |
| 6 | 3 | 1 | 3 |

Here is a reproducible recipe. In its eight-line frame each silent reflection permutes the coordinate axes up to signs. Act on the 36 unordered symmetric tensor coordinates, then on ordered entries of their endomorphisms. Assign a signed integer constant to each consistent orbit of the entries linked by silence and transpose. Inconsistent sign orbits get zero. Use symmetric transpose for the real part and antisymmetric for the imaginary part. The seed routine fixes the enumeration and integer values. Restrict to the traceless space. Project the real part off $S$ with the first Gram inverse in 31.4. Conjugation commutes with this projection. Remove the common integer factor of each part and divide each by one plus the integer square root of twice its squared Frobenius norm. Use this same scale throughout each orbit. Each seed has norm below one.

The action is checked on all outgoing edges before the depth boundary, with the exact labels retained. Equality of both parts together is checked. This prevents a fictitious merge in which the real and imaginary components come from different prefixes. Silent-subgroup averaging is only used to design a short list. Invariance before projection is checked directly as well.

<!-- page -->

## 31.7 · Interpolation and preparation

Let $M$ have these 396 rows in real and imaginary Hilbert–Schmidt coordinates and let $f_j$ be the corresponding labels. Put
$$
 G=MM^\top,\quad T_{jx}=16R_{f_j x},\quad
 Z=T^\top G^{-1}M.
$$
Write $Z_x$ for row $x$ converted back to a Hermitian operator. The [certificate](BOUNDS.md) proves $G$ invertible and $\|Z_x\|_2<45$ in Frobenius norm. Consequently
$$
 Z_x\in N,\quad RZ=Z,\quad \langle M_j,Z_x\rangle=T_{jx}.
$$
The $Z_x$ span 50 dimensions. For example the blind projection of all two-answer tests has rank 50 by [29.24](../29/CELLS.md), and 31.5 lists their complete singular part. This can also be checked directly on $T$.

Write the actual input $x$ as the density
$$
          \rho_x=(1-p)I/35+pD_x/7+e Z_x,
          \qquad p=7/8,\qquad e=1/13000 .
$$
Indeed $45e<1/280$, so every state has strictly positive eigenvalues and unit trace. A preparation procedure is supplied with the input label. The eight pre-release unitaries are precisely the frame commands, with no stage counter. The first two terms track the actual position. The last term generally tracks a different matrix along each history. It stays perpendicular to all ordinary charged measurements.

For any accessible singular $f$ choose $M(f)$ by moving its seed along the parent path in 31.5. If a prelude acts by $V$ and sends $x$ to $z$, pull $M(f)$ back by $V$. The closure check gives
$$
       \operatorname{tr}(M(f)VZ_xV^*)=16R_{fz}.
$$
Here the subscript $fz$ denotes a matrix entry. This identity is only for the admitted budget. Equating $VZ_xV^*$ itself with $Z_z$ would invalidate the construction.
