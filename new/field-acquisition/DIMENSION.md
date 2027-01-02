# When a larger carrier costs more

[Interactive lab](dimension.html) · [Construction](dimension.py) · [Rank solver](residual.py) · [Source and claim ledger](DIMENSION-SOURCES.md) · [Native words](dimension-native)

**Sharp stabilization theorem.** Let r≥3 be the maximum linear rank of the sensor and requested rows in a finite menu of public disclosure patterns. For every n≥r the exact worst-case F18 price is nondecreasing in n and constant from **n=2r−1** onward. No smaller universal threshold works. A single pattern of 3r−2 observations has price

    6r−2 turns for r ≤ n ≤ 2r−2,
    6r   turns for n ≥ 2r−1.

The exact game takes 2^O(r²) times polynomial work in the explicit input, even with arbitrarily many repetitions. A different conclusion holds for [descending returns](SCALE.md). Their checkpoint price is exact at **every** feasible n. A permutation of distinct returns adds at most two turns to that bound. Sometimes both are necessary.

![The last increase for ranks three through seven](threshold.svg)

## Contract

Use [PATTERN-GAME](PATTERN-GAME.md) with the same menu alphabet and disclosure convention. All algebra is binary. Write question labels as rows and directions as columns. A public template consists of b followed by m nonzero questions. Consecutive labels differ, including the final return to b. Known slot releases expose actual labels by their deadlines. A realization is any injective linear placement taking the template sensor to the public sensor. Different templates can share a public history. Actions may depend on announcements, never on the unknown input or its answers. All embeddings and menu choices are adversarial. No average over placements is taken.

F18 turns add (u,v) to (x,y) when uᵀy+vᵀx=1. Demand x=0 and the actual fixed sensor by at every announced observation for every starting (0,s), followed by pointwise restoration. Distinct prescribed rows have an input separating them. If two announcement histories coincide the controller has to resolve both continuations from the same frame. These are the two comparison tests. Repair costs count actual turns. In particular a logical cache of old answers cannot replace later observations under this contract.

At each clean read y=Fs for an invertible frame F. [ORDER §1](ORDER.md) proves the exact distance 2 rank(G−F), including dirty intermediate moves. In rank units a legal additive step F → F+v d requires bv=1 and d F⁻¹v=0 to change the sensor by the nonzero row d. Its physical actors are (u,0),(u,v) with uᵀ=d F⁻¹. This uses the binary comparison pairing only. The clean sensor, available axes, public calendar and embedding promise are implementation assumptions.

## 1. Delay all surplus work until restoration

**Normal form.** For every deterministic controller there is a causal controller of no greater cost on each transcript that spends exactly one rank unit per observation. All remaining cost is rank(F−I) after the last observation.

First suppose F and G are invertible and d=b(G−F) is nonzero. Put A=G−F and uᵀ=d F⁻¹. On im A the functional b is nonzero, and uᵀ cannot coincide with b. Indeed equality would give bG F⁻¹(G−F)=0, hence bG F⁻¹=b after right cancellation of G, contradicting d≠0. Choose v in im A with bv=1 and uᵀv=0. Over the binary field, two different nonzero functionals are independent, and a zero second functional is harmless. Then N=F+v d is invertible, bN=bG, and

    G−N = (I−v b)A,     rank(G−N) = rank A−1.

The projection deletes exactly the line of v in im A. The choice only needs the current target.

Simulate the old policy internally. If its consecutive frames are E,J and our current frame is F with bF=bE, take G=F E⁻¹J. This transport preserves the sensor and rank(G−F)=rank(J−E). Moreover rank(G−J)=rank(F−E). The step above gives

    1 + rank(N−J) ≤ rank(J−E) + rank(F−E).

The inequalities telescope, starting with zero discrepancy. At the end use the triangle inequality to restore directly. The simulated policy uses only public information. This proof permits even a controller that spends extra turns in anticipation of later commitments. Upper constructions below can still use paid intermediate repairs.

## 2. A smaller exact game

Keep the k independent announced rows in a k-by-n matrix X, with b first. All earlier row differences have been announced, so normal form gives

    F = I+C X,       P = X C,       L = rowspace C.

C has n rows and k columns. The game stores only P and a canonical basis of L, besides the public node. Necessarily rowspace P ⊆ L. Rank(F−I)=dim L since X is onto, and F is invertible exactly when I+P is. For the latter equivalence a nonzero kernel vector projects through X to a nonzero kernel vector, and conversely one lifts through C.

