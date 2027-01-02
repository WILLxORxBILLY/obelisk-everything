# Clearing one load while preparing the next

[Exact calculator](late.html) · [Evidence and controls](LATE-SOURCES.md) · [Handoff](HANDOFF.md)

**Theorem.** In the unrestricted finite public F18 observation problem at rank r=2k+1, k≥1, let N(k) be the least number of observations forcing the full r−1 extra turns. There are menus with compulsory narrow price and

    3k+1 ≤ N(k) ≤ M(k),
    M(k) = (17/2)k + (13+5√2)√k + O(log²(k+1)).
    T(2k+1) = 2(M+1),      T(4k+1) = 2(M+1+k).

Here M is the exact integer schedule in §7. The expansion describes that schedule. **The unrestricted minimum remains open.** The lower bound is [REACH §2](REACH.md), strengthened to 3k+2 at compulsory narrow price. The new upper bound breaks the 9k barrier of [SHARED §4](SHARED.md) by allowing tests outside the loaded space. It works even if the inverse displacements spoil every preselected working coordinate. It does not improve the cost of a universal frame transfer.

![Comparison and leading terms](late.svg)

## 1. Contract and invariant

Use the comparison, collision, minimal repair and closure rules in [ORDER](ORDER.md), [DIMENSION](DIMENSION.md) and [REACH §1](REACH.md). Over the binary field the actor (u,v) adds itself to (x,y) on comparison uᵀy+vᵀx=1. At each observation the whole cube must be clean, (0,Fs), and present the requested row bF. A row mismatch separates an input. Adjacent nonzero labels differ, including the implicit b endpoints. Finite public templates admit all injective placements fixing b. Equal releases force equal deterministic actions until the next disclosure.

Normalize to one movement per observation and a rank-priced closure, as proved in DIMENSION. On edge d, the XOR of adjacent labels, a movement F → F+v d needs bv=1 and dF⁻¹v=0. The two actors (u,0),(u,v) with uᵀ=dF⁻¹ implement it. Thus a forbidden singular cut really blocks a minimal repair. The normalization and upper gap theorem cover controllers with extra intermediate work. We build a narrow policy and exhibit a history against every normalized wide policy. Simulating the latter fixes a word of the menu in advance.

Set n=k. Run the first [SHARED §2](SHARED.md) block with n original independent rows besides b. For small sizes one can use the old schedule throughout. Keep the ordered n-row active pool A from [REACH §8](REACH.md). After i successes the revealed span has rank k+1+i. At b the wide frame has i protected inputs killed by b and A with independent displacements spanning E. Only these input constraints need survive a sweep. The inverse images may change.

At a late stage start put s=k−i. Call the public span here **old** and its narrow kernel K₀, of dimension s. Install a load on the first s sweep rows S by §6. Use the rest to complete the ordered pool A starting with S. At wide width now take W inside A killing F⁻¹E. It has dimension at least n−i=s. **W can be private.** The two widths share row coordinates, never columns or private frames.

During this stage, with current public kernel K and m=dim S, maintain at b

    narrow F=I+Z,   bZ=0,   rows Z ⊆ span(b,S),
    K ⊆ Z(ker b) ⊆ im Z ⊆ K₀,     S ⊆ A,    dim A=n.

S starts with old rows followed by slots containing successive independent disclosures y plus old rows. The coefficient of each such slot in Z is killed by all rows disclosed through its insertion. Hence Z is nilpotent, also after deleting any columns in this ordered expansion. W remains old, inside A, killing the protected inputs and their current inverse displacements. For a new protected f replace A by span(A,y)∩ann(f), and W by its intersection with ann(f) and the annihilator of the inverse of the new displacement at return. This costs W at most two dimensions. The update of S is public (§6).

## 2. Selecting tests after the sweep

Throughout a stage define

    R = ⌈√min(n,2s)⌉,   H = bit_length(64n²),
    C = 3R+H+5,         D = C+2R+7.

