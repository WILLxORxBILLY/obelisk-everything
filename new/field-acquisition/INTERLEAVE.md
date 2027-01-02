# The full odd-rank penalty in linear observation time

[Interactive experiment](interleave.html) · [Plate](interleave.svg) · [Small controller](interleave.py) · [Adversary](interleave_game.py) · [Claim ledger](INTERLEAVE-SOURCES.md)

**Yes.** For every odd rank r=2k+1≥3 there is a uniform finite public menu with M=60k+O(log(k+1)) observations and

    T(r) = 2(M+1),       T(n) = 2(M+1+k) for n ≥ 2r−1.

Thus the accumulated increase is exactly **r−1 turns**, the universal maximum at odd rank. Observation count has sharp order Θ(r), since M observations plus b have rank at most M+1. The coefficient 60 per k is an upper construction. Its optimality is open.

![Full odd-rank penalty by delayed selection and preservation of independent errors](interleave.svg)

The mechanism has two parts. A common pair of moves commits the controller before it sees which two input columns must be restored. After the test, the menu selects **one** of the columns to protect from all later changes. A small carrier can restore both, then replace the storage it used. On a large carrier some test fails even modulo the span of earlier errors. This adds a new independent error, which later choices protect. [The earlier peak theorem](FLAGS.md) prices a whole independent return announced at once. These tests interleave disclosure, repeated edges and commitments.

## 1. Game and reduction to frames

Use exactly the [public game](DIMENSION.md). All linear algebra is binary. Column s is unknown and all inputs are admitted. A fixed nonzero sensor b and the actual announced masks are rows. Each template records linear relations. All injective placements preserving b are possible. The menu and release calendar are public. A deterministic controller depends only on announcements, never on s. Clean presentation of every ordered question and pointwise return are required. T is least worst-case F18 turns. Initial and final b are implicit. At intermediate b visits the read is required.

F18 adds the actor (u,v) on comparison uᵀy+vᵀx=1. At a clean boundary (0,Fs), a demanded row must equal bF or an input separates the two. [ORDER §1](ORDER.md) gives the clean distance 2 rank(F−G), including dirty intermediate work. For a nonzero edge d, meaning the XOR of consecutive labels, the compulsory unit is a change F→F+v d with bv=1 and dF⁻¹v=0. The two actors are (u,0),(u,v) with uᵀ=dF⁻¹. Equivalently right multiply by I+w d with w hit by both labels. This uses v=Fw.

By [DIMENSION §1](DIMENSION.md) we may assume one such rank unit per observation and charge rank(F−I) at restoration. Indeed from a proposed change to G, choose v in the image of G−F hit by b and killed by dF⁻¹. Otherwise those functionals agree there, implying bGF⁻¹(G−F)=0 and bG=bF. Peeling v d drops the remaining rank by one. Transport each simulated change E→J through F by targeting FE⁻¹J. This preserves its rank and the old discrepancy rank. Triangle inequalities telescope. This normalization is causal and never increases a path's cost. Thus surplus work before a challenge is covered.

For the matching upper bound at large width use [PENALTY §2](PENALTY.md). In brief, after p independent rows X a normalized frame is I+CX. A larger controller can keep the same projected table XC as a simulated smaller one using a section of X. A new independent row's proposed evaluations lift if the fibre dimension exceeds its intersection with the old span. At starting width r this is automatic for 2p<r. Otherwise one extra unsensed rank-one correction realizes the simulated evaluations. Only p=k+1,…,2k can charge. This gives at most k additional rank units on any menu. The lower bound below attains all k.

## 2. Organisation and prices

Say i successes have been retained. The disclosed rank is k+1+i after initialization. Let m=k−i be the number still needed. Start at m=k. A block with m≥13 takes

    l = floor((m−9)/4) = ceil((m−12)/4)

rounds. Load m rows with m+1 edges, run l rounds of 40 edges each, then clear in 4m edges. Replace m by m−l. For the remaining m≤12 use one [PENALTY §§3–5](PENALTY.md) round at each remaining size j=m,…,1, using 3j+4 edges per round. All these edges end at observed labels. One further observed label and an unobserved return finish the word. Exactly

    M = 1 + Σblocks (5m+1+40l) + Σtail (3j+4).