**A new independent announcement.** Pad C by a zero column. Before padding, a new row a gives q=aC in L. Append q to P and a zero right column, and pad L with a zero. Writing l=dim L, precisely the following q are possible

    k+1+l−rank([P; q]) ≤ n.

Indeed the fibre of q has dimension n−l. If q is outside the row space of P, the fibre is disjoint from the span of X. Otherwise its intersection with that span has dimension k−rank P, so there must be a strict surplus. An already dependent announcement is exactly its coefficient label. Retain together all templates giving the same label, including the common next independent generator. A partial independent placement extends by completing a basis.

**A move.** For due difference dX choose h=Xv with first bit one. Set P'=P+h d and require I+P' invertible. Since C'=C+v d, there are just two cases.

* If v=Cz, enumerate z with Pz=h. The new space is the image of L by a ↦ a+(az)d.
* For v outside im C use L'=L+span{d}. A functional killing C and hitting v recovers d, proving equality. Such v exists if h is outside im P or n>k+l−rank P. This follows by comparing the dimension n−k of the fibre with l−rank P inside im C.

These conditions apply to **every** realization of the table, so the minimax recurrence loses no strategies. The final cost is twice m plus twice dim L. [residual.py](residual.py) tries terminal rank budgets 1,…,r. A useful pruning rule takes W to be the span of the remaining edge rows including the return in a possible template. Pad L in the same coordinates. Future unit steps preserve L modulo W as a row space. At the last read the displacement also contains the last nonzero difference to b in W, so the terminal rank is at least 1+dim((L+W)/W).

Each public event has at most as many history classes as templates. There are 2^O(r²) choices of P,L, at most 2^O(r) local trials per table, and polynomial elimination and indexing costs. This gives the stated bound for time and tabulation space including explicit calendars. Concrete lifts use binary linear systems and rank factorization. The supplied Python solver returns values and cache counts. Its recursive implementation is intended for finite experiments. An iterative evaluation in reverse event order avoids Python stack limits for long words.

## 3. Monotonicity and saturation

Compare widths n and n+1. A controller in the smaller game can simulate a larger-game policy keeping the same P and nested L ⊆ L⁺ with dimension difference at most one. Both start zero. Every small-game independent announcement is available in the larger game by the fibre inequality. Dependent labels are identical. When the larger policy uses v=C⁺z use the same z in the smaller game. The common image map preserves containment and cannot increase codimension. When it uses an outside column, use one in the smaller game too if possible. Adding the same line to both spaces preserves the invariant.

The only exception has h in im P and n=k+l−rank P. Since the larger game can use an outside column, necessarily L=L⁺. Choose any Pz=h for the smaller move. The image of L under a ↦ a+(az)d lies in L+span{d} with codimension at most one. If d lies outside L the map is injective, otherwise it loses at most one dimension. This restores the invariant. At closure the smaller rank is no larger. Thus the worst-case price cannot decrease with width.

For an upper bound in **any** dimension keep L=rowspace P. One way is to use a linear section J of X (XJ=I) whose image contains im C. It exists when X is injective on im C, exactly the equality of ranks. Choose v=Jh for any legal h. Both C and v then lie in a subspace on which X is injective. A disclosure only adds evaluations. The adversary at this table may choose any q in rowspace P. This gives the game on P alone.

For the matching lower bound an adversary against arbitrary C can restrict every new independent announcement to that same set of q when n≥2r−1. Before the announcement k≤r−1 and l≤k, so k+1+l≤2r−1. Every visible q is available even if the controller stored invisible directions. All actual moves project to legal h, and the terminal rank is at least rank P. This proves saturation. It also explains why dropping L earlier can change the answer.

## 4. A family reaching the last possible increase

Let k=r−1≥2. Take independent rows u₁,…,uₖ and b=Σuᵢ. Disclose every b+uᵢ at the start. Request the k excursions

    b+u₁, b, b+u₂, b, …, b+uₖ, b.

Only then disclose y independent of the uᵢ and request

    b+y, b+y+u₁, …, b+y+u₁+⋯+uₖ = y.

The last return to b is unobserved. This is one template, and the actual suffix reveals y by addition of b. The 3k+2 changes give the compulsory lower bound.

**Small width.** Let K be the common kernel of the uᵢ. If n≤2k choose k columns zᵢ spanning K, padding by zeros. For excursion i use directions wᵢ,wᵢ+zᵢ on the same edge row uᵢ, choosing bwᵢ=1 and uᵢwᵢ=0. Previous complete excursions add only columns in K and fix K pointwise. Both moves are invertible and leave the cumulative update Σzᵢuᵢ. Some j has yzⱼ=1, since y is independent. Choose h with uᵢh=[i=j] and yh=1. On the suffix edges

    y, u₁, …, uₖ, y+b