Use a late round only with dim W≥D and m≤min(n,2s), ensured below. Write V=S∩W and c=dim V. Release y,y+a together or y,b together. Only after both observations release the three remaining labels together, returning to b. Here y is independent of all previously released rows. In the ordinary case the row a signals a chart by its coordinates in A. The following choices can always be made with a fixed public decoding table (§3).

|Mode|Condition|a|Working space|
|---|---|---|---|
|Inner|c≥C|nonzero in V|V|
|Mixed|H≤c<C|nonzero in V|W|
|Outer|c<H|in W outside S|W|

Mixed and outer are called exterior. Write shape(t)=(L,J) for J=⌈√(t−1)⌉, L=⌈(t−1)/J⌉. Virtual axes belong to a public ordered basis. Actual rows are lifts in the working space. The narrow commitment uses only the virtual axes. All evaluations below include bf=0 and yf=p. Use zero on a fixed complement of b,A in the previously released span. Lifts of a prescribed evaluation vector are taken by binary elimination. Differences in the current kernel have no effect on the test.

**Inner.** Use shape(m) and a basis of S starting with a and virtual axes for r₁,…,r_L,g₁,…,g_J. Use [GRID §4](GRID.md)'s table tᵢⱼ of input coordinates, implemented in [grid.py](grid.py). Each cell contains e_(gⱼ) plus at most one extra unit, omits a and rᵢ, and the cells span the coordinates other than a. Lift each rᵢ and gⱼ to a working row with the corresponding unit projection on the first 1+L+J coordinates and zero on extra axes beyond these occurring in its row or column respectively. Thus all relevant rᵢ and gⱼ evaluations agree with the virtual ones. Put xᵢ=e_a+e_(rᵢ), x₀=e_a. Use the following inputs on S, zero on the rest of A.

**Exterior.** Use shape(m+1). Extend S, adjoining a first if outside, by virtual axes for r,g and two spares h₁,h₂, then to A. Lift the L+J+2 axes to working rows with unit projections on this group. In mixed mode require in addition that each lift have zero coefficient at the first nonzero S coordinate of a. Adding a can enforce it. Let e denote the input unit at this pivot. In outer mode put e=0. Use the m coordinate units as the cells tᵢⱼ in row order padded by zeros. Set t=0 except on a cell where t=tᵢⱼ. Prescribe on S

    e + t + (a·t)e    in mixed mode,       t    in outer mode.

Prescribe af=df=1, plus gⱼf=1 on a cell or (Σgⱼ)f=0 on a sum. Complete by scanning A for independent rows and prescribing zero on them. These prescriptions are consistent by projection independence modulo b,S,a, including the three alternative anchors below. Only rows actually used by the test need to be disclosed.

For both modes put dᵢ=rᵢ for positive i and d₀=b+a+Σrᵢ. Let B₀=b+y and C₀=B₀+a. The table gives **edges** after the first two observations. XOR cumulatively to get labels.

|Test|d|Inner S input|p|R′|Suffix|
|---|---|---|---:|---|---|
|Base including zero|dᵢ|xᵢ|0|0|d,a+d,B₀|
|Zero alternate|d₀|x₀+e_(g₁)|1|0|d,d,C₀|
|Anchor|a or a+h|e_a|1|0|d,d,C₀|
|Cell i,j positive|dᵢ|xᵢ+tᵢⱼ|1|d+gⱼ|d,d+R′,C₀+R′|
|Sum i positive|dᵢ|xᵢ|1|Σgⱼ|d,d+R′,C₀+R′|

Inner uses d=a on the anchor. Exterior uses all three h=h₁,h₂,h₁+h₂. In every case af=df=1 and R′f=0. The first edge projection identifies the positive row, checksum or anchor, and the second identifies the test and any required g combination. The sizes ensure L,J≥2. The y component and the specified projections ensure nonzero labels and edges. The suffix sums to C₀.

