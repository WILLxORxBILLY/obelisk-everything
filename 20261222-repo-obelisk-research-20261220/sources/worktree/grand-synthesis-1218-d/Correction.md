# An exact reduction for conditional third moments

[Circuit chapter](P/Chapter.md) · [Locate chapter](L/Chapter.md) · [All 84 coordinate splittings](sharp.json)

P047 forces real operand constraints even when the previous rank test has slack. L123 gives a causal rival that meets a proposed family of constraints yet misses the target. Their conclusions are compatible. Bringing the alternating-space decomposition of the quantum memory work to conditional moments gives an exact intermediate theorem. All ranks and expectation symbols in this chapter use the binary field. E is a parity sum, with no division by support size.

## 1. Repair the rival before using it

The final answer in L123 translates the first eight inputs by 77. The actual code at rollout lines 29174 and 29181 uses **29**. The seven operand pairs are

    (119,214) (5,191) (827,929) (323,2005)
    (2602,2676) (1534,6556) (14326,5781).

Number wires from zero. Each operand is the XOR of the selected wires. Append one AND at each step, then read out mask 28951. The core has 133 accepted inputs. Their XOR is 29. Translation by m adds m to their XOR because 133 is odd, so only 29 centers it. Under mask 77 the residual XOR is 80.

Append twelve factors \(1+x_{8+2j}x_{9+2j}\) and multiply each into the result, for \(7+12+12=31\) ANDs. There are \(133\cdot3^{12}=70,681,653\) accepted points. The last 24 variables need a centering convention too. The three allowed pairs 00, 01, 10 have XOR 11. Under the stated centered coordinate transport each tail pair must be translated by 11, or one must center the moment variables after evaluating the unshifted factors. Equivalently use \(1+(1+y)(1+z)\) on centered coordinates. Translation costs zero ANDs. The native Boolean test evaluates uncentered tail factors. The global moment calculation uses centered tail coordinates.

Write z for the 32 coordinates obtained by applying the column map D in [the checker](rival.py) to this centered domain. Rank D is 32. The plane
\[
q(z)=(1+z_0)(1+z_1+z_2+z_9)
\]
pulls back to complementary tests of masks 161 and 5. The exceptional vectors \(2^{20},2^{24}\) pull back to 135 and 82. Evaluating all 256 core arguments proves the four values of q times the core on every translate of their span XOR to zero. Multiplication by the common tail preserves the identity.

[Mask 29](receipts/circuit-29.json) reproduces the original digest beginning 9d78883a9b58. [Mask 77](receipts/circuit-77.json) produces 23a6e918b05a and fails the global first and pair moments. The causal counterexample survives the repair.

## 2. Independently reconstruct the target

For each of 16 assignments let its star be the set of coordinates required by that assignment. The target \(S_4\) accepts the union of the star subcubes in the supplied coordinates. Expand Boolean OR as XOR over all nonempty products of star indicators. Each product fixes to one the union of its stars. A degree-k monomial summed over a subcube with more than k free coordinates vanishes by pairing inputs differing at an unused coordinate. A conditional cubic uses at most five factors, including the two plane masks. Only unions leaving at most five free coordinates matter. Symmetric difference of their expanded point lists gives **8,481 points** representing all moments through degree five. This small list gives the correct parity sums for these moments only.

For the rival, the centered tail has zero first moments, nonsingular alternating pair blocks and odd total mass. The restricted core has zero mass and first moments. Consequently every conditional term with a tail factor through degree three vanishes, by factoring the parity sum. Only the centered core contributes. The global pair matrix uses the direct sum of the core matrix and twelve hyperbolic planes, transported by D. [Independent results](rival.log)

| Test | Target | Corrected rival |
|---|---:|---:|
| Global pair rank, identical matrices | 32 | 32 |
| Conditional pair rank, identical matrices | 4 | 4 |
| \(E[qz_1z_{16}z_{20}]\) | 1 | 0 |
| \(E[qz_1z_3z_{24}]\) | 0 | 1 |
| Ranks of \(E[qwrs]\) on the common pair kernel, for \(w=z_{20},z_{24},z_{20}+z_{24}\) | 0, 8, 8 | 0, 2, 2 |

Thus even agreement of both pair matrices along with cancellation and a genuine causal gate count can miss the conditional cubic.

## 3. Exact minimum number of core coordinates

**Model.** Let f be any odd-mass Boolean table on \(n\) bits. Its centered linear readings form an n-dimensional space V. A linear part has a unique affine representative with \(E_f[u]=0\), since \(E_f[1]=1\). Put \(H(u,v)=E_f[uv]\). This is alternating by \(u^2=u\). Assume H is nonsingular. Choose a plane indicator q with two independent linear normals a,b in V and any fixed offsets. Suppose \(E_f[q]=E_f[qu]=0\) for every \(u\in V\).

