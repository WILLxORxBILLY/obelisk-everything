# The expensive overlap history is reachable

[Interactive experiment](overlap.html) · [Plate](overlap.svg) · [Audit](OVERLAP-SOURCES.md) · [Parent construction](LATE.md)

**Result.** The 8.5 coefficient survives replacing the numerical overlap adversary by actual legal F18 histories in the shared sweep construction. Even the public span of the possible narrow displacements, which can be much larger than the displacement on one run, forces this leading cost for the scheduled resets of [LATE](LATE.md). A separate sharp affine obstruction explains why simply choosing different cells cannot remove it.

For **unrestricted** public menus the proved bounds are still

    3k+1 ≤ N(k) ≤ (17/2)k + (13+5√2)√k + O(log²(k+1)).

The lower bound improves to 3k+2 at compulsory narrow price. The theorem below concerns a particular architecture. It gives no reason to impose that architecture on the unrestricted game.

![A path with six successive mixed collisions](overlap.svg)

## 1. What the converse covers

Use the definitions and algorithms in [LATE §§1–7](LATE.md), [SHARED §2](SHARED.md) and [REACH §§1,4–8](REACH.md). Write n=k for the pool size. Arithmetic is binary. A release template admits every injective placement fixing b. The boundary frame F presents bF on the whole input cube. A different row separates an input. The actor (u,v) adds itself exactly on comparison uᵀy+vᵀx=1. On an edge d between labels, the actors (u,0),(u,v) implement F→F+v d when uᵀ=dF⁻¹, bv=1 and dF⁻¹v=0. Their activations agree and the first half clears. Thus all the histories below are literal minimal repairs. No geometric or stochastic assumption enters.

* The first block loads n, takes the four-observation opener and then five-observation tests, with l≤n/2 successes. All sufficiently large first blocks in LATE use only these lengths. A shared sweep installs the next load on its first s=n−l rows. Subsequent stages have s remaining, spend j successes with 2j≤s−D+2, and use LATE's mode thresholds, working spaces, old pivots and ordered clearance. Resets may start a new chain. In a new chain use a pool of size equal to the remaining hidden dimension, inside the annihilator of earlier inputs and inverse errors.
* At wide width the working space is the full old part of the pool killing the protected inputs and inverse errors. At stage start it is recomputed after the sweep. Each round takes y killing F−I, relifts the protected inputs and checks the prior route. Ordinary tests use any admissible chart fixed before the two commitments. The controller sees just the labels as in LATE. The adversary can fix its chart choices deterministically. For a lower bound on the possible histories we exhibit actual moves inducing the required tests. It suffices to specify a policy on this public path and extend arbitrarily elsewhere. All moves before a fork respect the common history. In particular the wide path can force a **unique** successful test for the given chart.
* At narrow width keep the LATE endpoint and its selection rule. We distinguish the declared support S of dimension m from the span demanded by varying the narrow placement of a single public history. The latter lower bound assumes a fixed simultaneous sweep, with any new load supported on the swept rows. It does not require the controller to erase every row of S by definition.

**Theorem A.** For the first two bullets, if full declared supports are swept, even varying the stage sizes cannot beat 17/2 at leading order. Under all three bullets the same coefficient is necessary for variable progress even charging only for the public span of actual narrow displacements. The matching construction is LATE. Both statements include observation prices for loading, testing and closure. The new lower bounds do not count the exponential preprocessing in LATE as free computational time.

## 2. A rank-one wide adversary

At b let E be the span of retained displacements and maintain

    im(F−I) = E,      dim E = i,      F⁻¹E = E.

The last equality follows from invariance and invertibility. At each test b, W and y kill E. Consequently they act unchanged under both F and F⁻¹. Every prior check passes. The old constraints are maintained exactly. The new y can always be chosen as in LATE §4. A closed load or sweep can leave F unchanged by using the same additive direction Fw on the pool edges, with bw=1 and pool rows killing w. On the inserted b,b pair take the same legal direction twice, which is possible because the current label differs from b.