## 3. Paying for the public chart

For each n,s,m use canonical coordinates with S first. At each nonzero a independently try one flag bit and n² bits. Decode the flag as inner or exterior. Fill the unspecified basis rows by uniform coordinate strings in S for inner and A for exterior. Reject dependent extensions. This is a finite counting proof, with no randomness in the resulting controller.

For a fixed W use the first 64n² eligible a in any deterministic basis enumeration, excluding zero. There are enough by H and D. Each site succeeds with probability at least 1/16. Indeed the correct flag costs 1/2 and a full extension has probability at least 1/4 by the product of 1−2⁻ʲ (bound the tail after j=2 by 1−Σ_{j≥3}2⁻ʲ). Conditional on extension the basis is uniform. In the inner quotient by a, V has dimension c−1. Each requested projection uses at most 3R coordinates, and a failure has probability ≤2^(3R−c+1) by a union bound on nonzero functionals annihilating a uniform subspace. There are at most 2R projections. In exterior mode the image of W modulo S,a has dimension at least D−c−1, and one projection of size ≤2R+2 suffices. In both cases the failure probability is below 1/2. The pivot correction does not change that projection.

The miss probability is at most exp(−4n²). There are at most (n+1)2^(n²) subspaces, so a good table exists. Independently color nonzero pool rows for prior tests (§4) with the ≤n² nonempty masks of weight at most two. Every (D−2)-space must see every color. The same bound works using just the first 4n⁴ distinct nonzero candidates per space since 2^(D−2)−1≥4n⁴. The union bound still fits for every eligible n.

[atlas.py](atlas.py) fixes entries by conditional expectations. Enumerate subspaces by reduced echelon bases. For every required hit store its acceptable values at each candidate. The sum of products of miss fractions starts below one. Fix each site to minimize the remaining sum, which cannot increase by averaging. At termination the integer number missed is zero. Unused entries can default to zero. This costs at most 2^O(n²) bit operations and storage including exact rational arithmetic. Even without truncating the color candidates the product bit lengths are at most singly exponential. For the chart, every unresolved denominator is a power of the same alphabet size and the number of factors per condition is bounded. The same common-denominator argument works for colors.

**Optional compression.** Polynomial advice suffices. Pad the colors to the next power of two and use 8n⁴ candidates. For each table use the first required bits of a polynomial of degree below the candidate count over the binary field of degree n²+1, evaluated at the distinct padded coordinate strings. Independent uniform coefficients give independent uniform outputs on each tested list by Vandermonde interpolation. Hence the same miss bounds hold. Exhaustive seed selection and subspace verification cost 2^poly(n) time with polynomial scratch, including finding a field representation by trial division of monic polynomials. Each fixed table then needs only polynomial bits, and the challenged path can scan polynomially many candidates with polynomial bit work. This variant is an existence and enumeration argument. Efficient uniform preprocessing is open.

## 4. Forcing a new wide displacement

At wide width choose y killing F−I. Its left kernel has dimension ≥4k+1−p>p for p≤2k previously released independent rows since every change has used a released edge. Relift earlier inputs to kill y by adding vectors in the previous kernel, pointwise fixed by F. Thus y kills E and F⁻¹E. All test edges lie in span(b,W,y), so the earlier inputs and inverse images remain protected throughout.

**Prior test.** For every basis row d of the working space check whether dF⁻¹ agrees with d on the lifted A coordinates at yf=0. If it differs, take an f with df=1 and dF⁻¹f=0. One unit at a pivot of d and the other units adjusted by that pivot to give df=1 span the coordinates. Thus a weight-one or two mask suffices. In exterior mode ensure d lies outside S, adding if needed a row of W killing both f and F⁻¹f outside S, available since D−2>c. Choose z in W annihilating both, colored with the mask of f. Release y,b then edges

    d, d+e′, e′       where e′=y+z.

