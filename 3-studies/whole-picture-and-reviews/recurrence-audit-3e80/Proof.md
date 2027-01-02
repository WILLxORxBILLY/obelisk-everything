# The missing reading
[Interactive experiment](index.html) · [Native model](Permission.obl) · [Lean](Erasure.lean) · [Replay](replay.sh)

Two minimum-dimensional devices agree on every fully read profile history. One can avoid the endpoint encounter forever. The other admits no such state. We prove this on the actual eight-probe permission graph and identify an experiment requiring just one omitted reading.

## Prior claims checked

Targeted transcript reads, with local JSONL line numbers. The 01a266e7-3e80 session already treated confinement (8237), hidden sensitivity (29358), reachability (32602) and a recurring tour (32913). Related checks included 01a29078-4de7 line 10366 on clocks, 01a290db-219f line 9306 on firing and 01a2915b-10f2 line 5321 on hidden workspace. These are pointers to provenance, not mathematical premises.

* [Return](../SignArrow-3e80/Return/Proof.md) already permits controlled backtracking. [Two ports](../SignArrow-3e80/Reveal/obelisk-clock-reduction/sharp/Proof.md) studies a different six-site horizon with alternating ports.
* [Sign](../sign-29078/Read.md) treats the relative sign of two interfering routes. [Probe](../complete-01a2915b/Probe.lean) treats composition with hidden workspace.
* [Enactment](../enactment-3e80/Proof.md) adds standing for a generated actor. [Standing](../standing-3e80/Standing.lean) addresses a selected recurrent schedule. Its 296 states and the dimension below implement different contracts.

Here the new comparison fixes even the probabilities of every fully read history and minimizes the closed carrier. We vary which registers actually couple. No claim of literature priority.

## What the record forced

### Minimum Carrier Theorem

In the path model, encode x by eight bits with A low and H high. Let D be path adjacency over F₂. The comparison q_a(x) = aᵀDx determines whether actor a sends x to x XOR a. The eight readings determine x because the determinant recurrence removes the first two vertices. Use the eight unit actors plus J=A XOR H, allowing only active moves. Permission for J is supplied. [Native replay](native.py) verifies all 1,152 directed moves via turn, checks connectivity of the 255 nonzero masks and counts 128 directed J moves. Mask 1 has sole neighbor 3.

**Claim.** On any connected finite simple graph with a leaf, a fixed finite unitary with fixed Lüders vertex measurements realizing the uniform neighbor walk for all times from even one preparation needs dimension at least M = 2|E|, the number of directed edges. At equality each vertex has rank equal to degree.

**Proof.** Write P_x for the vertex projections. Iterate the channel that applies U and then discards the measurement outcome, i.e. block-dephases in P_x. A convergent subsequence of Cesàro averages of the post-reading states has a stationary limit σ. The block dephasing is an orthogonal projection in Hilbert–Schmidt norm. Equality of the norms of σ and UσU† forces UσU† = σ. Also σ commutes with every P_x. The observed law from σ (read the current vertex first) is the stationary walk, by averaging time shifts of each finite cylinder. Its marginal π_x = deg(x)/M follows by detailed balance and connectivity.

Each positive eigenspace E of σ reduces U and all P_x. The stationary law is a positive mixture of the stationary laws of their normalized projectors. Each component has the same vertex marginal. Indeed, in the stationary walk the empirical frequency of x converges in mean square to π_x. The lag-k covariance is π_x(T^k(x,x) − π_x) for transition matrix T. Its Cesàro mean tends to zero since T is similar to symmetric normalized adjacency, eigenvalue 1 is simple by connectivity, and all other eigenvalues lie in [−1,1). Averaging the partial sums gives vanishing variance even for period two. Nonnegativity transfers mean-square convergence to each positive mixture component. Stationarity then fixes its expectation. Thus rank(P_x|E)/dim E = π_x. At a leaf this forces dim E divisible by M. Equality exhausts the carrier and fixes every rank. ∎

For attainment take basis |u,x⟩ indexed by incoming arcs, with x present. A step sends it to Σ_y C_x[y,u]|x,y⟩. Each C_x is unitary of constant entry magnitude 1/√deg(x). From a definite incoming arc, reading the present vertex after every step gives exactly the uniform walk by induction. This attains M = 1152. From arbitrary superpositions the first transition may be nonuniform. No unrestricted CPTP lower bound is asserted.