Use the notation of LATE §2, with H₀=b+y, C₀=H₀+a, and write the working lifts as rᵢ,gⱼ and, if present, the spares. Put P=Fw, T=Ft. The two first directions are P,P+T on H₀,a with

    bw=yw=yt=1,   bt=aw=at=0.

Both cuts are legal and the resulting frame is G=F(I+w C₀+t a). In right-factor notation the two directions are w,t. On a test input f with bf=0, af=1, yf=p, any row h in span(b,W) gives

    hG⁻¹f = hf + p hw + ht.

Here and below all indicated assignments are consistent by the chart projections. In particular the exterior lifts are independent modulo S,a and the inner lifts are independent together with a.

### Inner rounds and the first block

Make w zero on all working rows. Make t hit g₁ and kill all other chart axes including a. For checksum d₀=b+a+Σrᵢ one has d₀w=1 and d₀t=0. Only the zero alternate collides. All bases have inverse d evaluation one, as do the positive cells, sums and the inner anchor. Execute the suffix d₀,d₀,C₀ with the same legal direction on both d₀ edges, then P. Such a direction exists since the current label is distinct from d₀. The endpoint is

    N=F(I+t a).

Indeed G=N+P C₀ and N is invertible since at=0. The new input f has af=1, so modulo E its displacement is t. The restrictions of f,t to the working space are independent by a and g₁. In an inner round both are seen already on V=S∩W. We lose exactly two working dimensions and exactly two overlap dimensions.

For the very first four-read opener choose a positive d=U₁ and cyclic R=U₂. Take w hit by b,y,d only on this basis and t hit by y,U₃ only. After H₀ the direct test at d is uniquely successful (the checksum kills w). On edges H₀,d,R,H₀+d+R take directions w,w+t,w,w starting at identity. The first cut has H₀w=0. At the second d(I+wH₀)(w+t)=0. The endpoint I+t d is invertible and the last cut vanishes since (H₀+d+R)(w+t)=0. The intermediate R step connects invertible frames. Starting with previous errors, left multiply this word by F. This opener also loses exactly two dimensions.

### Exterior rounds

Pick **any** positive cell (i,j), put d=rᵢ, g=gⱼ and R′=d+g. Make w hit exactly rᵢ,gⱼ among the lifts. Make t kill every lift. If possible make t hit an extra row of V independent of a and the lifts. This is always possible in mixed mode since c≥H, and in outer mode when c>0 by projection independence. At zero overlap use an extra working row instead. The reserve D supplies it.

All bases escape, all anchors escape and the checksum kills w,t. Only row i can collide on a cell or sum. Exactly gⱼ has the required hit, and the sum test escapes since (Σg)w=1. On the three suffix edges d,g,C₀+R′ use P+T,P+T,P. This gives

    N=F(I+t(a+d+g)).

For the d step dG⁻¹(P+T)=1+1=0 by direct inversion. For the final cut (C₀+R′)N⁻¹P=0 since (a+d+g)w=0 and (C₀+R′)w=0. The middle step joins the two invertible intermediate frames. The endpoint is invertible since (a+d+g)t=0. The selected f has af=df=gf=1, so again it acquires displacement t modulo E.

For either endpoint t lies outside E since yt=1. Protected inputs are unchanged. The image gains exactly one dimension and is E+span(t). The updated old working space is exactly W∩ann(f)∩ann(t). No hypothetical extra constraint has been added.

## 3. Exact trajectory and price with declared supports

At stage start W has dimension s. To see this inductively, the pool has rank i on E before a new success. On adjoining y and restricting to f=0 it gains one rank on E+span(t). Indeed f and t restrict independently on the old working space, so a row killing f still sees t there, while adjusting by a working pivot retains every evaluation on E. Sweeps leave F unchanged. During a stage the current old part of the pool is exactly its initial space restricted by the new input conditions, by independence of the successive fresh y. Thus W drops by two on each step.

Write c=dim(S∩W). In the intersection with the enlarged support before pivoting, each added independent old row belongs to W. All subsequent restrictions are exactly the two displayed above. In inner mode the fresh slot has no old component by itself. This gives the following **attained** transitions.