The last edge recovers z. The initial excursion preserves F⁻¹f since b,y kill it. The support d,e′ now kills this inverse and d hits f. Apply the collision argument below through two edges. The last edge kills f.

Otherwise all working rows act unchanged under F⁻¹ on the test lifts. This includes the pure y input, in the previous kernel. Commit to y,y+a. Write arbitrary legal first moves as right factors I+w B₀ and I+v a. Then bw=yw=yv=1 and av=0. At their endpoint G, with u=w+v(aw), one has

    G⁻¹=(I+u B₀+v a)F⁻¹,       dG⁻¹f=1+p du+dv.

For the g combination replace 1 by its actual evaluation on f. Seek a test whose d, plus its g combination if used, annihilate G⁻¹f. If none exists, the bases imply dᵢv=0 including index zero. Anchors force au=0. Indeed if au=1 then the inner anchor succeeds, and in exterior mode at least one of the three h kills u+v. Thus u=w. The zero alternate forces d₀u=0. Since the dᵢ sum to b+a, some positive i has dᵢu=1. For this i all cells have dG⁻¹f=0, so escape requires gⱼu=gⱼv for every j. Their sum gives a successful sum test, a contradiction.

**Collision.** Until the end of the testing part (first edge for base, first two otherwise) the frame agrees with its starting value on the common kernel of the test support. Both f and E have preimages in this kernel. Mapping f into f+E would violate invertibility since df=1. Thus the displacement is independent of E. Subsequent edges kill f. At b include the resulting displacement and update W as in §1. This argument applies to any deterministic wide policy and makes no assumption that the inverse constraints were visible at the preceding sweep.

## 5. A public narrow policy

Write Q=y(F⁻¹−I)=qS modulo b. It is nonzero modulo b since y hits K⊆Z(ker b) and F preserves ker b. The y,b case is recognized immediately. Take identical directions on both legs, then use [REACH §7](REACH.md)'s three moves with the decoded d,f,e′. Specifically let F₀=F+Zf d, choose bw=1, dw=e′F₀⁻¹w=0, and use w+Zf,w,w+z′. Here z′ is the supplement below, zero when d is outside S. The equations are consistent by the fresh component. The intermediate frames are F₀+w d and F₀+w e′.

For the ordinary pair choose bw=yw=1. In the following assignments impose the specified values on **virtual** axes and zero on unspecified axes of A.

* If Q=a modulo b, set λ=0 and aw=1. In inner mode set just the a coordinate. In mixed mode set just the pivot e on S. All actual positive rows, g rows and spares kill w, as does d₀.
* Otherwise select a cell hit by q on tᵢⱼ in inner or outer mode, or on tᵢⱼ+(a·tᵢⱼ)e in mixed mode. The indicated vectors span respectively the non-a coordinates, all of S input space, or the kernel of a there. Set just the virtual rᵢ,gⱼ coordinates to one, so aw=0, and let λ be Q evaluated on its base input. This is public because Q uses only b,S.

If λ=1 take z=0. Otherwise set z=Zx with bx=0, Qx=1 and ax=0 except in the special Q=a case. Put P=Fw, τ=1+λ=yF⁻¹z. Take P,P+z on B₀,a. The second cut is (aw)λ=0. Let B=F+z a so the new frame is G=B+P C₀. Since a is old, B is invertible, C₀B⁻¹P=0 and y(B⁻¹−I)=Q+τa. Its displacement still covers K′=K∩ker y on ker b. For ax=0 this follows from the invertible domain shear I+x a. In the special case Zx′ in K′ with bx′=0 implies ax′=Qx′=yF⁻¹Zx′=0. Nothing yet uses the test suffix.

**Endpoint.** With reference F or B denoted by J₀ use

    N = J₀ + (J₀−I)f d + t T + z′ Hnew.