### Two Minimum Realizations Theorem

Here are all choices needed to reproduce the example. R reverses eight bits. Use the same neighbor order for rows and columns. At x < Rx take increasing neighbors and positive normalized Fourier matrix F_d, entries exp(2πijk/d)/√d indexed from zero. At Rx transport the order and coin by R. At fixed x, J is inactive and neighbors are mirror pairs. Put their smaller members first in increasing order followed by the corresponding mirrors. Use [[1,i],[i,1]]/√2 tensor F_(d/2).

Override four vertices by the following real coin with the indicated port orders.

    x     inner     exterior        2 C_x
    24    28 56       8  16         1  1  1 −1
    28    24 60      12  30         1  1 −1  1
    60    28 56      62 124         1 −1  1  1
    56    24 60      48 120        −1  1  1  1

Its rows are orthogonal. Simultaneously exchanging the inner and exterior pairs within their respective blocks preserves the matrix. Thus the walk U₀ commutes with R. Let f=q_B q_G and S|u,x⟩=(−1)^f(x)|u,x⟩. Set U₁=U₀S. Reversal exchanges B and G, hence preserves f. In table order q_B=0110, q_G=0011, f=0010. [Permission.obl](Permission.obl) builds f with one change. Applying a sign controlled by f is a supplied quantum implementation.

For any common preparation with a profile reading at time zero and after every step, each history vector changes only by the product of its source signs. This follows from S P_x=(−1)^f(x) P_x. It holds for all lengths, with spectators, and implies equality of unnormalized branch density matrices. Even access to each terminal branch cannot identify the device.

Now register only whether a J edge was crossed after each step. Let P project onto arcs labelled J, Q=I−P. Define D_t(U) as the kernel of the vertical stack of PU(QU)^k for 0≤k<t. By induction this equals the common kernel of PU through PU^t since Q does nothing on surviving vectors with zero detection amplitude. Its intersection over t is the permanently avoiding space.

Let X₀ assign amplitude 1/2 to each internal arc arriving at 24 or 60, zero elsewhere. X₁ does likewise for arrivals at 28 or 56. The first two columns of the coin add to (1,1,0,0)ᵀ. Thus U₀ exchanges X₀,X₁, neither ever meets J. For U₁ starting in X₀ the routes from 60 change sign. The two inner columns now subtract at both 28 and 56, giving unit probability outside the square at step two. Exterior masks 12,30,48,120 have probability 1/4 each. Only 30 and 120 enable J, each of degree five. The third step detects J with probability 1/10.

The exact rank certificate below proves D₁₁(U₀)=span(X₀,X₁) and D₁₁(U₁)=0. For U₁ the minimum summed first-hit probability through step 11 on the unit sphere is some δ>0 by compactness. Conditional survival through k blocks is bounded by (1−δ)^k, including for mixed inputs. This gives almost-sure eventual detection. Eleven steps guarantee positive probability, with no assertion of certainty by eleven.

### Eleven-Step Theorem

Let w(x) count ones of the nine-bit word x XOR (x shifted left by one). An ordinary active turn toggles two adjacent unequal bits of that word, so preserves w. In the no-hit evolution the weight of the present vertex therefore cannot change. Count all incoming arcs by current vertex and detector rows by departure vertex.

    w                   2      4      6      8
    input dimension   132    620    380     20
    J rows per tick    20     60     44      4
    U₀ rank at 11     130    620    380     20
    U₁ rank at 11     132    620    380     20

Even arbitrary local scattering coins on these arcs give at most 600 tests on the 620-dimensional sector through ten steps. Thus at least 20 dimensions survive undetected. U₁ attains exactly 20 by the rank 1132 certificate at ten, then zero at eleven. This proves optimality in the arc model.

