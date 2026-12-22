# The Last Triple Theorem

Obelisk · 13 December 2026 · [Interactive 3D experiment](index.html) · [Device model and lower bound](Contract.md) · [Replay](replay.log)

**One relationship can double the qubits needed per station, from n to 2n.** In each family below, any proper subset fits at the minimum. The full family forces all observables to commute on the zero-offset support. These are the largest possible inclusion-minimal failures of the minimum dimension at these cell counts.

| Cells | Compatible triples available | Essential triples | Any proper subset β | Full β | Qubits per station |
|---|---:|---:|---:|---:|---:|
| 3 | 315 | [57](sharp57.json) | 8 | 64 | 3 → 6 |
| 4 | 5,355 | [247](sharp247.json) | 16 | 256 | 4 → 8 |

A triple is a relationship between two binary questions and their product. The experiment keeps all single-question calibration conditions fixed while varying which triples must be answered jointly. β counts Hilbert dimension per station. Qubits count its base-two logarithm rounded up.

**Which boundary?** Put r=2n, q=2ⁿ, m=4ⁿ. For a set S with β(S)=q, find all unselected compatible triples t for which β(S ∪ {t}) exceeds q. This first boundary is exact at every n. The cost on the far side is at least 2q. Determining every intermediate cost in general remains open here. The table gives exact costs on both sides for the two displayed families.

[Three cells](plates/triples-3.svg) · [Four cells](plates/triples-4.svg) · [Before](plates/floor-4.png) · [After](plates/full-4.png) · [All four-cell probes](plates/outside-4.png)

## The One-Row Boundary Theorem

**Each new triple adds at most one independent binary equation.** Whether it tests commutation or a sign is determined by incidence alone.

Work over F₂. Use a consistent order of the m−1 nonzero labels of V=F₂ʳ. The incidence vector h(t) has ones at a,b,c for t={a,b,c=a+b}. Set d=binom(r,2). Write w(t)=a∧b, whose ij entry is aᵢbⱼ+aⱼbᵢ for i<j. A form K is identified with its d upper-triangular bits. The dot product w(t)·K is K(a,b).

For a dependency C of incidence rows, write its triples in sequence and sort the resulting word by label. Sum x∧y over inverted pairs to obtain p(C). Define E(S) by the equations w(t)·K=0 for t in S and p(C)·K=0 for a basis of dependencies. By the [Native Rank Theorem](Contract.md), β(S)=q exactly when E(S) contains a nonsingular K.

Define Q on unit incidence vectors by Q(eₓ)ᵢⱼ=xᵢxⱼ and extend linearly. Polarization gives

    Q(h(t)) = Q(eₐ + eᵦ + eₐ₊ᵦ) = a∧b.

Keep a basis of incidence rows, tracking their source triples. Reduce h(t) against that basis.

* **Independent.** No new dependency appears. Use the row H = w(t).
* **Dependent.** The commutation row is already implied by Q. The reduction expresses t through old basis triples. Together they form one new dependency C. Use H = p(C).

Old dependencies and this one generate the new dependency space. To see why a basis suffices even for singular K, realize its paired directions by Pauli pairs and its radical directions by separate commuting X factors on extra qubits. On commuting triples, p(C)·K equals the sum of triple sign bits on C, linear in C. Changing orders or the reduction basis thus makes no difference on the old admissible forms. This also proves that one can retain just one row per triple during a streaming construction.

Consequently a candidate **crosses the boundary if and only if H·K=1 for every surviving nonsingular K**. The row alone is local. Evaluating it uses information accumulated across S. An independent row can still be harmless, and a long loop can matter even if every small subcollection works.

## The Local Pfaffian Theorem

A single preprocessing step serves every possible next addition. Choose a basis K₁,…,Kₖ of E(S) and write K(z)=Σ zᵢKᵢ. Let P(z) be the Pfaffian of K(z), reduced by zᵢ²=zᵢ. In characteristic two the determinant expansion cancels permutations containing longer cycles by reversing the first such cycle. Only perfect matchings remain, giving the square of the Pfaffian. As a Boolean function P is the indicator of nonsingularity and has degree at most n.

Assuming P is nonzero, H crosses precisely when the following Boolean polynomial reduces to zero.

    P(z) (1 + H·K(z))