All extra rows T,Hnew kill f. Take t=0 for T=0. Otherwise use t in (J₀−I)(ker b) with yJ₀⁻¹t=1. In inner mode use the supplement from [REACH §5](REACH.md). The d term can lose at most one dimension of this image. If it loses one, choose t outside the residual image whenever used, by adding a missing vector to a functional witness if necessary. Projection modulo t then proves no further loss. Otherwise the t term loses at most one. Supply a missing K′ direction by z′∈K′ if needed, using the independent y coordinate of Hnew. This preserves coverage. The prior test uses J₀=F,T=0,Hnew=e′.

**Why exterior needs no fresh slot.** Take z′=0. Since d is free modulo b,S,a, restricting the old domain to d=0 leaves all its evaluations available. When T=R′ one can impose R′=0 independently as well. For a base adjustment T=a+d use t=Zx with bx=ax=dx=0 and Qx=1. The need for this adjustment excludes Q=a modulo b. On ker b∩ker d the new displacement is Z(I+x a), an invertible domain change there. Thus the image still covers K′ in every case. This is the step that allows the loaded space and the working space to differ.

**Cut verification.** Write U=dw. The following calculations give the three moves by expanding the difference G+N on the prescribed edges, as in [REACH §5](REACH.md).

* Base uses F, Hnew=B₀, T=U(Qf)(a+d). When U=1, Qf=λ. Thus dG⁻¹f=1+U(1+Qf+τ)=1. Move first to G+(G−I)f d. The last direction P+z′ from N has cut U(Qf)(1+aw+U)=0. The remaining difference is supported on a+d.
* Zero and anchors use B, Hnew=C₀, T=0. With X=Qf+τ, UX=0 by the selector, including the exterior anchors. Thus dG⁻¹f=1+UX=1. Reach G+(G−I)f d in two d moves, the first with a direction hit by b and killed by dG⁻¹. The second direction adds (G−I)f to the first. The difference to N uses only C₀.
* Cell and sum use B, Hnew=C₀, X=Qf+τ, ρ=R′w. If U=X=1 then ρ=1 since a selected cell has X=0 and the sum hits w on the selected row. Put β=(U OR ρ) XOR (UX), T=βR′. When β=1 the functional Q+τa is nonzero modulo b, so t exists. Use P+(B−I)f+t+z′, P+t+z′, P+z′. In C₀,d,R′ coordinates relative to B their projections are (X+β,U,ρ), (β,U,ρ), (0,U,ρ). The two cuts reduce to U(1+X+β)=0 and ρ+UX+βρ=0, both immediate from the selector.

N fixes f and is invertible by the chronological ordering below. The pivot constraint is necessary for this policy. In the mixed fixture in [check_late.py](check_late.py) Q=a, and flipping the a coefficient of r₁ preserves its group projection but changes the base cut dG⁻¹f from one to zero.

## 6. Overlap pays for the sweep

Let r₀ be the number of independent extra rows modulo S after stripping b from the used old rows a,d,R′ (prior uses just d). In inner mode r₀=0. In exterior mode 1≤r₀≤3 and three is possible only in outer mode. For the prior test d∈S tells the controller which rule to use, without any chart.

Adjoin these extra rows to the old part of S. Pivot on a used old row hitting f, extend it first by old rows, then the chronological slots, then in inner mode by y (e′ for prior). Add the pivot as needed to kill f and drop it. This gives S′. Complete S′ to A′ in public order from span(A,y)∩ann(f). All these operations depend only on disclosed coordinates and the public input prescription. The update preserves the row support of N−I since N fixes f. All new adjustments except z′ use old rows and coefficients in K₀. The fresh slot has coefficient in K′. Adding old pivots changes no previous chronological coefficient. This proves the triangular invariant, including prior markers outside S.