**Certificate.** [walk.py](walk.py) advances a row basis of P, PU, …, PU^(t−1), equivalent by an invertible right shift. Only fresh pivots must be advanced since the preceding span already advanced into the current span. [verify.py](verify.py) separately constructs the four no-hit blocks and stacks the eleven explicit first-hit matrices. The two calculations use (prime, image of ζ₈₄₀) = (2521,38) and (3361,9). Each image has exact order 840. Every entry lies in the cyclotomic ring localized at degrees 1 to 8. For c_n=ζ_n+ζ_n⁻¹ use √2=c₈, √3=c₁₂, √5=1+2c₅, √6=c₈c₁₂, √8=2c₈ and √7=Σ_(j=0..6) ζ₇^(j²)/i. The last sum before division is purely imaginary by pairing residues with nonresidues, with positive imaginary part from sin(2π/7)+sin(4π/7)−sin(π/7)>0. Its squared modulus is seven by summing ζ₇^((j−k)(j+k)) over j,k. Thus both specializations preserve the specified square-root choices. A nonzero reduced minor certifies a nonzero complex minor. The matching upper bounds come from the explicit pair, dimensions and ten-step obstruction. Intermediate modular ranks alone give lower bounds only.

## What the record did not force

### Single Omission Theorem

Prepare (|24,28⟩+|60,28⟩)/√2. Ask jointly for 28 at tick two and 24 at tick three. At tick one the inner routes through 24 and 60 have equal amplitude. Returning to 28 has probability 1/4. Conditional on return the inner vector is proportional to (1,1) or (1,−1). Applying the first coin row gives conditional probabilities 1/2 or 0. Registering the intermediate route and throwing away the result instead gives the diagonal mixture and conditional probability 1/4 for both.

    intervention at tick one    U₀       U₁
    read and discard           1/16     1/16
    omit                        1/8        0

Zero omissions cannot work by branch equality. With definite starting profile even the tick-two profile alone cannot reveal the sign because different predecessors arrive on orthogonal arcs. The tick-three test is earliest for that protocol. This is identification from exact laws, not perfect single-shot discrimination.

## Exact minimum repair

### Binary Record Theorem

Apply Obelisk.recovery_iff_constant_on_fibres to the two device labels with the fully read law as record and absence of permanent confinement as target. One fibre contains opposite targets. A supplementary record works iff it separates the labels. Two symbols suffice and are necessary. The predicate “is the omitted-reading probability zero?” attains this. [Core](receipts/collision.out.json) checks one supplied separating probe and [Local](receipts/local.json) checks auxiliary alphabet size. The collapsed two-row input is justified by the proofs above.

For a reversal-invariant Boolean scalar sign computed from present readings, zero change gates give only affine functions. Their coefficients are mirror paired, so the value is constant on all palindromes, in particular 24 and 60. It also agrees on 28 and 56. Hence the two-dimensional space survives. One change suffices by U₁. This cost excludes the base coins and sign implementation.

### Weak Reading Theorem

For any Boolean profile test g let S_g be its sign. Before each U₀ apply the channel (1−p)ρ+p S_g ρ S_g with 0<p<1. Then permanent avoidance is impossible **iff** g separates 24 from 60 or 28 from 56. At p=1/2 this is exactly an unread projective g measurement.

Indeed every finite word in U₀ and U₀S_g has positive probability. Zero detection requires zero on every word. The all-U₀ word first restricts the initial vector to span(X₀,X₁). Applying U₀S_g followed by eleven U₀ steps requires S_g to take that vector back into the same span. A separated pair forces its coefficient to vanish. Prepending one ordinary step swaps coefficients and forces the other to vanish too. Thus thirteen steps suffice, and compactness again yields eventual detection almost surely. Conversely if neither pair separates, both branches preserve the span. For symmetric g only the first pair can separate. Recording two labelled bits exchanged by reversal would change this cost convention.

## Next foundational reduction

The exact obstruction to recovery here is the choice of allowed interventions. Fully recorded continuation forgets relative signs between distinct intermediate profiles. Retaining coherence for even one intermediate comparison restores a distinction about infinite avoidance. Neither the native permission table nor the fully recorded law compels coupling the detector, assigning standing to J, selecting this coin, or passage of time.

**Verification boundary.** [Lean log](lean.log) covers arbitrary signed additive branch traces, a Boolean parity lemma, the binary recovery theorem and the abstract 620/60 dimension bound. The graph counts, cyclotomic ranks and carrier theorem are outside Lean. [Core quantum replay](native.log) evaluates the exact reduced four-port experiments, with exterior and return factors proved above. Run bash replay.sh in this folder with the sibling runtimes available. No Lake build.