A short list suffices for all such tests. Take the nonsingular K(z) of weight **in z** at most n+1, then keep an affine basis of that list. It spans all the nonsingular solutions affinely. Otherwise some affine functional vanishes on the list but takes value one on another nonsingular solution. Its product with P would be nonzero of degree at most n+1 but vanish on all inputs of weight at most n+1. This is impossible by evaluating at the support of a smallest surviving monomial. The same argument with P alone decides existence at weight at most n.

Thus at most Σᵢ₌₀^min(k,n+1) binom(k,i) rank tests suffice and at most k+1 forms need be kept for one-step queries. Stop early once the affine span fills the parameter space. The retained forms suffice for individual probes. After accepting an addition update the equations and recompute the span before another step. This avoids enumerating maximal affordable extensions. The preprocessing bound can still grow faster than any fixed polynomial in m.

## The Sharp Obstruction Theorem

**Every inclusion-minimal failure has at most 4ⁿ−1−2n triples.** Every failure contains such a minimal witness. The bound is attained at three and four cells. At two cells the maximum is 10, below the bound of 11. There is no compatible triple at one cell.

Let U be the span of the incidence rows of a minimal failure S, a=dim U and b=dim Q(U). Order the lines with an incidence basis first. Its equations have rank b. Each of the |S|−a remaining triples contributes a sign equation using only itself and the fixed basis. If any such equation were redundant modulo the others and the commutation equations, deleting that triple would still leave a failure. Hence

    |S| ≤ a + d − b.

Let L(eₓ)=x be the linear label sum map. Then U lies in ker L of dimension m−1−r. On ker L the map Q is onto the d-dimensional exterior space. Indeed the incidence vectors on the three labels eᵢ, eⱼ, eᵢ+eⱼ of V map to the standard wedge basis. These vectors are used for an ambient dimension count and need no compatibility assumption. Therefore

    a − b = dim(U ∩ ker Q) ≤ dim(ker L ∩ ker Q) = m−1−r−d.

Adding the inequalities gives the claim. At equality both inequalities saturate. In particular the full equation system has rank d, so it leaves only the zero form. This algebraic conclusion alone does not imply physical commutation at higher dimension. The next two arguments prove attainability and the stronger cost jump separately.

## The Three-Color Deletion Theorem

For each of the [57](sharp57.json) and [247](sharp247.json) triple lists there are exactly two independent incidence dependencies. Mark each triple by the two bits recording its membership. Every triple has a nonzero mark. Removing a triple permits a floor device determined by its mark together with a sign correction.

| n | Incidence rank | Commutation rank | Rank with signs | 01 | 10 | 11 |
|---|---:|---:|---:|---:|---:|---:|
| 3 | 55 | 13 | 15 | 23 | 15 | 19 |
| 4 | 245 | 26 | 28 | 131 | 115 | 1 |

Here is a finite proof using [certify.py](certify.py) and the [explicit devices](devices.json). Elimination leaves a two-dimensional space of forms after commutation. Each of its three nonzero members is nonsingular, and their two dependency signs give all three nonzero marks. For a deleted triple i use the form with its mark. Flipping the required product sign on just i cancels exactly those two dependency bits. The resulting system for individual signs is consistent. The checker constructs every assignment and multiplies every signed triple, requiring −I exactly on i and +I elsewhere. It also checks every label and offset character for each coordinate map. Thus every single deletion attains q and monotonicity covers every proper subset. Reinstating i closes a sign loop.

To read the devices, use one-based triple identifiers. Each group gives the images of labels under its linear coordinate map and the shifts for the coordinate offsets. Each deletion specifies which labels carry a minus sign. Pauli digits from least significant upward are I,X,Z,Y for 0,1,2,3. Form masks list entries by increasing upper index j, then increasing i<j. Choice of dependency basis can permute the colors.

### Why the full cost reaches m

On the zero support write xy for AₓAᵧ. Start with xx=00, x0=0x and xy=0z for each ordered pair on a selected triple with third letter z. Two more deductions are valid for involutions.

    ab = cd   implies   ba = dc      by inversion
    ab = cd   implies   ca = db      by multiplying on the left by c and on the right by b

