# The symplectic orbit is determined by positive triples

**Verdict — proved as written for the corrected minimum in every dimension in its domain.** The input consists of the complete positive triples with consistent endpoint names. Only endpoints that occur have to be named. The entire symplectic orbit of the selected distinct profiles is recovered, including the rank. The minimum supplementary information is **zero bits**.

[Lean source](OrbitRigidity.lean) · [Axiom lists](OrbitRigidity.log) · [Kernel replay](kernel.log) · [Interactive 3D reconstruction](frame/viz/Orbit.html) · [Decoder](recover.py) · [Native checks](receipts.json)

## 1. What the record forced

### Statement

Let a finite symmetric zero-diagonal binary comparison table have binary rank $2m$, put $q=2^m\ge16$, and select its $q(q+1)/2$ distinct nonzero profiles. Assume the population has symmetric difference greater than $q-1$ from every nonzero hyperbolic singular locus. Among these populations consider those attaining the corrected minimum
$$
N_3=q^3/16-q/8.
$$
An observed line is the unordered triple $\{x,y,x+y\}$ with all three profiles selected and $B(x,y)=1$. Its three points are distinct. The formal ternary relation contains all their orderings. In the code the polar sign for contact is $b(x,y)=(-1)^{B(x,y)}=-1$.

**Two such extremizers have isomorphic positive-third incidence if and only if an additive bijection of their binary ambient spaces preserves the polar form and transports the selected set.** This is the symplectic orbit condition. The ambient spaces may initially have different sizes. The proof of [orbitFromTriples](OrbitRigidity.lean#L2253) even allows different table types, ranks, edit parameters and names. Equality of the triple counts forces equality of q by strict increase of $q^3-2q$. [completeInvariant](OrbitRigidity.lean#L2353) includes the reverse implication. Because the zero vector is fixed by every additive bijection, including zero in the sign function H is harmless.

The [admissible class](OrbitRigidity.lean#L2232) lists the original hypotheses. The proof obtains its frame through [chartOf](OrbitRigidity.lean#L2240) from the earlier equality theorem. The proof of [inhabitedEveryRank](OrbitRigidity.lean#L2370) gives an actual admissible table and recording for every allowed pair of parameters. No coordinate chart, quadratic form, insertion set, origin, layer or preferred basis is supplied to the observation.

### How to read the orbit

Put $s=q/8$. Count the lines through each observed vertex. The exceptional addition has degree $q(q-1)/8$, the ordinary additions have degree $q(q-2)/8$, and every other vertex has degree at most $q/2+1$. The implementation of the projected degree counts both other endpoints per line, so each of these numbers is doubled there.

1. **Keep the ordinary additions O.** They are exactly the second-highest degree class. For each vertex x that meets every p in O, write $M_x(p)$ for the unique third endpoint of their triple. Call this set of vertices U. [Visibility](OrbitRigidity.lean#L1120) proves the test is exact.
2. **Identify the layers.** The proof constructs three affine copies of a common binary vector space S of size s. U consists of precisely $2s$ surviving sites among those $3s$ possibilities. There are no extra survivors on the opposite side. Two members of U are in the same layer precisely when the images of their partner maps intersect. In this case the images coincide. Add an empty layer if only two layers are represented.
3. **Read displacements.** A common partner $M_x(p)=M_y(r)$ gives $p+r=x+y$. For any same-layer pair this defines a permutation of O by translation. All shifts occur because any translate of $2s$ sites in $3s$ meets at least s of them. Thus composition of the permutations already recovers S.
4. **Choose coordinates temporarily.** Choose a survivor as origin of each occupied layer. Use the same binary basis of S in all layers. The subsets of unoccupied sites have total size s. Changing origins translates the three sets independently. The other choices are a single common invertible binary linear map and a permutation of the layers. The decoder returns the lexicographically least triple of masks in the finite examples.

### A smaller observation suffices

After finding U, **erase every other name**. On U retain only the following four-place relation, permitting repeated vertices. For $x,y,z,w\in U$, let R hold if there exist ordinary additions p,r and partners a,b with all four observed lines
$$
\{p,x,a\},\quad\{r,y,a\},\quad\{p,z,b\},\quad\{r,w,b\}.
$$
Neither p,r nor a,b is stored. [readPair](OrbitRigidity.lean#L1286) proves
$$
 R(x,y,z,w)\quad\Longleftrightarrow\quad x+y\in S\quad\text{and}\quad x+y=z+w.
$$
The self-comparison $R(x,y,x,y)$ says that x and y belong to the same layer. The equivalence classes of those ordered pairs are the displacements. The relation has only $q/4$ vertices. Its literal four-place truth table need not be an efficient encoding.

**The decisive step is that every addition can be read off three surviving endpoints.** For arbitrary shifts u,v there exists x with $x,x+u,x+v\in U$. The obvious counting bound at density exactly two thirds is zero. Suppose there is no such x. Each of the $3s$ translated triples, counting positions with multiplicity, then has at most two survivors. The sum of their occupancies is $3|U|=6s$, so every occupancy is two. Write f for the binary survivor indicator. The four translates based at $x,x+u,x+v,x+u+v$ each give an equation. Adding the first three equations and subtracting twice the fourth yields $3f(x)=2$, impossible. The proof also covers zero and equal shifts. See [corner](OrbitRigidity.lean#L1242).

Consequently the pair classes of $(x,y)$ and $(x,z)$ add to that of $(y,z)$. Every entry of the group table is determined this way. Any isomorphism of R therefore induces a single linear map on S. This rules out making independent changes of basis in different layers. [The additive step](OrbitRigidity.lean#L1363) · [Recovering the orbit from R](OrbitRigidity.lean#L2400) · [Extraction](OrbitRigidity.lean#L2453)

![Addition from the survivor relation](frame/viz/Corners-small.png)

### Why the map extends

The geometric step is now formalized. The [ordinary frame](OrbitRigidity.lean#L458) follows from the equality conditions by character sums and the prohibition against a double loss. The [residual plane](OrbitRigidity.lean#L718) supplies three nonzero directions, giving the three layers. In a convenient frame the ordinary population is $a+S,b+S,a+j+S,b+j+S$. The layer origins are $r_i=a+b+d_i$ for the three nonzero vectors in the second anisotropic plane.

Matching a surviving point in each nonempty layer determines a translated origin. The partial permutation of layer indices extends over empty layers. The six generators $e,j,b,r_0,r_1,r_2$ have the same quadratic signs and polar pairings in both frames after the independent shifts. They are perpendicular to S. Their span together with S admits the prescribed partial isometry. The identity $a+b=r_0+r_1+r_2$ carries a to the correct ordinary coset. The [extension theorem](OrbitRigidity.lean#L1622) matches vectors outside the partial span by counting each joint pattern of pairings and quadratic sign, then enlarges the span. [matchRoots](OrbitRigidity.lean#L1899) and [realize](OrbitRigidity.lean#L2046) build the ambient isometry. [sketchRigid](OrbitRigidity.lean#L2141) proves that it transports the entire population, including points absent from every line.

## 2. What it did NOT force

The orbit allows a change of coordinates. The theorem does not say that a specified incidence isomorphism is itself a linear map on every named vertex. For example, in the first q=16 fixture, the selected vertices 1, 4, 5, 16, 20 are isolated. If they are included in the naming, exchanging 1 and 4 fixes every triple. It breaks $1+2=3$ on selected points because $4+2=6$. [Checked swap](swap.log). The endpoint-only version needs no isolated names. A separate question concerns extension of each prescribed permutation on that support.

The conclusion concerns the distinct profile set at this extremal threshold. Repetitions of table rows, incomplete lists of lines, unrelated endpoint names for each event and arbitrary nonextremal populations lie outside its scope. No further observation or time evolution is used.

**A real collision under a weaker read.** The q=64 representatives numbered 24 and 26 have the same degree histogram, the same earlier colored four-cycle record and the same layer sizes. Their gap masks are $(3,5,23)$ and $(3,5,53)$. The two smaller gap sets have intrinsic pair directions. Add these directions and count survivor pairs of that displacement in the third layer. In the displayed coordinates this is $001+010=011$. There is one pair in the first example and none in the second. Swapping the small layers preserves the sum. A common change of basis transports the test.

![Orbit separation at rank twelve](frame/viz/Orbit-small.png)

## 3. Exact minimum repair

[zeroBit](OrbitRigidity.lean#L2361) and [quartetZero](OrbitRigidity.lean#L2429) invoke `Obelisk.recovery_iff_constant_on_fibres` directly. The target is the set of all finite coordinate presentations symplectically equivalent to the state, so equality of targets is exactly orbit equality. Each attained record has a single target. The decoder needs one possible auxiliary symbol, or **zero supplementary bits**. No nonnegative bit cost is smaller. There is no collision of distinct orbits on either complete read within the proved domain.

The code in [recover.py](recover.py) forgets the ordinary labels after forming R. It computes every entry of addition from the resulting pair classes. The [first stored quartet record](quartets-24.json) and [second example](quartets-26.json) can be decoded with no ambient data. Enumeration of all ordered bases is deliberately limited to small experiments for running time.

| Independent check | Result |
|---|---|
| Lean 4.36.0 strict single-file source | 113 theorems and the guarded Obelisk criterion, all axiom lists checked |
| Kernel replay | 431 declarations in OrbitRigidity, no exclusions there. The only skipped declaration in the earlier dependency chain was the compiler implementation `Split._unsafe_rec`. |
| Saved controls | 34 earlier controls and 16 requests or paired receipts replayed. All 188 entries of the two earlier manifests still matched. |
| Native recovery on the 41 sealed representatives, two renamings each | Largest layer-size fibre has 10 targets and requires 4 bits in this finite family. Every decoded quartet fibre has one target. |
| Additional sample at q=128 | Three populations, two relabellings each. Each gave 32 marks and all 256 additions. These are sample checks. |
| Interactive visualization | 2,328 shared-partner witnesses checked. All 41 saved masks reproduced. Headless Chromium exercised both sizes, 68 addition cells, relabelling and rotation. |

The two native packages verify finite fibres. Lean carries the universal result. [Native requests and checked SHA-256 responses](receipts.json) · [Decoder results](reconstructed.json) · [Proof audit](audit.log) · [Browser check](browser.log)

## 4. Next foundational reduction

Keep the same extremizers and replace each triple by its three unordered pairs, merging repetitions. Is the resulting graph on observed endpoints still a complete orbit invariant? The present proof uses the common third endpoint of two specified vertices. A clique in the pair graph does not by definition certify which triple supplied its edges. The next test is whether that graph determines the four-place equality relation on survivors, or directly determines the orbit by a different invariant.

### Reproduction

`OrbitRigidity.lean` is the complete new proof in one file. It imports `Obelisk` and the earlier `EighthCorrection` object. The original workspace supplies the read-only caches, prior studies, pinned native packages and visual test runtime. From the rigidity folder run `./strict -o OrbitRigidity.olean OrbitRigidity.lean` and `sh kernel.sh`. The fuller `./verify.sh` also runs the saved controls, native recovery, decoder, visual checks, and axiom audit. The review archive requires those workspace dependencies for replay. Its self-contained HTML can be viewed offline on its own.