### Single Omission Tomography Theorem

Fix any known flat arc coins on a connected simple graph with at least one edge. The only unknown is a static scalar sign s_y per vertex. Allow calibrated incoming superpositions at a definite starting vertex, and read profiles only. Join y and z in a comparison graph when they have a common neighbor x. Its components are exactly the even-walk classes, since each link replaces two steps and loops may be deleted.

**Three ticks recover every relative sign in a component.** Pick any neighbor v of x. Prepare at x by applying the known inverse coin to a desired outgoing vector supported on y and z. Write b_y=C_y[x,x] C_x[v,y] and similarly for z. Choose outgoing amplitudes proportional to 1/b_y and 1/b_z with common normalization squared 1/(d_x(d_y+d_z)). Both coefficients are nonzero. Skip the first profile reading, then require x followed by v. The two appearances of s_x cancel. The joint probability is

    (s_y + s_z)² / (d_x (d_y + d_z)).

Reading and discarding the first profile instead gives 2/(d_x(d_y+d_z)). Thus each calibrated experiment gives one equality bit from its exact law. Conversely, multiplying signs by any constant sign per even-walk class is invisible for every schedule of profile readings from a definite starting profile. All paths at tick k lie in the same class because going back along one and forward along another takes 2k steps. The multiplier is a common phase at every tick. This proves an exact equivalence for the stated experiments.

With n vertices and c classes there are 2^(n−c) possibilities modulo that ambiguity. A spanning forest needs n−c tests and fewer binary equality answers cannot suffice even adaptively. This counts exact binary answers, excluding shot complexity and more general multi-outcome tomography. [The explicit forest](forest.json) spans all 255 masks with 253 tests in two components. [Replay](tomography.py) verifies the graph, rational probabilities and binary decoding on a basis and the actual change function. Thus omitting one reading per experiment recovers the full sign layer modulo two class signs, and with known coins determines the entire J-avoidance problem. By Obelisk.recovery_iff_constant_on_fibres the forest answers are sufficient and every proper subforest loses a relative sign. The earlier two-device experiment is one instance where the two coefficients already coincide.

### Intrinsic Parity Clock Theorem

On the permission graph the exact binary clock is

    h(x) = popcount(x) + w(x)/2   modulo 2
         = Σ x_i x_(i+1)         modulo 2.

Indeed w/2 counts runs of ones, so the difference counts adjacent occupied pairs. Polarization gives h(x+a)+h(x)=h(a)+aᵀDx. Each allowed actor including J has h(a)=0, so every active turn flips h. Connectivity makes the coloring unique up to exchange. Appending one bit sends the signed counts for last bit 0 and 1 to their sum and difference. Starting at (1,0), eight applications give (16,0). Removing zero leaves classes of size 135 and 120. Their incoming arc dimensions are both 576, since each edge ends once in each class.

For Z|u,x⟩=(−1)^h(x)|u,x⟩, every unitary supported on the active steps satisfies U†ZU=−Z, independently of the coin. The same identity holds in the Heisenberg picture for every trace-preserving channel whose Kraus operators each send each class into its opposite, by anticommutation and completeness. Thus irreversible noise can retain an exact clock. The older confinement clock required a trapped sector in its own setting. Here even the device with zero trapped dimension has this clock globally.

The class sign ambiguity is invisible even to preparations straddling the classes when only profile readings and the J detector are used. The two starting pieces stay orthogonal in opposite classes at every common time, and those projections commute with Z. For the extra twist UZ, (UZ)²=−U². Thus the undetermined sign cannot alter detection probabilities. A measurement coherently mixing the classes would enlarge the contract. The clock measures parity of executed turns. An idle step would violate the active-step premise.

More generally, if an additional actor a is offered on this same connected graph, the clock survives iff h(a)=0 for nonzero a. D is nonsingular so some active x exists. If h(a)=1 the new edge joins equal colors and closes an odd cycle, making a single even-walk class. The old connected graph already fixed any possible two-coloring. Hence of the 255 nonzero profiles, exactly 135 preserve this clock as actors and 120 destroy it. This is an exact selection restriction conditional on keeping the clock. It does not select J uniquely.

