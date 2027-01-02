# Report 32 · Unrestricted sharing beats the diagonal construction

[Report 31 base](https://github.com/WILLxORxBILLY/obelisk-everything/tree/1ae84df786c896e74f540487470cc37c9890f6b3/new/fork-beal/after/close31) · [Replay and scope](README.md) · [Interactive atlas](atlas/index.html) · [Handoff](HANDOFF.md)

**Yes.** One extra product can be avoided without even feeding a new sign-stage product into another one. There is a literal 48-site two-call route where the optimum diagonal construction costs **14,091,484,089,104** shared products. The construction here costs **14,091,484,089,103**. At the critical step it takes ten products instead of eleven. The same strict inequality holds for [unbounded ranks](layers/README.md). The distinction is between being able to assign a separate position to each site of a type and being able to cancel *unwanted within-type terms in the final answer*.

The underlying question was universal. A single strict route answers it. This does not settle the separate issue of the best possible unrestricted saving. For the 48-site route the optimum is either 14,091,484,089,102 or 14,091,484,089,103. Report 31's exact 4,454 for two independent fives stands.

## 1. Acquire and close the questions

Use the [December 21 governing procedure, §§2.1–2.4 and 4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e5cac119df8b72cd8a64168e90d304a7f189ae82/algorithm-20261223/ALGORITHM.md), the [historical ledger](../../PROVENANCE.md), [Report 24 acquisition](../bank24/core/README.md) and [Report 25 §1](../price25/EXACT.md). As in [Report 31](../close31/REPORT.md), begin with 44 admitted histories. Determine the sign, first from a constant record and then using seven installed comparisons. [Swift Core replay](core.log) returns the collision at 0 and 3 and unique four-tap minimum 1,3,5,6. With those values a,b,c,d in low-bit order the captured cell is $z=a+2b+4c+8d$. All sixteen occur.

The current sign is $q=a+b+c+d+bc(a+d)$ in binary arithmetic. Equal signs at 0 and 3 split after the first turn. The [original expressions](../bank24/core/Cell.obl) exercise `force`, `derive`, `reuse` and `compile`. The four turns on the captured register give sixteen continuing classes. The orbit has sixty questions. Their contrasts with q span a thirteen-dimensional V containing a,b,c,d, with $1,q$ independent modulo V. [Discovery](../bank24/four.py) grows the taps by nine `change` products to form a basis of V. The sign is $ad$ plus contrast mask 4975 in that basis. [mixing.py](mixing.py) recomputes this and checks every cell. No fifth actor is installed.

Replicate the admitted sites independently. The [Blueprint 28 switch syntax](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3715d7ccca74d20d581dd4c8623802b26e3f0c5d/new/blueprint-incidence/REPORT-28.md) takes two references per sign, folds by `other` at the specified cuts and always includes the terminal XOR of all signs. For each independently specified vector of legal local futures require all squarefree products of the resulting rows, using **one common future in each joint question**. Retain the unit. On bits `other` is XOR, `change` is the binary product, and each new product costs one. Affine operations and fan-out are free. Unrestricted sharing permits every earlier wire in later operands. The tariff starts from the taps. No historical event, physical acquisition, issuer or hidden decoder is supplied by the argument.

## 2. Generate the route and its price floor

Take the fifteen ordinary edges of the complete graph on vertices 0 through 5, in lexicographic order. Give each edge three independent sites. Add three padding sites that cancel within one fold. [The actual compiler](../bank24/obtain.py) gives 48 sites, 810 adjacent swaps, seven folds and a 6,625-bit program. [Switches.obl](Switches.obl) executes the literal swap and fold sequence on the blank and all 48 one-site sign changes. This calibrates H on attained signs. The padding fold cancels to zero. The incidence rows sum to zero. Keep vertex rows 1 through 5 and terminal, the latter in bit 5. The sixteen distinct columns in these six coordinates are exactly
$$
h=32+y,\qquad 0\le y<32,\quad \operatorname{wt}(y)\le2.
$$
Each occurs three times. The loop denotes the three terminal-only sites. Distinct sites of one type remain independent. The [path, all slot masks, labels and corrections](witness.json) are public.

For a route with m sites and rank r, let $a_j$ count independent j-site subsets, including the empty set. [The four-turn direct sum](../bank24/FOUR.md) gives
$$
B=\sum_j a_j13^j2^{r-j},\quad L=B-1-4m.
$$
Each independent support carries a pure tensor of local contrasts times an arbitrary function of baseline coordinates vanishing in coefficient on that support. The pure part P, including the unit, costs exactly $\dim P-1-4m$ to form by local completion and prefix multiplication. Distinct nonparallel sites form an independent pair, so **their cross terms are already paid**. The direct sum supplies no such terms for two sites of one type. The six baseline sign directions are $H(q_i)_i$. After obtaining these, multiply each tensor by its admissible quotient coordinates in subset order, one product per remaining basis direction. [Readout](../price25/READOUT.md) expands actual row requests by the corresponding differences. It works in the ordered V basis used here by solving the local coefficients in that basis.

| Seed bill | Products or dimensions |
|---|---:|
| Continuing record in bits | 192 |
| Independent support counts by size 0 through 6 | 1, 48, 1,080, 15,120, 142,155, 871,884, 2,781,864 |
| Full span B including the unit | 14,091,484,089,292 |
| Paid rank floor L | 14,091,484,089,099 |
| Pure prefix beyond taps and unit | 13,755,344,108,535 |
| Mixed sign stage | 10 |
| Quotient completion beyond the six signs | 336,139,980,558 |
| **Constructive total** | **14,091,484,089,103** |

The [streaming emitter](emit.py) produces this basis using names for previously issued products. [Independent recount](emit.log) checks all 9,856 quotient bases on distinct types. The rank floor comes from a required output space. It says nothing by itself about discovery time or a single question's price.

## 3. The ten products

For each of the ten slots take the sum over types of their selected a taps on the left and the sum of their selected d taps on the right. Multiply once. Each slot carries a six-bit label. XOR its output into the selected rows. Remove the cross-type contributions using P and add the sign corrections. This leaves, type by type, the following exact test on the left and right site masks $l_j,r_j$ and labels $u_j$ in any common output coordinates.
$$
\sum_j u_j\otimes l_jr_j^T=h\otimes I_3.
$$
Only terms with the same site on both sides should survive. [Derivation and discovery](fraction/README.md) give the full basis change and table. The decisive part fits in ten columns.

| Slot | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Point x | 1 | 2 | 3 | 4 | 5 | 8 | 9 | 10 | 12 | 15 |
| Label u in grid coordinates | 39 | 41 | 1 | 50 | 2 | 60 | 4 | 8 | 16 | 32 |
| Label in retained route coordinates | 10 | 44 | 33 | 20 | 3 | 50 | 32 | 5 | 31 | 8 |
| Loop left mask | 1 | 1 | 1 | 2 | 3 | 2 | 4 | 3 | 2 | 3 |
| Loop right mask | 1 | 2 | 3 | 1 | 1 | 2 | 4 | 2 | 3 | 3 |

Regard x as a row-major two-by-two matrix packed from the low bit. There are all nine nonzero rank-one matrices and the identity 9. Each of the four coordinate evaluation words is killed by the labels. Put x in the upper left corner of a three-by-three matrix, zero elsewhere. Its labeled sum vanishes entrywise. At 9 add $I_3$ to this matrix. The new matrix there is just the third diagonal unit. **Every slot now has rank one**, and the labeled sum is $4\otimes I_3$, precisely the transformed loop demand. For example $a_0 d_1$ has coefficient $41+1+8+32=0$ under XOR. No same-type cross term was supplied for free.

For each ordinary type the same ten labels allow three pairwise disjoint masks. The transformed loop and five spokes are $4,1,3,9,36,59$. Each remaining edge ij transforms to the XOR of 4 with both spoke labels. The [exact witness](fraction/witness.json) records all fifteen mask pairs inducing the recoveries. [All 2,304 ordered coefficients](mixing.log) check in retained coordinates after 1,261 nonzero cross corrections. The ten products are independent modulo P.

![Inspect the loop product and all 64 tap patterns](atlas/products.png)

## 4. Why no diagonal re-encoding can tie

Use precisely [Report 25's diagonal construction](../price25/CODES.md). A slot may take at most one site per type, using that same site on both sides. Collect output coefficients as labels U of rank six. Comparing site signs modulo P forces each type to have three disjoint sets of positions with its label sum. This is a binary disjoint recovery problem, related to linear private information retrieval codes. The question imposes no privacy requirement. Dependent diagonals modulo P can be removed. Even counting their joint contribution inside the final bank, a linear combination of site signs lies in the demand modulo P exactly when its coefficient vector is in the row space of H. Indeed the summand with no contrasts consists of functions of Hq, and independent q bits attain the whole site cube. A linear function factors through H exactly when it annihilates its kernel.

Let $C=\ker U$. If a,b,c are disjoint recovery words, $p=a+b$ and $s=a+c$ belong to C, and $p\odot s=a$. Conversely a pair p,s in C gives the three masks $ps,p(1+s),(1+p)s$. The map $\Phi(p\wedge s)=U(p\odot s)$ is alternating by idempotence. At ten or fewer slots its domain has dimension at most six. All targets span six, forcing ten slots and an isomorphism. Every target pulled back by this isomorphism must be a decomposable two-vector, hence a zero of the Pfaffian $w_0w_5+w_1w_4+w_2w_3$.

In the source coordinates its restriction to the terminal-one slice is quadratic in five variables. Vanishing on weights zero, one and two determines all sixteen coefficients as zero. Yet its polar is nonsingular on six dimensions, so a five-dimensional subspace cannot be isotropic. [Lean](Cone.lean) verifies this obstruction for **every** surjective additive coordinate map, using a finite difference proof and an explicit alternative to the dimension contradiction. Append one slot labeled 4. The loop now uses disjoint position masks 64,147,1024, and every ordinary type keeps its masks. Thus eleven is exact. This conclusion compares against all diagonal label choices.

## 5. What generalizes

* [Unbounded ranks](layers/README.md). For every $t\ge4$ build a route of rank $r=\binom t2$ with $r+10+4(t-4)$ types, each tripled. Any diagonal construction needs exactly $r+t+1$ slots. Mixed products use $r+t$. At equality a hypothetical diagonal representation would put six independent bivectors through one common factor. The added two-edge vertices then force $4t-10$ directions into dimension $3t-6$, with the common factor already impossible at four. [Nine literal lifts](layers/grow.log) reach rank 66.
* [Sharp stage threshold](Match.md). Every two-call route with multiplicities at most three and triple rank four through six has minimum excess four in the stage allowing all P operands. The exceptions to diagonal attainment at rank six are characterized by the loop and a missing matching. The first strict fixture has **36 sites**. The pair lift allows arbitrary additional singletons and pairs, including dependencies.
* [Arbitrary multiplicity](Minors.md). In the bilinear stage let g be triple-or-higher rank, k any multiplicity at least three, q the dimension of the associated matrix span, t the excess. Then $g\le\binom t2-\binom{k-1}2+1-(k-3)(q-k)$. This gives the exact stage price for one large independent class and arbitrarily many independent triples. At saturation, k above three forces disjoint recoveries on that class. For triples the coefficient of the mixing penalty vanishes.
* [Depth and its limit](polar/POLAR.md). The minimum stage excess using any pure operands is at least the first t with $\binom t2\ge g$, so the growing construction is stage-optimal. In the full bank on the seed even arbitrary paid reuse costs at least four excess if every wire has tensor degree at most two on the triple axes. The proof encodes the axes by their alternating forms and the first independent product relations. At three excess it can distinguish at most fourteen such axes. A three-product native equality test shows why assuming every later product has zero quadratic defect would fail. For unrestricted circuits [the slice bound](../price25/SLICE.md) gives at least three excess. Any improvement on four would require higher degree on at least two of the sixteen axes through every common six-cell anchor. We have no proof excluding that case.

## 6. Recompose and try to break it

The loop sign equals the XOR of its three matched products plus the known contrast offset. From this offset alone, [Core](core.json) finds a collision at rows 1 and 2 of the deduplicated table. All 4,096 actual cell triples are included with their counts and representatives across forty rows. Offer the ten slot readings. The minimum is three. Its only solutions are slots (0,5,6), (2,6,7) and (4,6,8). [Loop.obl](Loop.obl) derives and explicitly recomposes all three, tests the free and infeasible fibres and rejects all other readings together if slot 6 is deleted. This scalar repair is a different question from simultaneous implementation across types.

[Joint.obl](Joint.obl) computes all six sign rows and their 57 remaining nonempty products on 2,881 inputs reaching all 64 answer vectors. It tests deleting every slot. Turn site 0 by actor 0 and site 3 by actor 3. The first three retained answers now have product
$$
(Y_1+d_0)(Y_2+d_3)Y_4,
$$
where subscripts on Y are row masks, and d here denotes the respective **future contrast**. Their V masks have supports (1,3,12) and (0,8). Expanding gives $1+3+2+6=12$ existing basis outputs. Five additional pure pairs must be emitted in this partial run since one was already used. The native interpreter rejects derivation from the six baseline answers alone and verifies the expanded readout. [Native receipt](native.log) charges 1,781 products for this subprogram. It uses no target columns as operands. Testing individual deletions refutes those altered constructions only. Universal bounds use the proofs.

The full count is a symbolic construction with a streaming output algorithm. Acquisition, calibration, explicit emission and straight-line product count are separate costs. In particular the bank can have exponentially many outputs as rank grows. Neither the separation of these two constructions nor a large state count gives a complexity-class separation, a general unrestricted optimum, or a method to retrieve a missing physical history.
