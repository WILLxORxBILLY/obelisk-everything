# How much of a return must actually be built?

[Offline calculator and singular cuts](reach.html) · [Vector plate](reach.svg) · [Evidence](REACH-SOURCES.md) · [Handoff](HANDOFF.md)

**Yes, reachable frames beat 20k.** In the finite public F18 game let N(k) be the fewest scheduled observations forcing all 2k extra turns at rank r=2k+1. For k≥1,

    3k+1 ≤ N(k) ≤ 9k + (8+4√2)√k + O(log(k+1)).
    N(1) = 5.  If the narrow price is compulsory, M ≥ 3k+2.

The unrestricted leading coefficient remains open. The lower bound uses the entire menu model. The upper bound constructs menus with compulsory narrow price. Five observations are sharp for the local test specified in §4. A menu need not decompose into these tests. The [finite recurrence](GRID.md#2-an-exact-finite-recurrence-for-the-unrestricted-minimum) still gives exact synthesis at fixed k given enough resources.

![Observation counts, lower bound and return steps](reach.svg)

## 1. Comparison, collision and rank

Use the contract of [DIMENSION](DIMENSION.md) and [PENALTY §§1–2](PENALTY.md). Binary arithmetic throughout. A finite public menu gives ordered nonzero labels, adjacency changes including implicit endpoints b, common announcement times by deadlines and **all** injective placements preserving b. Rank includes b. A deterministic controller knows only releases. At each of M scheduled observations it must present the label on the whole cube at a clean frame (0,Fs), and restore pointwise at the end.

The F18 comparison of actor (u,v) against (x,y) is uᵀy+vᵀx. Add the actor exactly on one. A wrong sensor bF separates some s. Identical announcements force identical actions until the fork. For an edge d (XOR of consecutive labels), the minimum clean repair F → F+v d has bv=1 and dF⁻¹v=0. Take (u,0),(u,v) with uᵀ=dF⁻¹. Equal activations clear the first half. [ORDER §1](ORDER.md) proves the general clean cost twice rank difference. The sensor-first normalization in DIMENSION peels one such repair per observation and transports any remaining work to closure. This includes controllers using dirty intermediates. Write the narrow optimum as 2(M+h), h≥1. Saturation is at width 4k+1. A full gap means the wide optimum is 2(M+h+k).

## 2. A nested simulation and an observed-edge lower bound

Run an optimal normalized narrow policy virtually. At p independent announced rows X including b its frame is I+CX, with public evaluation P=XC. Use corresponding bases at the two widths. Maintain a wide shadow B with the same P, displacement image in a p-space S on which wide X is bijective. Start with a section for b. Lift each narrow movement column's public evaluations into S. This preserves legality since the quotient action is I+P. On a new wide row a, choose z killed by wide X with az=1 and extend S by z. In particular these spaces are **nested**.

Before extension, the wide evaluation q=a C_w lies in rowspace P. Narrow rows producing it form a fibre of dimension r−rank C, with old part of dimension p−rank P. An independent lift fails precisely when im C contains the narrow kernel of X. At a failure use any independent narrow announcement, evaluation q′, and add z(q+q′)X to B using wide X. This matches the enlarged evaluation and is invertible by the enlarged quotient. Dependent releases are automatic. Announcements in a batch can be processed sequentially without intervening observations.

Keep the actual wide frame A unchanged at such corrections. At a shadow move B → B′ take A → AB⁻¹B′. Sensors agree and the move costs one unit. The discrepancy A−B is right multiplied at moves, so its image remains in the span of the z columns of failures. Final actual rank of A−I is at most h plus the failure count. Failure requires r−p≤rank C≤p, so only p=k+1,…,2k qualify.

A full gap forces a path with **all** k failures, public rank r and actual terminal rank h+k. Freeze X₀ at p=k+1 just before the first failure. All discrepancy columns are killed by wide X₀. Both terminal displacements are in the final S, where that kernel has dimension k. Consequently

    h+k ≤ rank(A−I) ≤ k + rank X₀(B−I) ≤ k+h.

The same old projection has rank h narrowly, since its coefficients are the same rows of the final evaluation matrix. Thus narrow X₀ is injective on the terminal displacement image. This conclusion would be lost by changing the section arbitrarily at every announcement.

Suppose t observations have occurred before the failure. The narrow displacement D there has image containing K₀=ker X₀ of dimension k. Write δ=rank X₀D, so rank D=k+δ. The t movement columns span K₀ and include a column hit by b. Hence t≥k+1. Let O span only the M−t remaining **observed** edges. It projects to dimension k modulo the old rows by telescoping labels. On ker O the terminal narrow displacement equals D. By terminal injectivity its restricted rank is at most δ. Restricting rows to ker O therefore gives

    dim(rowspace D ∩ O) ≥ k+δ−δ = k.

These k rows are old. Thus M−t≥2k and M≥3k+1. The implicit edge home has no place in O.

### Why equality fails when h=1

Suppose M=3k+1. At a first failure on a saturating path t=k+1. The movement columns span k+1 dimensions, projecting onto a line under X₀. They all have the same projection since b hits each. Each prefix quotient is identity plus that common column times the cumulative edge. Invertibility forces every cumulative edge to kill the column. The prefix edge span U therefore excludes b and has dimension at most k. Since rank D≥k, U=rowspace D, im D=K₀ and the current label is b.

For **any** full-rank continuation from this narrow history the last displacement has rowspace generated by the final observed label plus b, since h=1. This row belongs to O. Hence U lies in O. The 2k suffix edges are a basis of O, with b outside O. Include the home edge, their sum. Writing D in this basis fixes each suffix movement column plus the home column, by exact restoration. For a fixed relation template these coefficients are independent of placement extensions because D uses only U. Thus the first suffix direction pins every later one.

If a generator is still undisclosed at the first suffix movement, choose the earliest subsequent label involving any component outside the then announced span. Shear one such generator by the preceding label, preserving the initial releases and all earlier observed labels. This is an allowed placement change. Earlier directions and the direction at this edge are pinned, even if more information has since arrived. The changed edge adds the previous sensor bF, toggling dF⁻¹v by bv=1. Contradiction. All rank must be known by the first suffix movement.

Use this as a wide shortcut. At a first failure with t=k+1 and the prefix structure above, if all rank is disclosed by the next move, the actual wide frame is still identity (the old shadow had zero projection and there were no prior failures). For every continuation O contains U and all already disclosed suffix labels plus b. Together they span O since they give k fresh dimensions. So O is known, independent of the continuation. Use one column hit by b and killed by O throughout, returning in one final unit. In every other case continue the nested simulation. Any path still attaining h+k would have triggered the shortcut, impossible. This proves M≥3k+2 for compulsory narrow price. At k=1 the independent exhaustive search in [GRID §2](GRID.md) covers arbitrary h.

## 3. The shorter schedule

At i retained displacements put m=k−i. For m≥10 use

    J=⌈√(m−1)⌉,   L=⌈(m−1)/J⌉,   w=L+J+4,   l=1+⌊(m−w)/2⌋.

Load in m+1 observations, run l rounds of five or six, clear in m+3. Continue at m−l. At zero-based step s let v=m−2s+[s>0]. Use five iff

    2^(v−4) ≥ binom(m+1,2) · (1 if s=0 else Σ_{j=0}^3 binom(v,j)).

This is a sufficient marker budget. Let c be the number of five-read rounds in that block. For m≤9 use the successive individual rounds j=m,…,1 in §8. Then one final observation.

    M = 1 + Σblocks (2m+4+6l−c) + Σtail (2j+5).
    T(r)=2(M+1),    T(4k+1)=2(M+1+k).

|r|Old grid M|New M|Narrow turns|Wide turns|
|---:|---:|---:|---:|---:|
|27|330|237|476|502|
|49|655|426|854|902|
|65|860|535|1,072|1,136|
|201|2,346|1,247|2,496|2,696|
|1,001|10,667|5,072|10,146|11,146|
|2,000,001|20,020,968|9,014,150|18,028,302|20,028,302|

Since v≥w≥2√(m−1), all sufficiently large blocks use five exclusively. Then excess over 9l equals 2m+4−4l, between 2w and 2w+2. As m′=m−l=m/2+√m+O(1), summing 4√m+O(1) gives (8+4√2)√k+O(log(k+1)) by telescoping √m−√m′. This prices a particular schedule. The 2t−1 lower bound for universal transfers in GRID does not apply to endpoints chosen during play.

## 4. One input suffices

Keep [GRID §4](GRID.md)'s load and table. Announce the load together. Its edge list is m rows U independent with b, then their sum. On the first block introduce k original independent rows, thereafter take any such tuple in the public span. Write K₀ for the kernel of the public rows including U at block start, K for the current public kernel. At small width use directions t+zᵢ then t, with bt=1, Ut=0 and zᵢ a basis of K₀. Every partial displacement squares to zero. Start active rows A and working rows W at U. At each return to b the invariant for F=I+Z is

    rowspace Z ⊆ span(b,A),    K ⊆ Z(ker b) ⊆ im Z ⊆ K₀.

A has m rows independent with b, beginning with W. W stays in span U. At large width retain inputs killed by b with independent displacements spanning E. Choose U killing these inputs and F⁻¹E. At public rank k+1+i these 2i constraints leave at least m+1 rows including b. The load preserves the conditions. W must continue to kill the retained inputs and inverse images.

Each round discloses **two** labels together, y and y+a or y and b. The remaining three or four are disclosed together only after both reads. Here y is a new independent row. The next W is a hyperplane in V=W_old∩ann(f) for the newly protected f. The active space becomes span(A,y)∩ann(f). Thus W shrinks by two and A keeps its size. In ordered V coordinates signal the hyperplane normal α by a=σ(α) using the orthogonal permutation of [GRID §6](GRID.md), then extend to W and A in public order. Initially W is known. The y,b route decodes differently (§7). No signal is needed after the last round. A clear list can be computed directly from the active spaces.

Choose y killing F−I at wide width. Its left kernel has dimension at least 4k+1−p>p for p≤2k old rows. Relift older inputs to kill y by adding old kernel elements, which changes no displacement. Then y kills E and F⁻¹E. At b check each working basis row d on a spanning set of lifts f=[x,0] with df=1, as in §7. Here [x,p] evaluates to 0 on b, x on A, p on y and zero on a fixed complement among old rows. If dF⁻¹f=0 take the old route. Otherwise every working row acts unchanged after F⁻¹ on all these coordinates, including the pure y lift in the old kernel.

For y,y+a write H₀=b+y, C=H₀+a. Use the ordered working rows a,r₁,…,r_L,g₁,…,g_J,g*,two spares. Let dᵢ=rᵢ for i positive, d₀=b+a+Σrᵢ, xᵢ=e_a+e_{rᵢ}, x₀=e_a. The [table](grid.py) tᵢⱼ spans the non-a coordinates, has zeros at a and rᵢ and one at gⱼ. Start with e_{gⱼ} in each cell, preserve the first row, add each remaining axis once outside its forbidden row as proved in GRID §4. Put L′=a+d. Each test specifies **one** input f.

|Test|d|f|R|H|Five-read suffix|Six-read suffix|
|---|---|---|---|---|---|---|
|Base incl. 0|dᵢ|[xᵢ,0]|—|H₀|d,L′,H|d,H,H+L′,H|
|Zero alternate|d₀|[x₀+e_{g₁},1]|—|H₀+d|d,d,C|d,d,L′,H|
|Anchor|a|[e_a,1]|—|H₀+d|d,d,C|d,d,g*,g*+H|
|Cell i,j positive|dᵢ|[xᵢ+tᵢⱼ,1]|d+gⱼ|H₀+d|d,d+R,C+R|d,d+R,L′,H+R|
|Sum i positive|dᵢ|[xᵢ,1]|Σgⱼ|H₀+d|d,d+R,C+R|d,d+R,L′,H+R|

Entries are edges, expanded by XOR from the preceding label. They identify the test by d and the second edge, with the base and zero alternate distinguished at index zero. All suffixes sum to C. Intermediate labels are nonzero by the independent y component or, when y cancels, by the displayed independent working rows. Every f has af=df=1. After the first d for base, the pair d,d for zero and anchor or the pair d,d+R for cell and sum, every remaining edge kills f.

**Wide collision.** Write arbitrary legal first moves as right factors I+wH₀ and I+v a. Then bw=yw=yv=1, av=0. At their endpoint G, with u=w+v(aw),

    G⁻¹=(I+uH₀+v a)F⁻¹,    dG⁻¹f=df+p du+dv.

The formula also holds with g replacing d. Seek a test with DG⁻¹f=0, where D consists of d, plus g=gⱼ or Σgⱼ on cell or sum. If all escape, the bases give dᵢv=0. Anchor gives au=0, so u=w. Zero alternate gives d₀u=0. Since Σdᵢ=b+a, some positive i has dᵢu=1. For that i, every cell has dG⁻¹f=0, forcing 1+gⱼu+gⱼv=1. Summing over j now gives zero on both rows of the sum test, a contradiction.

Through the specified initial suffix edges the frame agrees with G on ker D. DG⁻¹ kills E as well. Mapping f into f+E would put its image inside G(ker D) despite df=1. Thus invertibility forces an independent displacement. Later edges kill f. Old witnesses and inverse images were preserved throughout. Choose the new working hyperplane in V to kill the inverse image of this displacement, arbitrary if already killed. This explains why a single protected input suffices.

**Local sharpness.** Consider the y,y+a fork after the old checks pass. Require a return to b certifying an input f=[x,p] by the preceding singularity argument, with initial testing edges in span(b,W) containing a row hitting f, followed only by edges killing f. Require the support D of the test to consist of old working rows or their combinations with b. There must be an edge outside this span to return. With at most two suffix edges, only the first can test, hence Cf=1. For the displayed class af=1 this forces p=0. The wide player can take v annihilated by b,W and hit by y, so DG⁻¹f=Df≠0 for every such test. Even allowing af=0, Cf=1 would give p=1, and that extension is outside this lower bound. Thus **five is minimal for this certificate with af=1**. The table attains it with the narrow policy below. This argument places no restriction on arbitrary menus.

## 5. Five reads at narrow width

Write Q=y(F⁻¹−I)=qA modulo b. This q is nonzero since y hits K⊆Z(ker b), and F preserves ker b. Set bw=yw=1.

* If q=e_a set aw=1 and all dᵢ,gⱼ zero on w. Set λ=0.
* Otherwise choose a cell (i,j) hit by q on tᵢⱼ. Make exactly dᵢ,gⱼ hit w among those lists. Thus aw=0. Set λ=q xᵢ.

If λ=1 take z=0. Otherwise choose x with bx=0, Qx=1, ax=0 unless q=e_a, and put z=Zx. Write τ=1+λ=yF⁻¹z, P=Fw. Use the additive directions P,P+z on H₀,a. The second cut evaluates to aw·λ=0. Put B=F+z a, so G=B+P C. B is invertible since a kills K₀. Then CB⁻¹P=0, and y(B⁻¹−I)=Q+τ a. B−I still covers K′=K∩ker y on ker b. Indeed Z(I+x a) has invertible right factor when ax=0. In the exceptional case q=e_a, any Zx′ in K′ with bx′=0 gives ax′=Qx′=yF⁻¹Zx′=0. These choices precede the test.

**Choosing the endpoint.** For reference D₀=F or B let I₀=(D₀−I)(ker b). Use

    N = D₀ + (D₀−I)f d + t T + z′ Hnew.

T is an old working combination with b killing f. Hnew contains y and kills f. With T=0 take t=0. Otherwise choose t in I₀ with yD₀⁻¹t=1, whenever that functional is nonzero there. The first adjustment restricts the old domain to ker d on ker b and costs at most one image dimension. If it loses one, take t outside the residual image, by adding a missing vector to a functional witness if necessary. Adding t T then cannot decrease rank further (project modulo t). Without initial loss at most one can be lost. Thus at most one direction of K′ is missing. Supply it by z′ in K′, zero if unnecessary. Hnew has an independent new coordinate, so the previous image on ker b is preserved in the combined span. N fixes f, and its displacement factors through b and the new active space. It is invertible by chronological triangularity (§8). For the six-read variant with reference F one can instead choose t in K hit by y, outside the residual image when K is missing a direction. If necessary add a missing element of K′. Here F fixes K.

**Base.** Put U=dw, q₀=q xᵢ for the tested i. Use F, Hnew=H₀ and T=U q₀ L′. With U=1 the selector gives q₀=λ. Hence dG⁻¹f=1+U(1+q₀+τ)=1. The first d move to G+(G−I)f d is invertible and presents the correct label. From N the last direction P+z′ satisfies H₀N⁻¹(P+z′)=U q₀+(aw+U)U q₀=0. The two intermediate frames differ only on L′ by expansion, giving the middle repair.

**Zero and anchor.** Use B, T=0, Hnew=C. Put X=q(Af)+τ. Here UX=0 by the selector. Hence dG⁻¹f=1+UX=1. Reach G+(G−I)f d by a d,d excursion. Choose a first direction hit by b and killed by dG⁻¹, then add (G−I)f to it for the second. The destination and starting frame are invertible and have the same sensor. The remaining difference to N is supported on C.

**Cell and sum.** Use B, Hnew=C, U=dw, ρ=Rw, X=q(Af)+τ. If U=X=1 then ρ=1. Indeed on the selected row X=1+q tᵢⱼ for a cell, ruling out the selected column, while the sum hits w. Set

    β=(U OR ρ) XOR (UX),     T=β R.

If β=1 then q+τ e_a≠0, so the endpoint functional is available. Use directions P+(B−I)f+t+z′, P+t+z′, P+z′. Their net change is N−G. In coordinates C,d,R relative to B the start is identity plus (0,U,ρ)ᵀ C. The direction columns project to (X+β,U,ρ), (β,U,ρ), (0,U,ρ). Invertibility after steps one and two reduces respectively to

    U(1+X+β)=0,     ρ+UX+βρ=0.

Both follow immediately by the three allowed cases U=0, U=1 with X=0, and U=X=ρ=1. This is the actual saving over a universal transfer. Dropping β makes four of the seven allowed triples fail.

## 6. Six when the marker budget is tight

This fallback gives the same invariant with one more observation and a simpler code for the old route. For y,y+a use [Grid.select](grid.py). With q=e_a set aw=1 and dᵢw=dᵢv=0 for every i. Otherwise if q hits e_{g₁} select index zero, else select a positive cell hit by q. Make only the selected dᵢ hit w, set dᵢv=q xᵢ there and zero elsewhere. Make gⱼv=1 only for the selected cell's column. All gⱼ kill w and g* kills both. Use bw=yw=yv=1, av=0 and right factors as in §4. These consistent assignments again precede disclosure.

Write o=aw, U=dw, V=dv, τ=1+bv, qf=q(Af). Use reference F and Hnew=H in §5, with

    T = β L′ + γ R,
    β = Uτ on sums, UV otherwise,    γ = U(qf+V) on cells, 0 otherwise.

For base, zero and anchor take J₀=G+(G−I)f d. The inverse test dG⁻¹f=1 holds since V+(p+qf)(U+oV)=0. On a selected zero alternate q hits e_{g₁}, while on the exceptional anchor qf=1. Use d on base, d,d as in §5 otherwise. For base J₀ and N differ on H,L′ only. Use the universal two-row triple H,H+L′,H from [GRID §5](GRID.md), with sensor outside the support. For zero the last H direction is Fw+z′. Its cut from N is U(1+qf)+β(o+U)=0. The preceding L′ leg is then fixed by subtraction. For anchor L′=0 and J₀−N=(Fw+z′)H. Split that move on g*,g*+H using the same direction twice, legal since g* kills w and K₀.

Here is a small exhaustive proof for the other two cases, also given as executable [six()](check_reach.py). Use coordinates H₀,a,d,g and express frames relative to F on the left. All changes are supported there, so invertibility reduces to four dimensions. Put S=gv. On a cell take x=q xᵢ, y₀=1+q tᵢⱼ. On a sum take x=1+q xᵢ, y₀=1+q e_{g₁}. Let c be the cell indicator. Then qf=1+x+c y₀. Below e₁,…,e₄ are quotient rows.

    for all bits c,o,U,V,S,τ,x,y₀:
        require V=U(x+S y₀)
        if o require U=V=S=0 and τ=1
        if U require τ=1+V
        if c require U S y₀=0
        else require U≤S≤y₀
        start = I + (0,o,U,0)ᵀ e₁ + (τ,τo,V+τU,S)ᵀ e₂
        end   = I + (1,0,0,0)ᵀ (qf d + T)
        for each edge in d,d+R,L′,H+R in order:
            add its column from expansion of start+end in this edge basis
            check all 16 input images distinct

These filters follow from the selector. In particular an active positive row chose a column hit by q, with q e_{g₁}=0. The four edges are a basis of the support, so the full movement columns are uniquely determined and hit by b from the sensor difference C. All 44 projected cases pass. Removing T fails six. This finite check has no dependence on the ambient dimension.

## 7. Paying for the old-row information

At each round V is known before decoding the new W. Initially V=W=U. Use the active ordering **before** this decoding for the following code. For each working basis row d, take a pivot coordinate hit by d and use all m unit inputs with the pivot added whenever necessary to give df=1. They span, have weight one or two and y evaluation zero. They give the old check of §4. On failure take y,b. The wide excursion preserves the inverse image of the selected input because b and y fix its zero evaluations. Narrowly take identical directions on the two H₀ legs, returning to F.

**Five.** After the excursion let t₀ be the wide inverse image of f. A working d with df=1 and dt₀=0 exists. When W is delayed, choose d in V coordinates differing from α by at most three bits. Indeed the two conditions and α·d=0 are a consistent three-equation system. Correct the syndrome of α with at most three pivot columns. Initially just use the known working basis choice.

Index the weight-one or two active mask by weight then lexicographic subset order. When delayed append the index of the flip subset of size at most three by mixed radix. The budget of §3 fits this message in v−4 bits. Encode it in a vector z in V coordinates as four low bits s≠0 followed by the message multiplied blockwise by s. Peel four-bit blocks until the last has length 4 to 7. For size n reduce modulo Xⁿ+X+1 except at n=5 use X⁵+X²+1. For every nonzero four-bit s these multiplications are bijections (all 3,600 inputs checked in [tags()](check_reach.py)). They are linear in s. Thus a nonzero choice satisfies zf=zt₀=0 and, when delayed, α·z=0. Send

    e=y+z,     edges d,d+e,e.

Here coordinate masks denote their actual rows in V. Recover z from the last edge and decode f and the flip, hence α from d. The wide support d,e kills t₀ and inverse old displacements, and hits f. The singularity proof of §4 applies through two edges. Narrowly take F₀=F+Zf d, N=F₀+z′e as in §5. Choose bw=1, dw=eF₀⁻¹w=0. The latter row retains the fresh y component. Use w+Zf,w,w+z′. The first intermediate is F₀+w d and the second F₀+w e. Both are invertible by the chosen equations.

**Six.** Keep the original working basis d. In V∩ann(f) give each of its m possible inputs a three-space disjoint off zero from all earlier assignments. Greedily extend a partial space by avoiding its translates of used vectors and zero. At most 4(7(m−1)+1) are forbidden, less than 2^(v−1) since v≥⌈2√(m−1)⌉+4 for m≥10 (check the first interval and then double versus quadratic growth). Choose a nonzero z in that space killed by α if delayed and killing t₀. Let e=y initially. Otherwise add to y the orthogonal signal σ for α restricted to V∩ann(f). This restriction is nonzero since df=1 and α kills d. Send

    d,d+z,z+e,e.

From d,z recover f. The signal and α(d)=0 recover α. The first two edges give the wide collision, the last two preserve f. Use the same F₀,N and w as above with zw=0 also, possible since d,z are independent modulo b. Use w+Zf,w,w,w+z′. The extra intermediate is F₀+w z. This completes the disclosure rules without private side information.

## 8. Clearance, tail and costs

Keep a second ordered basis of A for clearance. Start at U. On protecting f pivot on a working row hitting f. Extend this pivot by old load rows first, then the chronological y slots already in the basis. Add the pivot wherever necessary to annihilate f, including on the new y. Drop the pivot. This replaces just one load row and keeps all y slots in order. In Z every new y column is inserted in the kernel of all rows disclosed through that y. All other adjustments use only b and load rows. Thus coefficients of chronological slots are killed by all previous slots and their own, and all coefficients are killed by b and the load rows. This proves the triangular invertibility used above by nilpotence, including when any subset of the coefficients is deleted.

Write Z=C₀ b+Σ Cᵢ Aᵢ in clearance order. Announce the clear together. Use edges

    A₁,b,b,A₂,…,A_m,ΣAᵢ.

Choose w hit by b and killed by A. Use w+Cᵢ on Aᵢ and w on the sum. Immediately after the first leg use t,t+C₀ on b,b with bt=1 and bF_current⁻¹t=0. These equations are consistent since the current sensor differs from b. This pair deletes C₀ b. To see invertibility at the other cuts, the partial frame is I plus the remaining triangular displacement plus w times the prefix sum. After C₀ deletion the remaining displacement kills w. Before deletion the prefix is just the first load row and kills the entire residual image and w. Thus every cut is legal. The last edge returns to identity. All clearance rows kill retained inputs, so wide displacements survive.

For j≤9 use [PENALTY §§3–5](PENALTY.md) with the load replaced by the j+1 loop, giving the identical narrow displacement before the two commitments. Retain the two suffix choices of j+2 edges, no early ending. Each round therefore costs 2j+5. The wide proof there uses y killing the current displacement and forces a fresh displacement on ker b detected by y. Older inputs are relifted as above. After k displacements, allow any final label b+e with e independent of b in the public span. At wide rank exactly k choose e outside the displacement row space too. The union of two proper subspaces cannot exhaust the span. The last movement preserves k dimensions modulo e and the sensor introduces e. At higher rank the same conclusion follows by projection modulo e and reintroducing e. Narrowly one excursion suffices. The universal simulation gives the matching wide upper price. An adversary against a deterministic controller can fix the whole word in advance by simulating it.

The construction is over exact binary rows. At the two stated widths a word uses O(r²) mask bits. A conservative O(r⁸) bit operations and O(r⁴) scratch bits per path suffice by dense elimination, polynomial scans of candidates and the bounded tag searches, plus the challenged policy's own computation. Listing the menu can be exponential. Each actor uses O(r) Boolean gates and O(log r) bounded fan-in depth for comparison and conditional addition. Observation counts compare the same extremal objective under different menus. They are neither elapsed times nor prices for computing a single cached parity. There is no assumed metric, probability, physical implementation, or change to the arithmetic partner hypotheses.