|Mode|m′−m|c′−c|dim W′−dim W|
|---|---:|---:|---:|
|Inner|0|−2|−2|
|Mixed|1|0|−2|
|Outer, c>0|2|1|−2|
|Outer, c=0|2|2|−2|

In the last row the two constraints have rank one on span(a,d,g) since t kills it. Thus outer moves reach mixed mode, and mixed moves can persist until the reserve is exhausted. All these choices are legal even if the chart is chosen by the public table. The test inputs and placement-specific directions need not be shared between widths.

Here is a telescope for variable progress. Put δ₀=n−2l. For late stage u let sᵤ,jᵤ be its start and progress, δᵤ=sᵤ−2jᵤ and hᵤ its number of inner rounds. Initially the next overlap is at most δ₀ since the first n−l clearance rows are old. Thereafter it is at most δᵤ+hᵤ. Indeed the swept list lies in the stage-old space plus at most hᵤ chronological slots. Its old part killing E belongs to the remaining W, of dimension δᵤ. This argument allows any ordering of that list. Each stage takes its inner steps first and cannot return to inner, hence 2hᵤ≤c_start. Summing gives

    Σhᵤ ≤ δ₀ + Σδᵤ.

For L=l+Σjᵤ successes within the chain the later sweep sizes total at least

    Σ(sᵤ+jᵤ−hᵤ) ≥ 3(L−l)−δ₀.

The load and first sweep cost at least 2n+2, covering the opener discount. Including the tests costs at least 2n+5L+3(L−l)−δ₀ = n+8L−l ≥ (17/2)L. A reset can use a new pool of size k−i in the public span killing the protected inputs and E. In this case the relevant pool rank counts **only displacements added in that chain**, since the older ones stay invisible, and the same proof applies. Sum over chains. A bounded final tail changes the bound by O(1). The proof uses the actual five-read charts, with the first-block guarantees at sufficiently large sizes. It does not require six-read fallback branches to have these transitions.

## 4. Sharp obstruction to affine grid corrections

**Theorem B.** Let X(q) be an L by J binary array linear in a hidden d-bit vector q, and B(q) an array of affine bits. For every nonzero q require some row i and column j such that

    B(q)[i,:] = X(q)[i,:],       B(q)[:,j] = all ones.

The largest possible d, allowing the arrays to be designed, is **max(L,J)**.

If B(0) has a zero row, impose the J homogeneous equations keeping that row zero. For d>J some nonzero q survives, prohibiting every column. Otherwise pick a one in every row of B(0) and impose L homogeneous equations preserving the corresponding bits of B+X at one. For d>L some nonzero q survives, prohibiting every row. These cases exhaust the possibilities.

For d=J repeat q on every row of both arrays. For d=L put q down the first column of X, put all ones in the first column of B and zero elsewhere. Both use a hit of q. These are equality examples for the array rule alone. The proof makes no assumption on how a successful cell is chosen. The dichotomy and examples are formalized in [Overlap.lean](Overlap.lean), with the linear kernel step supplied as a hypothesis.

## 5. What a single public history must clear

In the released row coordinates define P to be the **span over narrow placements** of rowspace(F−I), modulo b, at a return. All these rows have unique abstract coordinates since every move uses released rows. Let p=dim P. A fixed sweep returning to identity or to a new load supported on its edges must span P modulo b. Subtract the final and initial frames for each placement to see this. No individual narrow frame needs rank p. The menu has the same abstract suffix after every placement of a fixed abstract prefix.

### First block

Along the opening and zero-alternate path of §2 one can maintain **actual** displacement rank n on ker b on a narrow placement. Write Z=F−I, K the current public kernel, and

    V₀ = {x : bx=0, Zx∈K}.

Maintain that the evaluations of W on V₀ are onto. This is initially true after the load. At the opener prescribe Q=y(F⁻¹−I) equal modulo b to U₃. On each zero alternate prescribe Q=a+g₁, using the actual first-block basis of REACH. These prescriptions are possible because rank on ker b is n, so the available row space modulo b is the whole active space. On V₀ one has Qx=yZx since F fixes K. Surjectivity and the nonzero prescription imply that y hits K and is therefore fresh.