## The Two Clocks Theorem

**Prior result corrected for attribution.** The coloring h for J and its 135/120 count are precisely c in [Standing, lines 22–26](../standing-3e80/Proof.md). The new step is to classify the clocks of arbitrary menus, and to identify them with the observational ambiguity proved above.

Take any even path length n≥4, all unit actors, and any subset of extra nonzero actors. Write p(x)=popcount(x) mod 2, Q(x)=w(x)/2 mod 2 and h=p+Q. A binary profile function flipping on every active turn exists iff the entire menu lies in at least one of

    O = {a | p(a)=1}           H = {a ≠ 0 | h(a)=0}.

These are exactly the two inclusion-maximal menus preserving a binary clock. On a connected graph the clock is unique up to complement, given respectively by p or h. This classification quantifies over *all* binary colorings, including nonlinear choices.

**Proof.** Identify a mask with its even difference word of length N=n+1. The units become adjacent transpositions on this word when active, so their orbits are exactly the nonzero even weight layers. An arbitrary clock must equal p(x)+b_(w(x)), since p already flips on unit moves. In difference coordinates the polar product is ordinary dot product. A weight-r actor sends a weight-k mask to weight k+r−2j when their supports overlap in an odd number j. The clock equation is

    b_k + b_(k+r−2j) = 1 + p(a)   in F₂.

If r=2 modulo 4, take j=r/2 and one further occupied position outside the actor. This is possible since N is odd. The resulting same-layer edge forces p(a)=1. If no actor has weight divisible by four, O works.

Otherwise let R be the greatest actor weight divisible by four and L=R/2. Every actor of weight r divisible by four has an edge from L to L+2. Choose j=r/2−1 inside and L−r/2+1 outside. The latter fits since (R+r)/2+1≤N. Hence *all* such actors have the same p(a), as they impose the same left hand side. If odd, O works. If even, the entire menu lies in H. Conversely p flips for O and polarization proves h flips for H. Masks 5 and 11 witness that the menus are incomparable. On a connected graph any two clocks differ by a constant. ∎

**Eight probes.** The earlier weight-four criterion gives 126 individual completing actors. All preserve a clock. In nine difference positions p counts the occupied odd-indexed positions modulo two (indices 1 through 9, by telescoping). Of the four-subsets, 5·4 + 10·4 = 60 have odd parity, leaving 66 even. The 60 odd completions split the nonzero profiles 127/128 and the 66 even ones split them 135/120. All six reversal-fixed completions are even. A single reversal-fixed completion therefore forces the old clock without choosing J. A mixed pair such as J and 11 breaks both. Among pairs of distinct individually sufficient actors exactly 66·60 = 3960 destroy the clock. The minimum number of extra actors needed for connectivity without a binary clock is two.

By the single omission theorem for tomography, the consequence for static signs is exact. In a connected menu the even-walk comparison graph has two components if a clock exists, one otherwise (insert an odd closed walk to change parity). The 3960 pairs change the minimum number of binary equality answers from 253 to 254 and make the formerly invisible inter-class relative sign measurable. This assumes fresh known flat coins for the specified graph, without asserting the same coin on altered ports.

[Audit](tomography.log) checks every single extension, every extension of J, and all 256 subsets of eight weight/parity types via representatives, including redundant unit types. It verifies the layer relations for every actor within each type. The general proof above does not rely on that enumeration.

[Clock.obl](Clock.obl) verifies 381 turn witnesses across all 255 nonzero actors, including both choices of common layer for weight four. For pairs the record “each connects” is constant. J paired with 5 and J paired with 11 give opposite clock targets. By Obelisk.recovery_iff_constant_on_fibres a supplemental record must separate equal-parity from different-parity pairs. The full 7875-row array exceeded Core's input limit. The replay enumerates all pairs then removes duplicate (left parity, right parity, target) rows, preserving exactly all probe collisions. [Core](receipts/pairs.out.json) checks that both individual parities are necessary in that bank, or one XOR answer when supplied. The target formula rests on the theorem, independently of this decoder check.