Write m′=dim S′, c′=dim(S′∩W′). The old intersection together with the extra rows lies in W and the enlarged support. Its intersection with the two new constraints survives, hence

    c′ ≥ c+r₀−2,        m′ = m             if inner,
                         m′ = m+r₀−1        otherwise.
    m′−min(c′,H) ≤ m−min(c,H)+1.

For inner use c≥H+2. For one extra row c can drop by one, for two it cannot drop, and for three c<H and the credit grows by at least one. This accounting is sharp as a dimension inequality. Repeating r₀=2 with c′=c in mixed mode spends one each time. It does not prove those losses necessary against every controller.

Begin with m=s. After j returns the sweep therefore needs at most s+j+H slots. On the first late stage c starts at least n−2l by the dimension formula for S and W in A, where l is the first block progress. Subtract min(H,n−2l) from that cap. We fix this cap before any play. With j as in §7, 2j≤s−D+2 and 2s≤n+2R+4 (use the initial batch formula for s>n/2). Thus cap≤n−j and cap≤2s. There are at least n−j old dimensions in A. Pad the old part of S to the required total size with independent old pool rows, before the chronological slots. An old pivot is always available since at most j original old rows were removed.

**Simultaneous sweep.** Denote the padded rows by Dᵢ in this order, their number by m*, and expand Z=C_b b+ΣCᵢDᵢ. Use edges

    D₁,b,b,D₂,…,D_(m*),ΣDᵢ.

Take w hit by b and killed by all Dᵢ. On Dᵢ use w+Cᵢ+zᵢ, with zᵢ a basis of the current kernel on the first s−j rows and zero elsewhere. At a reset use all zeros. On the sum use w. For the b pair use t,t+C_b where bt=1 and bF_current⁻¹t=0, consistent since the current sensor differs from b. At the first cut the first old row kills the residual image and w. After b deletion the remaining triangular displacement kills w, and every partial prefix kills w. Installed zᵢ are killed by the entire current public span, so triangularity survives replacement. This proves all cuts as in REACH §8. The endpoint is I+ΣzᵢDᵢ, the next load or identity. The first block uses this same modification at its clearance with n−l new columns. Every sweep edge kills every protected wide input. No inverse-image assumption crosses this boundary.

## 7. Integer schedule and asymptotics

Use [late.bill](late.py). Include the [SHARED](SHARED.md) price P(k) as the option to reset immediately. For n=k≥10 take l=1+⌊(n−L−J−4)/2⌋ with (L,J)=shape(n). If l>0 run the first block at cost 2n+3+6l−c₅, where c₅ is the number of five-read rounds before replacing its opener by four, exactly [REACH §3](REACH.md). Put s=n−l. While s≥D(n,s) one may take

    j = 1+⌊(s−D)/2⌋,      cost = 5j + cap + 3,      s ← s−j.

Before every test dim W≥s−2(j−1)≥D. At any boundary one may end with an unloaded sweep and pay P(s) for the rest, including the final observation. At a reset the public rank k+1+i leaves ≥s+1 dimensions killing the i inputs and their inverse displacements, including b. Hence the smaller block starts exactly as required. Take the least bill over these stopping choices. All releases and lengths are fixed by the chosen schedule.

After k successes the final b+e observation of REACH §8 forces rank at least k+1. At rank k choose e outside the displacement row space and independent of b. Modulo e all k ranks persist and the sensor adds e. At larger rank the same projection loses at most one before adding e. Narrowly this last excursion closes in one further unit. The dimension simulation supplies the matching wide upper bound. This proves both turn optima for the given menu.

|k|Earlier P(k)|M(k)|Saved|
|---:|---:|---:|---:|
|1,000|9,707|9,689|18|
|10,000|91,720|88,191|3,529|
|100,000|904,720|858,169|46,551|
|1,000,000|9,014,127|8,522,555|491,572|
|1,000,000,000|9,000,432,516|8,500,639,765|499,792,751|
|1,000,000,000,000|9,000,013,657,694|8,500,020,079,456|499,993,578,238|