A competitor may make an arbitrary invertible affine change of input and then compute \(F(x)G(y)\) on two disjoint coordinate sets. Both plane normals must be core readings of x. Require agreement with f on global moments of degrees zero through two and q-weighted moments of degrees zero through three, including repeated arguments. Impose no gate cap.

Define
\[
N=\{u\in V: H(u,a)=H(u,b)=0,\quad E_f[quvw]=0\ \text{for all affine }v,w\}.
\]
Then the **minimum core size** is
\[
\boxed{d_{\min}=n-\operatorname{rank}(H|_N).}
\]

**Lower bound.** The two factors have odd mass. Center their individual variables. Mixed pair products have parity zero, so V is the H-orthogonal direct sum of the two coordinate spaces. Nonsingularity makes the tail space nondegenerate. The tail is orthogonal to a,b. For a centered tail form u, expand v,w into core, tail and constant parts. With no further tail factor the tail mean is zero. With at least one further tail factor the core degree is at most one, and its q-weighted sum vanishes by hypothesis. Thus the tail lies inside N. Any nondegenerate subspace of N injects into its quotient by the radical, so the tail size is at most the restricted rank.

**Attainment.** Split off a maximal nondegenerate subspace B in N by repeatedly taking a pair with pairing one and passing to its orthogonal complement. Its dimension is the restricted rank. Choose core coordinates spanning \(B^\perp\), which contains a,b. Express f in these coordinates and put \(F(x)=\bigoplus_y f(x,y)\). This Boolean marginal preserves every core-only moment, including the q-weighted ones. On each symplectic pair of tail coordinates use the truth table supported at 01, 10 and 11. Its mass is odd, each first parity is zero, and its pair parity is one. The product G of these pair tables realizes H on B. The product FG matches all global moments through order two. Its conditional terms involving the tail vanish by the preceding calculation, and those of f vanish by B lying in N. The core-only terms match by marginalization. This proves equality, including the cases B empty and N degenerate.

A large kernel can have a large radical. Only the hyperbolic pairs can be detached while preserving the global form. The same step in the word algebra decides which directions support a coherent matrix block and which remain central. The forms act on different spaces.

## 4. The full inherited catalog

[sharp.py](sharp.py) recomputes each representative from the 16 stars. It intersects the affine third-moment kernel with the centered subspace and the two orthogonality equations, splits the restricted form, verifies that the core contains the normals, and checks the direct sum. The native comparison kernel separately measures each of the 84 restricted ranks. The first calculation uses archived orbit labels. The second computes every labeled member separately and asserts equality for each one. An earlier working calculation put the constant first in a routine expecting it last. Both calculations below use the corrected coordinate order, with the affine constant last. [Detailed histogram](sharp.log)

| Core coordinates | L123 lower bound, regrouped | Exact minimum in this model |
|---|---:|---:|
| Up to 8 | 144 | 48 |
| 9–16 | 768 | 96 |
| 17–22 | 4,320 | 3,264 |
| 23–27 | 14,816 | 7,232 |
| 28–31 | 3,648 | 10,368 |
| 32 | 480 | 3,168 |
| Total | 24,176 | 24,176 |

The three middle-to-high bins in L123's final answer were added incorrectly. The first numerical column here agrees with the underlying histogram at rollout line 29224. Its two headline counts, 24,032 above eight and 480 at 32, survive. The new theorem strengthens the lower bound on **23,280** planes. The minimum is necessarily even because n is 32 and every alternating rank is even.

On plane 15760, the old affine map has rank 16, hence the earlier lower bound 17. Here N has dimension 14 with zero radical. The detachable tail has dimension 14. The true minimum for the prescribed moments is **18**. The construction supplies the masks in [sharp.json](sharp.json). On 3,168 planes no nonempty tail can be detached at all.

This theorem does not assert that the marginal F has a low-cost circuit, that every 31-AND DAG factors, or that any such product agrees with the full target. A lower bound against unrestricted circuits still needs a causal implication. [P047](P/Chapter.md) attacks precisely that part. P048 was active at the cut and is kept separate.

## 5. Five tests exhaust the core, even though their individual prices sum to thirty

The [simultaneous theorem](Weave-proof.md) replaces N by the intersection of the test kernels. Here is the result on the actual 32-input target. For any family let \(W=(\bigcap_i N_i)^\perp=\sum_i N_i^\perp\). Orthogonal complements and dimensions are taken in the **global** nonsingular H. Write \(r(W)=\dim(W\cap W^\perp)\). Then
\[
d_{\min}=\dim W+r(W).
\]
Indeed the common kernel has dimension \(n-\dim W\), and its radical is exactly \(W\cap W^\perp\). This also gives an intrinsic characterization. The core must contain W and be nondegenerate. Each radical vector needs a distinct partner outside W. The optimal construction in section 3 attains exactly that extension.