use directions h, h+z₁,…,h+zₖ, h. They all hit b. After t of the u-edges the frame is

    Bₜ + h(y+Σ_{i≤t}uᵢ),     Bₜ = I+Σ_{i>t}zᵢuᵢ.

Bₜ is its own inverse because all uᵢ kill all zⱼ. The invertibility test gives (y+Σ_{i≤t}uᵢ)Bₜ⁻¹h = 1+[j≤t]+[j>t]=0. The final move cancels the displacement. Nothing about y was used before its release.

**Large width.** At compulsory cost the frame after the excursions must be F=I+Σzᵢuᵢ for some zᵢ, with no constraint on their cross evaluations needed. When n≥2k+1 their annihilator has dimension at least k+1. Choose y outside the span of the uᵢ in that annihilator. Then yF⁻¹=y. Closure forces the first and last suffix directions to coincide, say h, by comparing the coefficient of the independent row y. Invertibility on entry forces yF⁻¹h=0. Invertibility of the last frame I+h(y+b) forces yh=1 since bh=1. Contradiction.

One extra rank unit suffices. Run the excursions with no storage. After y arrives insert the unsensed update z₁u₁ with z₁ in K and yz₁=1, then use the small-width suffix with j=1. This proves sharpness for every r≥3, with independent tests and actor synthesis in [dimension.py](dimension.py). A fixed embedding padded with known zero label components does not get harder. The change is in the **set of possible disclosures**.

## 5. A shorter dimension counterexample

![Question masks detecting a stored change on three and four axes](dimension.svg)

Request x,b,y,x,b+y with b,x,y independent, revealing x and y at first use. The optimum is **12** when n=3 and **14** when n≥4. After x,b at compulsory cost the frame is I+z(b+x) with bz=xz=0, by invertibility on both legs. On three axes choose the unique nonzero such z. Every independent y hits it. Choose a first direction hitting b,x and add z for the return direction. After disclosure choose v with (bv,xv,yv)=(1,1,0). Use v+z,v+z,v,v on the remaining four edges. The explicit three-bit check in [Dimension.lean](Dimension.lean) uses the first direction v in these coordinates. Adding z to both prefix directions changes only the first intermediate frame and preserves invertibility.

With n≥4 choose y killing z outside span{b,x}. The displacement of the first two legs vanishes on projection to (b,x,y) evaluations. All subsequent frames preserve the common kernel, and their quotient frames are invertible. The remaining edge rows 5,6,7,4 in these coordinates have only the constant relation. Closure forces all four projected directions equal. That common direction must hit b,y,b+y, impossible. The 14-turn policy uses a clean first round trip, then the same first three suffix directions with any z evaluating to (0,0,1), followed by a rank-two restoration. The intermediate frames are verified by the formulas in [fork](dimension.py). Equivalently, the three successive frames are I+(v+z)(b+y), I+(v+z)(b+x), I+v y+z(b+x), all invertible by their action on the quotient. A single known logical pattern therefore separates the dimensions.

## 6. Closing the gap for descending returns

Retain all notation and hypotheses of [SCALE §§1–2](SCALE.md). The p outward rows aᵢ are independent with b. Each is released before slot rᵢ≤i. At the summit learn which positions R to revisit in decreasing order. A legal cut set H intersects every [rᵢ−1,i−1] with rᵢ>1. For every n≥p+1 the exact price is

    2(p+1+ min over legal H of max over R of |H ∪ R|).

The legal-block construction in SCALE proves sufficiency. Here is a placement adversary that works without spare axes. Normalize the controller by §1. Let vᵢ be the outward directions. At slot j+1, select cut j exactly when Dⱼ=vⱼ+vⱼ₊₁ has evaluations on the then disclosed rows independent of the previously selected D's. Let S denote their span. These evaluations stay independent as more rows arrive. All D's are killed by b.

Consider a release just after slot l≥1. Write X for the span of disclosed rows including b and F for the frame there. The space V=span(vₗ,S) is separated by X, since bvₗ=1. The frame fixes X's common kernel pointwise. Hence X also separates F⁻¹V. Choose each new row a outside X killing F⁻¹V. Such a choice exists because restrictions of X to F⁻¹V exhaust its dual. Subtract an element of X with the required restriction from any row outside X. For simultaneous announcements enlarge X successively. Initially choose arbitrary independent rows.

