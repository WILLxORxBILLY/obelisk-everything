# What a cut of entropy can tell us

## From the two setpoints to the launch response

In the supplied meridional chart put $d=1-h$ and $r^2=x^2+z^2$, $r\ge0$. The remainder is $D=(dI+xX+zZ)/2$. Since $(xX+zZ)^2=r^2I$ its eigenvalues are $(d\pm r)/2$. The two projections have squared distances $2r^2,2d^2$ from the apex. Consequently
$$
 \operatorname{dist}^2(V,A)-\operatorname{dist}^2(R,A)
 =2(r-d)(r+d)=-8\det D.
$$
The signed setpoint difference, the squared-radius imbalance and the determinant carry exactly the same scalar information up to fixed factors. Counting them as independent constraints would triple count. Zero determinant includes the apex. The height, axis and admissibility restrictions still matter. See [Distance](../../../obelisk-v7/core/Obelisk/Readings/Distance.lean), [FormBoundary](../../../obelisk-v7/core/ObeliskV6/Bridges/FormBoundary.lean) and [Primitives](../../../obelisk-v7/core/Obelisk/Primitives.lean).

Along a normalized qubit launch with $h=0$, $x(0)=z(0)=0$, binary entropy in nats is $\ln2-r^2/2+O(r^4)$. Thus the second derivative of the squared-distance difference is four times the entropy loss curvature. This uses the two-component chart, and the algebraic distance formula extends to the interior. It does not make the launch an exterior cell.

## The exact missing terms on a patch

For a smooth launch from $I/2^n$ write $c_P$ for the derivative of a Pauli mean and $w_S=\sum_{\mathrm{supp}P=S}c_P^2$ for nonempty supports. Partial trace kills words extending beyond $A$. Taylor expansion at the scalar matrix and trace orthogonality give
$$F(A)=-S_A''(0)=2^{|A|}\operatorname{Tr}(\dot\rho_A^2)=\sum_{S\subseteq A}w_S,\qquad w_\varnothing=0.$$
All patch values determine every weight by the alternating sum $\sum_{A\subseteq S}(-1)^{|S|-|A|}F(A)$, because each proper subset contribution cancels. For a bipartition instead observe only
$$L(A)=F(V)-F(A)-F(V\setminus A).$$
This is the weight crossing the cut. If only pair and singleton slopes exist, the pair weights are precisely the real coordinates of [the pooled sensor](Pool.md). In particular $2w_{ij}=L(i)+L(j)-L(ij)$. Here $L(i)$ denotes the cut isolating $i$.

**Exact general rank.** Allow all supports of sizes two through $p\le n$. The rank of the full cut table is
$$\sum_{\substack{2\le j\le p\\j\ \mathrm{even}}}\binom nj.$$
Indeed with side signs $z_i=\pm1$, the crossing indicator for $S$ is
$$1-2^{1-|S|}\sum_{T\subseteq S,\ |T|\ \mathrm{even}}\prod_{i\in T}z_i.$$
Expand the two all-on-one-side indicators to obtain this formula. Only even characters occur and the constant is fixed by vanishing on the empty cut. The columns for even supports are independent by descending degree, since each has a distinct nonzero highest character. Thus they span. Nonnegativity cannot restore global injectivity since a strictly positive vector admits small perturbations along any kernel direction.

**A stronger collision than a hidden pair.** Give model A weight two on $123$ and one each on $12,14,24$. Give model B weight two on $124$ and one each on $12,13,23$. For a triple $ijk$ exactly two triangle edges cross whenever the triple crosses. Thus replacing a weight-two triple by its three unit edges preserves every cut. Both replacements give the same multigraph. The models have the same total loss five and zero single-site losses, yet $F_A(13)=0$ and $F_B(13)=1$. Even the full cut record augmented by total and individual losses misses the location of a genuine joint response.

These are valid states near launch. Set $\rho(t)=2^{-4}(I+t\sum_S\sqrt{w_S}Z_S)$ with $Z_S$ the product of $Z$ on $S$. Trace is one and the operator bound $|t|<1/(3+\sqrt2)$ ensures positivity. The statement concerns curvature, not equality of finite-time entropies. A read of patch $13$ is a one-bit repair on this two-model promise.

**Exact linear repair.** If all nonsingleton supports up to $p$ are allowed, supply the weights of every odd support of size at least three. Subtract their cut contributions and solve for even weights by the triangular expansion above. The number of supplied scalars equals nullity and is optimal among linear side readings. Singleton weights are fully invisible to cuts and must also be supplied if desired. When measurements must be patch curvatures one can select as many independent extra rows by extending a basis with rows of the invertible full subset table. This does not prescribe a physical apparatus for measuring a derivative.

The [beam calculation](../Derivations/volumes/J.md) gives $(\det J)''=-\operatorname{Ric}(k,k)$ at fresh launch. A postulate identifying normalized patch entropy loss with focusing cannot be inferred from the algebra. Under that postulate these models predict identical whole-patch focusing but different focusing on the two-site subpatch, provided the normalization and beam correspondence are held fixed. The example isolates the missing physical information before any choice of curvature dynamics.