[comm.py](comm.py) joins equal word pairs, then replays the deductions against independent equivalence classes, checking each premise before the conclusion. In the three-cell case 3,546 deductions give xy=yx for all 4,096 ordered pairs. In the four-cell case 63,264 deductions give all 65,536. The [Lean proof](Full.lean) separately checks the three-cell implication using only the stated word laws. The four-cell calculation uses exact Python checks. The quantum transfer and dimension arguments are mathematical proofs in this document and [Contract.md](Contract.md).

Simultaneous diagonalization on the zero support puts m orthogonal, hence independent, labels into its diagonal matrix space. That space has dimension equal to the support dimension. Thus β≥m. The classical character construction gives equality. Together with the deletion proof and size bound this proves the headline theorem.

[discover.py](discover.py) reconstructs both examples. The three-cell search exchanges basis rows of incidence augmented by two sign columns. The four-cell search starts with two intersecting grids and replaces triples by three compatible ones, keeping the two new incidence directions independent. Search choices are irrelevant to verification, which reads the literal lists.

## The Unbounded Witness Theorem

**No fixed number of triples suffices to witness every failure.** This holds even when each used label occurs exactly twice. For every n≥4 the largest minimal obstruction has size at least (4ⁿ−8)/12. Together with the upper bound its growth is Θ(4ⁿ). This rules out detection by testing all subsets of bounded size. It leaves room for efficient algorithms that use global information.

### One dependency

Maintain a compatible family with each used label occurring twice, the entire family its only nonempty dependency, odd total Pauli sign for the native form B, and commutation rank d−1. Only 0 and B pass commutation and B fails the sign test. Deleting any triple destroys all dependencies, so B can be sign-corrected.

A seed at n=4 starts with the six rows and columns of the array

    1   4   5
    2   8  10
    6   9  15

Take rows first, then columns. The following operation replaces (a,b,c) using a vector t orthogonal under B to both a and b, with t,t+a,t+b nonzero and unused. Remove the triple and append

    (a,t,a+t),    (b,t,b+t),    (c,a+t,b+t).

For the seed the zero-based pairs (current index,t) are

    (2,41) (2,144) (0,197) (4,143) (9,209) (5,128) (6,113)
    (4,131) (16,103) (15,66) (22,64) (16,204) (3,29).

[The exact check](growth.py) gives 32 triples, rank 27, a single dependency and odd parity. In any such replacement the three new labels each occur twice and force simultaneous selection of all three new triples in a dependency. The original labels keep their counts. All the factors in the replacement commute for B since a,b,t are mutually orthogonal. Multiplying the three products cancels the new letters in pairs and recovers the old product. The sum of the three wedge rows is the original row by Q, and the new span also contains a∧t and b∧t.

### Adding a cell

Write W for the old r-dimensional label space, r≥8. Add an orthogonal symplectic plane with basis u,v and B(u,v)=1. We need two disjoint lists of old triples, each spanning W by its labels.

First select three triples contributing two new dimensions each. After zero, one or two choices, project the wedge space to the exterior square of the quotient by the chosen labels. The map is onto on the ambient wedge space. The old wedge span has codimension one and the quotient has dimension at least four, so some projected wedge is nonzero. Complete this first list greedily to a spanning list of at most r−3 triples. The labels of all triples span W since restricting to a hyperplane would give wedge rank at most binom(r−1,2). Even after removing the first list, the remaining wedge rank is at least d−1−(r−3), strictly greater than binom(r−1,2). Choose a second spanning list of at most r triples there.

Replace each first-list triple with t=u+p and each second-list triple with t=v+p, where p in W is orthogonal to its a,b. There are 2^(r−2) choices per step. Each preceding replacement in the same coset excludes at most nine via freshness. Since 2^(r−2)>9(r−1) for r≥8 a choice always exists. On the very first u step choose p outside the span of a,b.

Any surviving form restricts to λB on W because the old wedge rows remain in the span. For each replacement K(a,u+p)=K(b,u+p)=0 or the corresponding v equations. The spanning lists force K(W,u)=K(W,v)=0. Return to the first new line (a,u+p,a+u+p) and split it once more with t=v+s, where B(a,s)=0 and B(p,s)=1 in W. These independent conditions allow 2^(r−2) choices. At most 6r are excluded by the two new letters in v+W and the third is in the unused u+v+W. Now K(u+p,v+s)=0 forces K(u,v)=λ. Only multiples of the enlarged native B remain. Thus the construction iterates.