Suppose no cut is selected from this release through the read of a. The functional λ=aF⁻¹ belongs to the enlarged disclosed span since F⁻¹−I kills the old common kernel. It kills V. Each later unselected D agrees with a member of S on every currently disclosed row, hence λ kills it too. Inductively λ kills every direction from slot l+1 to the deadline. At the deadline frame G we have λG=λF=a=bG, implying λ=b and therefore a=bF, the previous already disclosed row. This contradicts independence. The selected cuts H are legal.

Finally put cᵢ=aᵢ+b. The summit displacement is Σ_{j<p} Dⱼ cⱼ + vₚ cₚ (indices start at one). Restrict to the common kernel of cₚ and cⱼ for j in R. The other c's remain independent there. Rank is therefore at least |H∖R| by independence of selected D's. Compulsory suffix terms vanish on this restriction. Restoration needs at least that many extra rank units, simultaneously for every R. This proves necessity. [challenge](dimension.py) extracts the cuts while simulating an arbitrary controller.

Consequently the paired-calendar closest-string identity, advice reduction, polynomial one-extra-pair decision and NP-complete two-extra-pair decision of SCALE now hold down to n=p+1. Agreement guards are unnecessary. For the four binary words of length two, unrestricted pivot counting gives 18 turns. Legal cuts and the exact residual game give 20 even at n=6.

## 7. Arbitrarily permuted distinct returns

Let each R now arrive in any prescribed order without repetitions at the summit. The previous lower bound still applies since the suffix uses the same row span. The price is either that bound or **two turns more**.

Choose optimal legal cuts H. Within a block ending at h choose the outward direction vᵢ constant, hitting b and **all** a₁,…,aₕ. These are available before the block. On the outward move at i the direction annihilates all previous difference rows and the current one, so invertibility holds. Then Dⱼ=0 outside H and cᵢDⱼ=0 for i≤j.

Insert missing H positions as unsensed stops in the specified return. Construct a second path backwards from home to the summit, visiting H∪R in the reversed augmented order and finally p. For positions S already passed set

    K = I+Σ_{i∈S} Dᵢ cᵢ,      δ = Σ_{i∈S} Dᵢ.

The sum is nilpotent by the strictly triangular evaluations, so K is invertible. At the next position j prescribe frame K+(z+δ)cⱼ. Successive differences have rank one, since the next direction absorbs Dⱼ after visiting j. Require bz=1 and cⱼK⁻¹z=cⱼK⁻¹δ for every visit. Each new equation has row cⱼ plus a combination of earlier c's. Independence gives a simultaneous solution. The two summit frames differ by (z+v₁)cₚ. Bridge them after the read at cost at most two turns. [permute](dimension.py) prefers z=v₁ if feasible.

**Exact full-return classification.** With rᵢ=i and every interior position revisited, descending order costs 4p. Every other permutation costs 4p+2. At 4p every change has rank one. Read the return backwards from b. The direction of the first edge is forced to equal v₁ by the coefficient of b in the displacement. At each subsequent edge after a matched initial segment, the coefficient of the last matched row forces the next direction to equal vᵢ. Thus at the first mismatch the return would have to move from the actual frame F at i−1 to a later row aⱼ, j>i, with vᵢ. After slot i the adversary can reserve aⱼ outside the disclosed span killing F⁻¹vᵢ. This is possible since aᵢ₋₁ hits that column. Complete the other labels independently. The forced move is singular, proving the lower bound even for a known permutation. For a hidden menu containing a non-descending full permutation the same price follows.

On the original six primes the two tested sensors use the outward masks 1,4,8,16,32 and return positions 4,3,2,1 or 4,3,1,2. Both ask nine questions. The policies use 20 and 22 turns respectively. Omitting just the summit bridge from either exchange word breaks restoration on 32 of 64 inputs. These are new tests on the bank. The protected ten-read service has its own order and fault assumptions.

## Costs and limits

The rank solver uses ordinary bit matrices. Calendar cut search retains the exponential or special polynomial prices in [SCALE §7](SCALE.md). After cuts are known, O(pn³) binary operations by schoolbook elimination suffice for the permutation compiler, with O(pn²) bits storing explicit frames. For the sharp family use O(rn³) operations at the same precision. Forming the fixed six-prime integer product costs at most five multiplications of up to 21-bit positive integers per observation. A 313-entry square table or reduction modulo 8 supplies the independent residue control. No prime search occurs in these supplied-sensor experiments. The seven-axis witness is a binary model only.

A direct Boolean parity circuit needs O(mn) gates for the logical answers. This paper measures the additional obligation to present actual readings and restore the state under public information constraints. No quantum hardware, primitive metric, probability law, universal speed advantage or solution to sealed prime-partner synthesis follows.