Write d=U₁ at opening, d=d₀ for zero. The opener selects slot three, so the tested cyclic R does not hit the commitment. On zero, the first cell has t₁₁=e_(g₁), giving λ=1 and z=0. In either case the narrow endpoint before supplement is F+Zf d. On ker b its displacement has image Z(ker b∩ker d), of dimension n−1. Indeed df=1 and d lies in the row space modulo b. The lost direction is required. On W the columns f and the wide t have df=1, dt=0, Qt=1 (evaluations here use the abstract rows with b stripped). Therefore d,Q and a basis of W′=W∩ann(f)∩ann(t) are independent modulo b. Choose x∈V₀ with dx=1,Qx=0. Then Zx lies in K′=K∩ker y but is missing from that image. The supplement in LATE §5 restores rank n.

To retain surjectivity prescribe W′ arbitrarily on V₀ with d,Q zero. Adjust x by an element of K hit by y to kill the fresh supplement row. This changes neither old evaluations nor Zx. The resulting vector lies in the next V₀ and has the requested W′ values. This closes the induction. In particular even the first sweep needs n dimensions modulo b.

### A forced dimension in every exterior round

Fix a public history and an admissible mixed or outer chart before the two commitments. Among the cells there is a choice giving

    p′ ≥ p+1  in mixed mode,      p′ ≥ p+2  in outer mode.       (1)

It can be forced by §2. This statement uses LATE's narrow commitment and endpoint. It also works with arbitrary valid choices of a hit in its exterior selector and arbitrary values at unconstrained correction bits consistent with the same cut equations.

For a fixed prior narrow placement, varying the extension y makes Q=y(F⁻¹−I) range over the previous displacement row space modulo b, except for the subspace obtained by y annihilating K. The excluded subspace has codimension dim K. Indeed Q=0 modulo b implies y kills K by the coverage invariant, and evaluation on K is onto as y varies. Every independent y extends to every template under consideration. Consequently the allowed Q affinely span the whole space whenever dim K≥2. The same holds after deleting the one exceptional Q=a when dim K≥3, since the remainder has more than half the points.

Choose a linear section of the dim K independent evaluations on K. In mixed mode take its subspace Qe=0, where e is the pivot input from LATE. This avoids Q=a. In outer mode use the whole section. Every nonzero vector is a valid fresh extension. The resulting dimension is at least dim K−1>max(L,J) by the reserve D and m≤2s. Here L,J refer to the exterior grid. In particular we need no assumption that every m-bit Q is reachable.

Let Xᵢⱼ(q) be Q evaluated on the projected cell tᵢⱼ+(a·tᵢⱼ)e in mixed mode or tᵢⱼ in outer mode. This is linear on the section. For each possible cell branch define Bᵢⱼ to be its correction bit β. In the selected row U=1 and the first cut of LATE §5 forces β=Xᵢⱼ because the bit called X there equals 1+Xᵢⱼ. In the selected column all other rows have U=0, ρ=1 and the second cut forces β=1. At the selected cell Xᵢⱼ=1 as well. By Theorem B some cell has β with **no affine extension** from the nonzero section. Fix that cell. Its choice can be made from the abstract history by considering the set of possible placements before any actual narrow extension is seen.

For this cell the output row modulo b satisfies

    Y = y(N⁻¹−I) = Q + τa + (Qf+τ)d + β R′.                   (2)

Indeed the exterior endpoint has no supplement. All changed coefficients lie in the stage-start kernel, killed by the old rows a,d,R′. Inverting the old-row updates therefore adds exactly the indicated terms to Q, using yB⁻¹t=β for the applied adjustment and yB⁻¹(B−I)f=Qf+τ. On the section τ=1, and Qf uses only the prescribed S coordinates since bf=0. Each term except the last is affine. A non-affine bit on a subset has a linear dependence of the augmented vectors (1,q) on which its sum is one, by extension of linear functionals. Sum (2) over this dependence. It follows that **R′ belongs to P′**.