For k≥13 the tail starts at 12. Since m=4l+9+δ with 0≤δ≤3, each block costs 60l+46+5δ observations. The excess m−12 shrinks by a factor at most 3/4. This proves the count including padding, signals, loading and erasure.

|r|M|Small turns|Large turns|Increase|
|---:|---:|---:|---:|---:|
|27|389|780|806|26|
|49|1,375|2,752|2,800|48|
|65|1,982|3,966|4,030|64|
|201|6,337|12,676|12,876|200|
|1,001|30,547|61,096|62,096|1,000|

At each block start choose ordered U of m rows independent with b, inside the old public span. On the very first load these are the first k rows independent with b. The entire load is disclosed at its start. Its edges are U in order followed by their sum. Start and end at b. Set A=W=U. Throughout the block A is an ordered active basis of m rows independent with b, beginning with the working list W. After j rounds W has m−2j rows. For j<l this is at least L+7 where L=⌊m/2⌋.

Every list announced below is a list of actual labels, obtained by taking successive XORs of its edges. A batch is released at its first slot. There are **no private instructions** to a controller. Choices of templates, including signs encoded by excursions, are part of the finite menu. Their decoding is specified below. Dependences, extensions and ordered kernel bases are computed in public row coordinates with fixed index tie breaks as in [interleave.py](interleave.py). In particular the menu does not inspect the small carrier's hidden evaluations.

## 3. One round, four batches

Use the first L+7 working rows as

    a, r₁,…,r_L, g₁,g₂,g₃, g*, h₁,h₂.

Write dⱼ=rⱼ for 1≤j≤L and d₀=b+a+Σrⱼ. Thus Σdⱼ=b+a including index zero. Indices in the code are shifted, with d₀ stored last. A fresh y is any row independent of the full public history.

**Batch 1, two reads.** Announce y and either y+a (pair route) or b (old-row route). On the pair route the controller must make both moves before learning the test.

For x an m-bit column and p a bit write [x,p] for an input f satisfying bf=0, Af=x, yf=p and zero on an ordered complement of (b,A) in the old public basis. Use a linear lifting of these coordinates. Only public evaluations matter. Later independent rows permit relifting. Write e_a,e_g,… for unit columns at those positions in A.

**Test table for the pair route.** For each 1≤j≤L choose two unit differences Rⱼ,Sⱼ other than e_a, avoiding e_{rⱼ}, whose union covers every coordinate other than a. Explicitly, number the m−1 non-a positions from 0 and take positions 2(j−1)+1 and 2(j−1)+2 modulo m−1. Neither equals j−1. For j=0 set both differences to zero. Choose g from g₁,g₂,g₃ avoiding the two positions. Put xⱼ=e_a+e_{rⱼ} for j>0 and x₀=e_a.

Each ordinary index j offers both p=0 and p=1. The two rows D and two columns X are

    D = (dⱼ,g),      X = ([xⱼ+pRⱼ,p], [e_g+pSⱼ,0]).

There is also one special test with d=a, g=g*, p=1, X=([e_a,1],[e_{g*},0]). In all tests DX=I₂, aX=(1,0), yX=(p,0), bX=0. Here X denotes the matrix with those two columns. In particular c=y+a has cX=(1+p,0).

**Batch 2, sixteen reads.** For a pair test with first row d and second g, take the following edges from c.

1. Take d,d,g,g. Then take d,d,d for p=0 or d,g,d+g for p=1.
2. Take d,d,g,g,g,g,d,d. This completes 15 edges on D, with current label c′=c+(1+p)d.
3. Take c′+b to b. This edge kills both columns of X.

The first edges and the padding distinguish all tests. At the end of this batch the next choice is either column f of X.

On the old-row route pick d in W and choose x from the m vectors e_d and e_d+e_j for every other position j in A. They span the active input coordinates. Put f=[x,0]. Use fourteen copies of d then a two-edge marker excursion killing f. This discloses the selected x with d. The branch has the same length.

**Batch 3, twenty reads.** On the pair route the marker here discloses which f is retained. For a fixed list of alternatives assign distinct nonzero marker rows in span W, each killing its own f. Greedily choose the first available row in a kernel basis enumeration. Each candidate set has at least 2^(dim W−1)−1≥m members. The old-row route reuses its already disclosed marker.

