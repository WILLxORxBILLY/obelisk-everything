# Which partial tables can live in a group?

Take the same fifteen edges, with two readings per edge, recovery and opposite orders distinguished. Drop both cyclic return and transport for now. There is a test internal to the partial operation. Compare the two bracketings whenever **both are defined**. This test is necessary and sufficient for a faithful group realization. It also determines the minimum possible group size.

## A path criterion with no ambient multiplication

Use an arbitrary zero name on each **undirected** edge. Write $c_{ijk}$ for the answer bit on zero inputs $ij,jk$. As in [the minimum proof](README.md), general inputs just add both bits, and $c_{ijk}+c_{kji}=1$. All sums of bits below are modulo two.

For labels $x,y,z$ both bracketings require $x,y$ and $y,z$ active, and $x,z$ silent, by bilinearity of the [comparison](../six/Incidence.lean). If $x=z$, order reversal twice makes the two answers equal. Otherwise this is a simple path through four sites. The necessary equation is

$$c_{ijk}+c_{ikl}=c_{jkl}+c_{ijl}.$$

Adding the equations for $l,i,j,k$ and $l,i,k,j$ shows

$$q_{jk}=c_{ijk}+c_{ikj}$$

is independent of $i$. This bit measures the **square of a turn** by $jk$ on an edge meeting it. One means the opposite reading, zero means the original reading. No square product on a silent pair has been taken.

For a root $r$ set $w_{ir}=0$, $w_{ri}=q_{ir}$ and $w_{ij}=c_{ijr}$ off the root. Then

$$c_{ijk}=w_{ij}+w_{jk}+w_{ik}.$$

For triples away from the root this is the path equation. [Paths.directed](Paths.lean) treats all positions of the root as well. Conversely these directed weights solve every path equation by cancellation. Thus $q_{ij}=w_{ij}+w_{ji}$, and order reversal gives $q_{ij}+q_{jk}+q_{ik}=1$. Consequently

$$q_{ij}=1+h_i+h_j,\qquad h_r=0,\qquad h_i=1+q_{ri}\quad(i\ne r).$$

The colour of a site is just a way to name this partition. Endpoints have the same colour exactly when the turn has order four on active readings. [Paths.partition](Paths.lean) proves this formula. A simultaneous colour change preserves it.

Any two weight systems for the same partition differ by symmetric edge bits, hence give tables equivalent by renaming the two readings on each edge. A renaming preserves the table precisely if its edge bits sum to zero on every triangle. With one vertex fixed this means $s_{ij}=s_{ri}+s_{rj}$, giving $2^5$ choices. So each partition gives $2^{15-5}=1024$ named tables. There are 32 partitions over fixed sites.

## Sufficiency and the sharp size bound

Here is a hand proof. In any faithful group representation, every triangle gives an eight-element group by [the universal triple result](COMPLETION.md). Each has a sign $t$ taking any reading to its opposite. Adjacent triangles agree on that sign since $t=(-x)x^{-1}$ can be recovered from a shared edge. The triangles are connected through shared edges. Hence $t$ is a common central involution in the generated group.

Choose the root as 0 and let $g_i$ be the five zero-named star readings. The same triple result gives

$$g_i^2=t^{q_{0i}},\qquad g_i g_j=t g_j g_i\quad(i\ne j).$$

The other readings are products of these generators up to sign. There are at most 64 signed ordered words. To construct the group before any possible identifications, multiply a sign bit and a five-bit subset by

$$(a,u)(b,v)=\left(a+b+\sum_{i>j}u_i v_j+\sum_i q_{0i}u_i v_i,\ u+v\right).$$

The correction is bilinear, giving associativity. The zero word is the identity and every square is scalar, so inverses exist. Unit masks realize the generators, with $g_0=1$. Write $H_{ij}=g_i^{-1}g_j$. We have $H_{ij}H_{jk}=H_{ik}$ and $H_{ji}=t^{q_{ij}}H_{ij}$. Assign the zero-named reading to $t^{w_{ij}}H_{ij}$. This is independent of endpoint order and realizes the required product. Edge masks have weight one or two and are distinct. Both signs survive.

Comparisons with all five generators distinguish masks up to complement. Indeed the parity of crossing generator $i$ is the sum of all bits except bit $i$. Thus in any faithful image the only possible further identification sets $\Omega=g_1g_2g_3g_4g_5$ equal to 1 or $t$. This word is central with

$$\Omega^2=t^{\sum_{i=1}^5 q_{0i}}.$$

If the smaller colour class has size $k$, the exponent is $1+k$ modulo two. When $k$ is even, identifying $\Omega$ with either sign would kill $t$. When $k$ is odd, quotienting by either of the central involutions $\Omega,t\Omega$ preserves all 30 readings, since no two edge masks are complementary. This gives a sharp dichotomy. In the odd cases the 64-element group is also possible, and the minimum is 32.

An actor carries precisely when its endpoints have the same colour. Necessity follows by restricting transport to one triangle. For sufficiency, commutation of the masks is exactly the shared-endpoint comparison. A negative-square actor therefore satisfies both [return equations](../six/TRANSPORT.md). This proves transport in the group and hence on the readings.

| Smaller class | Partitions | Carrying edges | Volume square | Minimum generated order |
|---:|---:|---:|---|---:|
| 0 | 1 | 15 | $t$ | 64 |
| 1 | 6 | 10 | $1$ | 32 |
| 2 | 15 | 7 | $t$ | 64 |
| 3 | 10 | 6 | $1$ | 32 |

## The missing origin

In the five-bit mask space the all-ones vector spans the radical of the commutation form. Quotienting by this vector gives the four-bit label space. The square bit descends precisely when complementary masks have equal squares, namely when $k$ is odd. These are exactly the [six plus ten choices of origin](../six/SIGNS.md) already found by translating the quadratic refinement. A singleton isolates a chosen site. Two triples specify a missing origin by their common sum. This identifies precisely which of the 32 partitions a four-dimensional square reading could see.

All 32 classes can even be seen inside the [single 64-element model](EDGES.md). Starting with its oriented readings, replace each $e_{ij}$ by $\Omega^{h_i+h_j\bmod 2}e_{ij}$. The exponent adds modulo two along active paths. When both inputs cross the partition, the two factors of $\Omega$ give the sign $t$. The modified squares are exactly the desired ones. This changes which two of the four lifts are used over a crossing edge. Sign renaming alone could never change the squares.

## Evidence and limits

[Paths.lean](Paths.lean) proves the path and colour identities. [Independent check](paths.py) and [log](logs/paths.txt) compute the affine rank from the 120 ordered input entries with order constraints. The 32 constructed representatives and their distinct renamings exhaust all $2^{15}$ solutions out of $2^{60}$ choices after order. The check also constructs the groups and both possible order-32 quotients, verifies all signed active products and computes transport by its defining equation. Universal necessity for arbitrary targets in the general colour cases is the hand argument above, drawing on the Lean triple result. The monochromatic order theorem is separately formalized in [Hub](Hub.lean). Neither a faithful realization nor partial associativity is supplied by the unsigned grammar.