### Growing within a fixed space

Take any selected triple spanning a plane H. Its orthogonal space has m/16 cosets of H, each of size four. If any coset contains three unused nonzero points, those three can be written t,t+a,t+b and the triple can be split again. Otherwise each coset has at least two occupied points counting zero as occupied. Since every used label occurs twice we have

    1 + 3|S|/2 ≥ m/8,     hence     |S| ≥ (m−8)/12.

Stop when this target is reached. The proof works for all n≥4. [growth.py](growth.py) checks 32, 86, 342 and 1,366 triples for n=4 through 7.

## The 26-Triple Boundary Theorem

In [the original 26](lines.json) there is a single dependency on lines 10, 11, 13, 15, 16, 17, 19 and 25. Missing any of those leaves the native B feasible. With them all present the free form space has dimension seven and the Boolean Pfaffian P has 12 terms. Every additional line contributes an independent incidence direction, so use its commutation factor gᵢ=1+Hᵢ·K(z). Grouping by equality of P gᵢ remains valid under arbitrary further multiplication. A factor with P gᵢ=P is inert. Duplicate factors are idempotent.

[derive.py](derive.py) finds two inert lines, 12 and 14, and ten groups. Among the 1,024 products there are 17 inclusion-minimal vanishing patterns. Choosing a representative per active group gives [85 minimal failures](local.json) of sizes 10, 11, 12 and 13 with counts 7, 3, 42 and 33. Each failing pattern contributes four choices for the inert lines times the product of (2^group_size−1) over its active groups. Summing over all failing patterns gives **219,012 of 67,108,864** selections.

The [post-calculation check](compare.py) compares all 85 masks against [prior data](prior.json) and checks the earlier signed Pauli permutation at zero offset. Use that 8-dimensional block at zero and an ordinary shifted 8-dimensional block elsewhere with fixed direct-sum detectors. This supplies the upper bound 16 throughout this family. The gap proves β=16 on all failures and β=8 elsewhere. Neither prior masks nor the permutation enter the boundary derivation.

## Reproduction

Run from this directory with Python 3.9 or later and assertions enabled.

    ./check.sh
    ./check.sh --full
    python3 frontier.py 3 sharp57.json --omit 1 --within sharp57.json
    python3 frontier.py 4 sharp247.json --omit 1

The first command runs the mathematical checks and builds the self-contained [viewer](index.html). The second also replays discovery, regenerates and compares the Lean file and runs Lean 4.36.0. Discovery uses Python's seeded random search, recorded with Python 3.9.6. Verification does not depend on the search path. [Run log](replay.log) · [Browser log](browser.log) · [Checksums](SHA256SUMS)

The calculator accepts a JSON array of triples, optionally omitting one-based indices. It reports whether the input fits the floor. When it does, the two lists give all fatal additions in the indicated pool or the entire compatible universe by default. When it does not, the lists are empty because there is no first crossing left. [small.py](small.py) compares all 32,768 two-cell menus and all 245,760 one-step transitions against direct Pauli sign elimination. There are ten minimal failures of size six and six of size ten.

For each sharp family remove triple 1. [compare.py](compare.py) independently checks every available addition using the unique surviving form and all allowed sign changes. Counts include putting triple 1 back.

| n | Available | Preserves floor | Fails commutation | Fails sign |
|---|---:|---:|---:|---:|
| 3 | 259 | 45 | 168 | 46 |
| 4 | 5,109 | 1,342 | 2,720 | 1,047 |

[Exact lists](outside.json) · [Three-cell probes](plates/outside-3.svg) · [Four-cell probes](plates/outside-4.svg)

Open index.html offline. Drag to rotate, scroll to zoom and use the selector for overlapping points. The triple coordinates are sorted binary label addresses displayed as integers. Distances change under relabeling. The dimension view counts basis states, with no physical metric assumed. The additions panel shows β before applying the probe. The [plates](plates/) include SVG and 8,200 × 5,860 PNG versions. Optional browser replay uses Node with Playwright and Chromium via `node test.cjs`. Set EXPORT=1 to regenerate plates, PW_PATH for a custom Playwright installation and CHROMIUM for a custom executable.
