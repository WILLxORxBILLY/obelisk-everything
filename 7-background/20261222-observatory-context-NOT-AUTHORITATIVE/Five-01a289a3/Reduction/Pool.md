# When time replaces separate sensors

[The core two-sheet lemma](../../../obelisk-v7/core/Obelisk/Readings/ConeJointPBH.lean) isolates cancellation. A pooled eigenmotion with both projections nonzero requires a shared eigenvalue. [KrylovPBH](../../../obelisk-v7/ObeliskV6/Analysis/KrylovPBH.lean) uses the sheet condition to eliminate blindness over all iterates on the cone, treating stationarity separately. [Sizes three and four](../../../obelisk-v7/ObeliskV6/Analysis/KrylovPBHSmall.lean) illustrate polynomial certificates. Here we vary both sensor and network in a separate deduction.

## Arbitrary linear dynamics

Put $x_v\in\mathbb R^m$ at each named site. Run the same known matrix $T$ everywhere. Meeting $a=uv$ emits one trace
$$y_a(j)=h_a T^j(x_u-x_v),\qquad 0\le j<m.$$
Allow arbitrary initial vectors. Subtract $x_1$ everywhere. Let $b_a$ be the oriented incidence row with column one removed. For every complex eigenvalue take a matrix $U_\lambda$ whose columns form an eigenspace basis. Assemble
$$M_\lambda[a,:]=b_a\otimes(h_a U_\lambda).$$
**All relative states are recoverable iff every matrix has full column rank.** Failure gives a blind eigenmotion. A nonzero real or imaginary part supplies a real counterexample. Conversely zero traces through time $m-1$ stay zero by the characteristic equation. Their kernel is invariant under simultaneous evolution. If nonzero its complexification contains an eigenvector, giving a failed rank test. This includes Jordan blocks.

**Robust version.** Minimum distance counting whole traces is the smallest number of rows whose deletion makes any one $M_\lambda$ lose full column rank, zero if already deficient. Indeed deleting the support of a difference hides it. Conversely failure on the retained rows supplies such a difference. Apply [the erasure and error criterion](Network.md). For one-dimensional eigenspaces, discard meetings annihilating the mode and divide the remaining rows by their nonzero scalar. One recovers precisely the incidence and minimum-cut laws, one graph per mode.

**Free real sensors.** Write $g=\max_\lambda\dim\ker(T-\lambda I)$. Some assignment of real rows works iff the meeting multigraph contains $g$ edge-disjoint spanning trees. To prove necessity expand a full minor for a largest eigenspace along its $g$ column blocks, ordered by mode. A nonzero term requires $g$ disjoint sets of $s-1$ rows each giving a nonsingular scaled incidence minor. A disconnected set kills a component indicator after rooting, and a tree has determinant $\pm1$ by deleting leaves. Thus the sets are trees.

Conversely for a mode of multiplicity $q$, use $q$ trees. Over the complex numbers choose each row on tree $i$ to restrict to coordinate $i$ on this eigenspace. Such an extension exists by basis extension. Its minor is nonzero, so that minor as a polynomial in the sensor entries is nonzero. Multiply one such polynomial per eigenvalue. The product remains nonzero and cannot vanish everywhere on a real grid of unbounded size, by repeated univariate root counting. Hence a **single real choice** works simultaneously. The same proof multiplying across finitely many allowed erasures gives simultaneous protection iff each surviving graph contains the requisite trees. Different failures may use different trees in the proof. The installed sensors stay fixed.

## Restricted sensors from COPY

For $m=\binom k2$ take $h_a$ the zero-one mask of a role cut. Replace separate replies with their **sum**. With distinct diagonal rates the eigenspaces are coordinate axes, so every meeting recovers its individual crossing differences by time separation. Equivalently the Vandermonde determinant is the product of the nonzero rate differences. Every optimal [fixed separate-read protocol](../Derivations/Network.md) transfers with its whole-meeting distance. This charges time samples in place of simultaneous outputs and assumes exact arithmetic.

For one common rate $T=\lambda I$, time adds nothing. Over the reals these masks span the whole coordinate space because
$$2e_{ij}=\delta(\{i\})+\delta(\{j\})-\delta(\{i,j\}).$$
Choose a basis of actual masks and assign one to each of $m$ disjoint trees. Tree propagation followed by basis inversion works. Necessity follows from the minor proof. This gives the **exact existence criterion under the restricted menu** for this case. The free-row simultaneous polynomial proof alone cannot justify arbitrary finite menus.

Over the binary field a pooled parity instead sees only the vector of degrees modulo two. Each cut is the sum of its singleton cuts, with the only dependency among all singletons their total. The rank is $k-1$. Every triangle is invisible, and the triangles through one fixed role are independent by their opposite edge. Their count $m-k+1$ exhausts the kernel. With all cuts on every link of a connected network the irreducible extra cost is $(s-1)(m-k+1)$ bits. Give the non-root-role edges per relative graph, then solve the remaining star from the degrees. Over the integers the singleton identity permits division by two on attained data, so reducing modulo two *before* decoding is what loses the distinction.

## Two witnesses

On three sites with three roles give each meeting a distinct singleton mask. Every pair is observed on a path. At distinct rates relative rank is six. With a shared rate rank is at most three by output count. For two coincident rates rank is at most $3+2=5$ by the two blocks. [Enumeration](test.py) attains each upper bound across 27 nonempty schedules. At distinct rates only six schedules achieve six.

For six sites take paths $(j,j-1,j+1,j-2,j+2,j-3)$ modulo six for $j=0,1,2$. Listing edges gives the complete graph once. Assign each path its own singleton cut on three roles. With one shared rate real rank is 15 and binary rank 10. There are five relative triangle bits. One obtains three independent real coordinates per relative site, two parity coordinates, or three binary coordinates with separate reads.

[Exact checks](results.txt) · [Earlier observation algebra](../Derivations/Operators.md)