For example at 1,000 the first 467 successes cost 4,338. The shared sweep has already loaded 533 rows. The next 168 cost 840 plus 704 for clearance. Resetting at 365 costs 3,807.

**Second term.** Eventually c₅=l and l=n/2−√n+O(1). Each late stage costs 8j+5R+O(H), since s−2j=D+O(1). The recurrence s′=s/2+O(√s+H) takes O(log n) stages, shrinking geometrically above a sufficiently large multiple of H and spending at most O(H) further steps. R=√(2s)+O(1) even at the first clipped stage. Thus

    R = (2+√2)(√(2s)−√(2s′)) + O(H).

For a stop at t, summing and using P(t)=9t+O(√t+1) yields

    2n+5l+8(n−l−t)+9t+5(2+√2)√n + O(√t+H²)
    = 8.5n+(13+5√2)√n+t+O(√t+H²).

The t term absorbs a negative constant times √t up to a bounded loss. Exhausting the ladder gives t=O(H²) by the stopping inequality. The immediate reset costs 9n+O(√n), so minimizing gives exactly the expansion stated above.

A word at either width needs O(k²) row bits. A literal actor uses linear Boolean work and logarithmic bounded fan-in depth. The table setup in §3 is separate. None of this prices a physical device or changes the number-theoretic assumptions for field queries.

## 8. A matching bound for the dimension accounting

One can optimize the leading coefficient within a precise relaxation of these rules. This also identifies a condition a better method could remove. Consider chains starting with a pool of size n and ending after L≤n successes. Charge n+1 to load, at least n+1 for the first sweep and five per success with one opening discount. Allow arbitrary first progress 1≤l≤n/2. Later stages may choose any j≥1 with 2j≤s−D+2 at remaining size s, and get their new load for free. They pay five per success and sweep at least the worst final support allowed by the following **dimension-only** rules.

* At each new stage m=s, w=dim W=s, and any initial overlap max(0,2s−n)≤c≤s must be covered.
* Allow w to decrease by two each round. Use the mode thresholds and updates of §6, allowing every numerical transition consistent with max(0,m+w−n)≤c≤min(m,w) and the stated overlap inequality, with r₀=0 inner, 1 or 2 mixed, and 1 through 3 outer. A fixed sweep must pay for all such histories. The controller may reset to a new chain at any stage boundary.

The optimal leading coefficient under this accounting is **17/2**. Indeed consider the allowed path starting at c=max(H,2s−n). While c≥C take inner, keeping m fixed and dropping c by two. Thereafter keep c constant and take r₀=2, growing m by one per step. This path respects the dimension bounds. In the inner part w and c drop together. In mixed mode w before a step is at least D, so even after the drop it exceeds c. The lower overlap bound falls by two or one respectively. The number of inner steps is at most

    min(j, max(0,s−⌊n/2⌋)).

The displayed bound is the decrease of max(0,s−⌊n/2⌋) across the stage. Thus all later sweeps together cost at least Σ(s+j)−(⌈n/2⌉−l), which is at least 3(L−l)−(⌈n/2⌉−l). Including initial charges and tests gives

    2n+1+5L+3(L−l)−⌈n/2⌉+l ≥ 8L+n/2 ≥ (17/2)L.

Sum over resets. A bounded final tail affects only an additive constant. Sections 6–7 cover every allowed numerical path at the matching leading price. The bound would still hold with one opening discount per later stage if its sweep also pays one extra observation to close the loop.

**Limit of the converse.** The path above is an adversarial sequence of dimensions. There is no proof that an F18 opponent can enforce the mixed two-row transitions against arbitrary encodings, or even that a particular wide controller realizes all those dimensions. The count shows why simply choosing different batch sizes in this worst-case accounting cannot approach 3k. Restricting the reachable overlap trajectories, decreasing the cost per protected input, or dispensing with fixed full-support sweeps could change the answer.