Let T₀ consist of independent rows spanning a,d stripped of its b coefficient, and g on the pair route, or just d on the old-row route. In particular the special test has only two such rows. Write T=span(T₀,y) and take the list D′ consisting of b followed by a basis of T∩ann(f). Some row of T₀ hits f. Thus |D′|=1+dim T₀≤4. Choose h a nonzero combination of h₁,h₂ killing f. On the old-row route use two working axes independent with d instead. Always h is independent of b and T. From b take

    marker twice, h, excursions on D′ then reversed D′, h,

where an excursion on a row means taking it twice. Pad to twenty edges with pairs h,h. All these edges kill f.

**Batch 4, two reads.** Put V=span W∩ann(f), of dimension dim W−1. Choose any hyperplane W′ in V. Encode it by an excursion e,e on a nonzero e∈W′. In an ordered basis of V let α be the nonzero normal mask of W′. Send the label with coordinate mask σ(α), where σ swaps adjacent bits on even-sized blocks. On an initial three-bit block when needed use the permutation (0,2,1,4,3,5,7,6) indexed from zero. Each block is bijective and α·σ(α)=0. This permits public decoding without a separate channel. Set W to an ordered basis of W′. Extend it to the new A spanning

    span(A,y) ∩ ann(f),

of dimension m. This finishes the round. Every later edge of the block kills the retained input, taking its evaluation on new independent rows to be zero. At the block end take excursions on A and reversed A at b, one announced list. The next load is free to choose a new U from the full public span.

Every edge above is nonzero. On the pair route the intermediate labels during the D edges retain a y component. The h excursions during restoration separate b+h from all rows of D′. The other excursions use rows distinct from the label they start at. This checks the nonzero and adjacent-distinct requirements. The menu includes every allowed alternative at each batch and has the same calendar for every path.

## 4. Why the smaller controller passes every test

At width 2k+1 let K₀ be the common kernel of all public rows at block start, including U. It has dimension m. Write K for the current public kernel before a fresh y. At the beginning of each round the frame F=I+Z satisfies

    rowspace Z ⊆ span A,      K ⊆ im Z ⊆ K₀,      F invertible.

To load, take a basis zⱼ of K₀ and a direction w hitting b and killed by U. On the m load edges use w+zⱼ and on the sum use w. All prefix displacements square to zero, the final one is Σzⱼuⱼ, and the invariant follows.

Upon disclosure define Q=y(F⁻¹−I). It factors through A. It is nonzero since y is independent of the old rows and im(F⁻¹−I)=im Z contains K. Write Q=qA.

### The commitment

On the pair route take right factors I+w(b+y) and I+v a. The legal conditions are bw=yw=yv=1, av=0. At the common frame G,

    G⁻¹ = (I+u(b+y)+v a) F⁻¹,       u=w+v(aw).                (1)

For a chosen test, the unique change supported on D that restores X is

    J = G + (I−G) X D.

It is invertible exactly when D G⁻¹ X is invertible. Indeed J agrees with G on ker D and sends X to X. The quotient test is whether the latter two columns are independent modulo G(ker D). This also identifies the precise obstruction used in the lower bound.

All working rows and b kill K₀. Write ξ=p+QX₁ and η=QX₂. Then

    D G⁻¹ X = I₂ + (Du)(ξ,η) + (Dv)(1,0).                   (2)

We choose w,v to make (2) invertible for **every** test at once. Always make both vanish on the two anchors. Prescriptions on b,a,rⱼ below are consistent because replacing a by d₀ alongside b and the rⱼ is a basis change.

* If q=e_aᵀ, set aw=1 and all ordinary dⱼw=0. Set bv=0 and all dⱼv=0. Make all g rows, including g*, kill both directions. Every ordinary test is identity. On the special one ξ=η=0 and Dv=0.
* Otherwise choose an ordinary index j and a bit s with q(Rⱼ+sSⱼ)=1. The assigned differences cover all non-a units, and either s=0 or s=1 works at a pair with a hit. Make dⱼw=1 and all other ordinary d rows kill w. Then aw=0 by summing. Give every g₁,g₂,g₃ value zero on w and s on v. Give g* zero on both. Make all ordinary d rows kill v except that dⱼv=q(xⱼ+s e_g). The resulting bv is free and determined by these assignments.