For two families with forced spaces U and V, their common price minus the sum of the individual prices is
\[
r(U+V)-r(U)-r(V)-\dim(U\cap V).
\]
Overlap saves dimension. Additional radical directions consume it. These contributions can have opposite signs **on the very same target**. For example planes 15756 and 15757 cost 6 each and 10 together. Planes 15756 and 16355 cost 6 each and 14 together. Thus the minimum is neither subadditive nor superadditive, and as a normalized set function is neither submodular nor supermodular. This is the exact point at which a rule that merely subtracts duplicated dimensions loses a theorem.

The 48 cheapest labeled tests have individual price six. In the table below each test requires its two displayed coordinates to be zero. The family grows down the rows. Coordinate numbers begin at zero.

| Plane added | Coordinates | Common kernel dimension | Restricted rank | Radical | Minimum |
|---|---|---:|---:|---:|---:|
| 15756 | 0, 1 | 27 | 26 | 1 | 6 |
| 15757 | 0, 2 | 23 | 22 | 1 | 10 |
| 16952 | 4, 5 | 18 | 16 | 2 | 16 |
| 21063 | 17, 19 | 13 | 10 | 3 | 22 |
| 22402 | 21, 23 | 8 | 0 | 8 | 32 |

The eight remaining vectors span a totally isotropic space. They provide no detachable pair. A basis in bit-mask notation is 5138, 16658, 2622972, 8521212, 34210950, 134874216, 537526676, 2148139386. Their pairings all vanish. Six independent inputs per plane is therefore a poor estimate even when the five individual prices are **added**, with no discount for overlap.

| Number of tests from the 48 | Subsets checked | Lowest minimum | Highest minimum | Requiring all 32 |
|---|---:|---:|---:|---:|
| 1 | 48 | 6 | 6 | 0 |
| 2 | 1,128 | 10 | 14 | 0 |
| 3 | 17,296 | 12 | 20 | 0 |
| 4 | 194,580 | 18 | 28 | 0 |
| 5 | 1,712,304 | 20 | 32 | 2,400 |

Five is least **within this 48-element family**. In the larger catalog even a single test can cost 32.

[Direct labeled calculation](joint.py) forms 561 elementary conditional tensors from the 33 affine coordinates, including the constant. It adds the required ones by bilinearity in the plane masks, checks the zero sums, and intersects the two perpendicular constraints with the centered kernel. Each of the 24,176 results agrees with its orbit representative in old rank, dimension and minimum. The membership list is inherited. [Exhaustion](sets.cpp) intersects five linear equations per selected plane by pivoting one remaining vector against each equation. It splits off a unit-paired pair at a time for rank. Every increasing subset is visited once at each size. A different binary elimination in Python checks the entire two-test histogram and all successive witness spaces. The native comparison program checks the five ranks independently of that elimination given the restricted matrices. [All histograms](joint.log) · [Input masks and kernels](joint.json)

## 6. A second obstruction removes the plane condition and changes the tests

There is a more direct way to eliminate **all** independent affine products for the exact target. Use the global cubic \(T(u,v,w)=E_f[uvw]\), without a plane. If \(FG\) agrees through the global cubic, the centered reading space is a direct sum and every mixed triple has a singleton factor of mean zero. Projection P onto the first summand satisfies
\[
T(Pu,v,w)=T(u,Pv,w).
\]
This is linear in the 1,024 entries of P. Symmetry reduces it to \(32\binom{32}{2}=15,872\) equations. The coefficient at column i, row l of P in equation \(i,j,k\) is \(T(l,j,k)\), with the other block \(T(i,l,k)\) at column j. The identity always solves the equations. [The checker](centroid.py) exhibits [1,023 independent equations](pivots.json) by their triples. It computes every cubic twice, once from the quadrature and once by counting star unions whose missing coordinates lie inside the monomial. Both give kernel exactly the scalar line. Over the binary field the only two choices are zero and identity. A nonempty proper direct factor would give a third choice. This rederives the significance of the centroid in P026.

This last proof uses a different set of measurements. It rules out any nontrivial affine product matching all global cubic readings even if no particular plane is internal to either factor. The earlier theorem prices partial tests and constructs every optimum. The nonlinear translation in the 31-gate rival of P026 escapes the affine-factor argument and even reproduces centroid dimension one. The two arguments together explain why improving a moment test and proving an unrestricted gate bound are separate tasks.