Project Y modulo d,R′. In outer mode Q+a spans the previous public space and a, since the Q values affinely span each prior row space. In mixed mode, away from the exceptional Q, the projection is Q+(1+Qe)a. Its span contains a (the value at zero by affine extension) and then every Q. These projections are faithful on the stated subspaces because d,R′ are independent modulo b,S,a. Restoring the R′ dimension proves (1). In particular when p=m this charges the whole new support. No claim about a generic controller follows from the endpoint identity (2).

**Deletion control.** The small mixed fixture checks all 1,023 nonzero extensions. The input rows represented by integers 8,16,64,88 sum to zero. Their four output rows sum to 2,260,994, exactly R′. On this one abstract suffix the public dimension grows from 10 to 11. Any attempted sweep removing that independent combination misses a legal placement if the remaining rows cannot span it.

### Preserving full rank before the exterior rounds

At the beginning of any late stage the narrow displacement has full rank s on ker b. Its kernel on the public input coordinates is the annihilator of S. Apply the first-block induction with V=S∩W in place of W. The initial evaluations of V on V₀ are onto, and the available Q modulo b fill S. For an inner zero alternate set Q=a+g₁ using the **actual lift** g₁. Its virtual coordinates on a,r₁ and the first cell give λ=1, since the first cell contains just the virtual g₁ input unit. The actual g₁ belongs to V. The same argument for d₀,Q and the surviving subspace V′ works since the wide t hits g₁, kills d₀ and a, and V′ is precisely V restricted by f,t. Each step restores rank s on ker b. With m=s this proves full availability again. Thus even a long initial sequence of inner rounds ends with p=s. No inner step occurs after the exterior rounds on this path.

### Across the ladder

Start with p=s after the inner rounds. Use (1) at every exterior step. At the end p is at least s+j−h, plus one for each outer round. In fact p=m since the declared support gives the reverse inequality. Thus the entire support is demanded by reachable narrow placements on the same history as the expensive wide trajectory. Section 3 now applies verbatim with the public span charge for arbitrary admissible stage lengths. This argument keeps the prescribed support updates and subsequent chart choices. It also applies to shorter sweeps that still install the prescribed next load on swept rows and admit a wide path preserving F, for example any loop of rows independent of b in span with one common direction. It does not optimize arbitrary simultaneous transfers.

## 6. Unrestricted question

The path proves the expensive histories are legal, including for a wide controller of minimum possible displacement rank at each protected return. It does not show every successful menu must have these histories. In particular [GRID §2](GRID.md) allows an arbitrary release calendar, arbitrary width-dependent frame policies and arbitrary terminal rank budgets. There need be no five-read grid, public support reset or rank-one error protected on a fixed input at each intermediate stage. The 3k+1 comparison in [REACH §2](REACH.md) remains the unconditional lower bound used here. [SHARED §1](SHARED.md) excludes approaching 3k with bounded lead at compulsory narrow price. Reaching 3k in that regime would require both escaping the present support rules and using unbounded lead.

The counts describe exact finite binary observations and turns. Dense elimination suffices for the displayed wide moves once charts and the target cell are supplied. The non-affine cell can be found using at most d+2 evaluations on a section of dimension d=max(L,J)+1. Interpolate the predicted affine array at the d unit vectors and the sum of the first two. The predicted constant is the XOR of the values at these first three nonzero points. Apply the kernel construction in Theorem B to the prediction. It produces one nonzero point where the prediction fails the grid rule. Query there. An entry differing from the prediction gives the required cell and an even zero-sum certificate by interpolation. This costs polynomial work per step given a representative narrow history and the selector, in addition to the chart cost in LATE §3. See [defect](overlap.py). It is a witness search, not an extra input to the narrow controller. The section argument can follow one simulated narrow placement for choosing each next cell, as (2) then propagates the span over all placements. The computational accounting, historical arithmetic claims and physical boundaries of the parent remain unchanged.