In the second case u=w. At an ordinary index let U=dw and V=dv. The determinant is

    1 + V + U(ξ+sη).

At inactive indices U=V=0. At the selected index the constant terms cancel and the p coefficient is 1+q(Rⱼ+sSⱼ)=0. The special test is identity. The independent y row allows both y hits in either case. No later index, bit or selected column was used.

### Reaching the target at compulsory cost

Run the marker pairs and triangle at c by telescoping, using a common direction hit by b and killed by the transformed edge span. Such a direction exists since c is independent of D. For p=0 take the first two of the three d edges as a loop and use the third to reach c′. The target J has this same label. The [two-pass lemma](TEMPORAL.md#4-small-width-achieves-the-compulsory-price) reaches J on the eight remaining edges on D. It applies since c′ is independent of D. In brief, from both ends replace each affected column by a common vector in ker b avoiding both forbidden hyperplanes. If neither original column works, their sum does. The passes then meet. Each replacement uses an excursion, including when the column was already correct.

Both anchors are fixed on the left by G and J. The return to b kills both test columns. Use a right factor with its direction killed by both anchors and hit by b and c′, possible by independence. At b both test columns have been restored and the anchors are still fixed on the left.

On the old-row route telescope the y excursion. Use the d excursions to add (Zf)d, for example with directions w,w+Zf on the last pair where bw=1 and dw=0. The old d kills K₀. This restores f, fixes the old-row anchors on the left and remains invertible. Markers telescope.

### Refresh without reloading

After f is specified, write F for the frame at the start of the round and P for the frame just reached at b. Then Pf=f, hP=h and P−F is supported on span(b,T). Here and below support means row space containment.

Complete T₀ inside A by complementary rows R **chosen to kill f**, by adding a member of T₀ hitting f when necessary. Expand Z in the basis (T₀,R) and keep only the R terms, say Z_R. For K′=K∩ker y, take columns in K′ supplementing im Z_R so that their joint span includes K′. At most dim T₀ columns are needed since K′⊆im Z and only dim T₀ terms were dropped. Pair them with distinct basis rows of T∩ann(f), padding by zeros, to give a change B. Set N=I+Z_R+B.

The R and newly used rows are independent, so the image of N−I contains K′ and lies in K₀. Its row space is in the new A. On K₀, dropping T₀ did nothing. F fixes K′ pointwise and B takes values in K′ and kills K′. Therefore N restricted to K₀ is invertible, inducing F on K₀/K′ and identity on K′. On the ambient quotient by K₀ it induces identity. This proves invertibility and the invariant for the next round.

Both P and N fix f and h on their respective sides, so N−P is supported on D′. After the marker take the h edge using a column w with bw=1 and hw=0. Connect P+w h to N+w h by the two-pass lemma on D′, then take the same h edge home. The label b+h is independent of D′. Telescope the padding and hyperplane signal. This proves the refresh with a constant number of reads. At block end F−I is supported on A, so the final two passes on A reach identity.

## 5. Why every larger controller pays

Work at n=4k+1 and normalize. Maintain retained inputs fᵢ in ker b, whose displacements (F−I)fᵢ are independent. Write E for their span. At b the displacements are in ker b. At the start of a block with i earlier successes the public dimension is k+1+i. The public rows annihilating both the fᵢ and F⁻¹E have dimension at least k+1−i=m+1 and include b. Choose U there, independent with b. On the first block use arbitrary independent U. Loading preserves both the displacements and their preimages. Indeed any row edge killing x preserves Fx, and an edge killing F⁻¹e preserves the preimage of e. These are also the two requirements on W at later round starts.

Before each fresh disclosure, Z=F−I factors through the old public basis by normalization. If its dimension is p≤2k, the left annihilator of Z has dimension at least n−p>p. Choose y there outside the public span. Then yF=y and y kills both E and F⁻¹E. Choose representatives of earlier inputs with yfᵢ=0 by adding vectors in the old public kernel. This changes no earlier evaluation or displacement. All first two batches use edges in span(b,W,y) and preserve the old inputs' displacements and their preimages.

### First remove the possibility of hiding a bad old row

If some working basis row d and some old-row test f have dF⁻¹f=0, choose that branch. The two b+y edges leave F⁻¹f unchanged since bf=yf=0. Call the resulting frame G. During the d edges only the d coefficient can change. If the new displacement on f were in E, the new image of f would lie in f+E, hence in G(ker d) since dG⁻¹ kills f and E. This is impossible for an invertible frame agreeing with G on ker d and df=1. The marker kills f. Thus this branch already gives one independent error.

Otherwise for every working row d the linear functional dF⁻¹ agrees with d on the lifted active input coordinates with y evaluation zero. Indeed the old-row tests at d span them. The lift of [0,1] lies in the old public kernel, hence is fixed by F. Equality therefore extends to every test column and every row in span(b,W), using bF=b. We can use the pair route.

### A collision across late alternatives

The controller has already made its two moves when the test is selected. Equation (1) holds for arbitrary legal w,v. Because yF=y, equation (2) now holds with ξ=p and η=0 on the tested inputs. The determinant is

    1 + dv + p du.

For every ordinary index, passing both alternatives requires dv=du=0. Summing over all ordinary d gives (b+a)u=0. But the special test forces au=0 since av=0. Then aw=0 and u=w, contradicting bw=1. Thus one allowed test is singular. It is essential to include the special test. With the ordinary tests alone the choice aw=1, dⱼw=dⱼv=0 for all ordinary j can evade the contradiction.

During the first 15 test edges the frame agrees with G on ker D. If both tested inputs had displacements in E at that cut, their images modulo G(ker D) would have the same singular two-column test, since DG⁻¹ kills E. This contradicts invertibility. The sixteenth edge kills both inputs. Select a column f whose displacement is independent of E. This is precisely when the next batch reveals which column will be retained.

### Preserve the charge

The twenty refresh edges kill f and still preserve the older displacements and their preimages, since they belong to span(b,W,y). The new displacement e survives. At that point choose W′ in V to kill the current preimage of e, taking any hyperplane if it is already killed. The signal itself lies in W′. This restores the invariant on W and increases the retained count by one, losing just two working rows. The block-ending clear edges need only preserve the inputs, since the next load chooses U afresh.

For the tail use [PENALTY §§3–5](PENALTY.md) with the current j rows chosen to kill retained inputs. Each round is separately closed by the smaller policy since its public kernel has dimension j. The larger adversary still chooses y(F−I)=0. The two continuations force a displacement on some input in ker b hit by y, whereas all previous ones are killed by y. This argument needs no exceptional fibre here. The tail releases its opening excursions, common two edges and late suffix as three separate batches.

After k successes let V be the final displacement row space at b. Its dimension is at least k. Give one final label b+e with e nonzero in the public span, independent of b and, if dim V=k, outside V. Every such label is permitted. The rank modulo span(e) after its compulsory move is still at least k. The final displacement also contains e in its row space by the sensor condition. Thus restoration costs at least k+1 rank units beyond M observations. The smaller controller takes a simple excursion. This proves the theorem.

All adversary choices may be fixed by simulating the deterministic controller before execution. The placement and word maximizing cost need not be the same for two policies. There is no access to s or its answers.

## 6. Uniformity and limits

The recipe is a finite template generator with a fixed batch calendar. Computing a path uses only binary systems, projections and indexed lists. The marker search tests at most m candidates per alternative. Conservative bounds for the small policy and the large adversary are O(r⁶) bit operations and O(r³) stored bits at the two stated widths, in addition to the cost of the policy being challenged. Listing all legal templates can be exponential. A scheduled word uses O(r²) mask bits. Every actor takes O(r) Boolean gates and O(log r) fan-in-two depth. An ordinary direct parity service can cache answers and omits the repeated clean presentations. No Turing or circuit separation follows.

The theorem concerns exact deterministic F18 service with all linear placements, repeated reads and pointwise closure. These are explicit implementation assumptions. Counting observations is distinct from synthesis time. The theorem supplies no new primality procedure, primitive geometry, probability distribution or physical device. The new native checks are binary implementations. Arithmetic calibration of the historical six axes remains as in [FLAGS-SOURCES](FLAGS-SOURCES.md).
