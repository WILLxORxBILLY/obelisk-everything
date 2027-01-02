# Both Gram panels with physical leakage

[Paired measurement](../../reference/READER.md) · [Conserved displacement](../../reference/DYNAMISM.md) · [Native collision](data/TurnedCross.obl) · [Replay](audit.py) · [Lean components](Leak.lean)

## What the panels can decide

A common preserving channel is a testable requirement. A test of that requirement need not recognize the actual path through the equipment. Here are three distinct answers. These tests allow a broader channel class than the perfect [two-port Bell-plane audit](../BRIDGE.md). In particular the switched-sector example is a limitation of the Gram record under that broader class. It does not pass a perfect matched Bell-plane audit.

* Independent branch operations give a sharp interval of initial energies even with arbitrary correlations outside the intended two tensor coordinates.
* One common operation gives a stricter feasible set. On the unit circle, **a common gain is forced by conserving one binary observable**, even with arbitrary hidden memory inside the channel. No pulse duration or diagonal-tensor promise is needed on output.
* With leakage, even agreement of both inferred gains and both Gram panels can hide orthogonal occupied sectors. Turning one advanced output by the original h quarter before a cross-comparison reveals the substitution on an explicit minimal bank. A larger experiment cannot certify an unobserved excursion that restores the entire state.

## Measurement and case bank

Use the [E/U grade pair](../../reference/DYNAMISM.md) A=J₉₆, B=J₃A, with B=±J₉₉. They are real symmetric anticommuting involutions. In a real frame they act as Z and X on a two-level factor, with multiplicity eight. Let n≥3 be odd, N=2^(n−1), X=A^⊗n, Y=B^⊗n. Here X and Y denote full tensor observables. The local quarter (I+J₃)/√2 applied on all terminals is U. It sends the two full signed coordinates (a,b) to (−b,a). The sign here uses B=J₃A consistently in both charts.

Start with the supplied signed [odd encoding](../../reference/odd/README.md) of a real pure ψ. Its hot tensor F consists of all 2ⁿ expectation values on tensor strings of A and B. Only the two diagonal entries u=⟨ψ,Aψ⟩ and v=⟨ψ,Bψ⟩ survive. The turned preparation is the encoding of (I+J₃)ψ/√2 by odd signed conjugation. Their tensors are F₀=(u,v,0,…) and F₁=(−v,u,0,…). Write x=u², y=v² and T=x+y≤1. The target is x, sufficient for the logical binary energy score under the additional calibration, state, pinching and connectivity assumptions of Master VI.

Independent repetitions in the same terminal convention give the five scalars

    T=‖F₀‖²=‖F₁‖²,   Rᵢ=Fᵢ·Qᵢ,   Sᵢ=‖Qᵢ‖²,   i=0,1,

where Qᵢ are the full hot tensors after the two respective continuations. Multiplying the mean product of n actual paired C readers by 2ⁿ gives each dot product. This follows by expanding C=(A⊗A+B⊗B)/2 at every terminal. It works for arbitrary output states, including mixed states with nonzero off-diagonal tensor entries. A shared random variable correlating the two preparations inside one product can invalidate this identification. Every acquisition statement assumes fresh products or certified bounds on departures from them.

### The physical feasibility lemma

For a single arbitrary n-terminal state, let a,b be its X,Y means and S the squared norm of its full hot tensor. The **exact** physical range is

    d=a²+b²≤1,         d≤S≤N(1+d)/2.                         (1)

To see this, put J=B A on each active factor. Resolve the N joint eigenspaces of −J₁Jᵢ for 2≤i≤n. On the active factors these are real planes. Each nonempty product of the n−1 generators contains a traceless factor, so each joint projector Πⱼ has normalized trace 1/N. X and Y preserve each plane and act as two anticommuting axes. Spectators can be included without changing this algebra. Let zⱼ=(⟨Πⱼ X⟩,⟨Πⱼ Y⟩). Anticommutation gives ‖zⱼ‖≤⟨Πⱼ⟩ and Σ zⱼ=(a,b).

Changing an even subset of the factors in X from A to B multiplies by an even J product. The even products are exactly the N sector characters up to fixed signs. For odd subsets use Y as the base, since n is odd. The two Walsh transforms give

    S=N Σⱼ ‖zⱼ‖²,    and more generally F·G=N Σⱼ zⱼ(F)·zⱼ(G).      (2)

Conversely any list with Σ‖zⱼ‖≤1 is realized by taking a real two-level density on each plane with trace at least ‖zⱼ‖ and those two means, allocating the spare trace arbitrarily. The lower bound in (1) uses equal vectors. For the upper bound expand (Σ‖zⱼ‖)²+‖Σzⱼ‖². Every cross term is nonnegative by Cauchy–Schwarz. Equality is achieved with two opposite vectors along the sum, of lengths (1±√d)/2. At zero sum choose an arbitrary direction. Interpolate from the equal-vector list to this maximizing list to fill the interval. This proof uses ordinary finite-dimensional quantum positivity. It does not make the power of two a primitive probability axiom.

## Sharp independent-drift interval

In panel i, assume the advanced X mean is conserved and the Y mean is multiplied by an arbitrary cᵢ∈[−1,1]. The two multipliers can differ. All other hot correlations are free subject to positivity. Write z₀=y, z₁=x for the moving squared coordinates, Dᵢ=T−Rᵢ and Eᵢ=T−2Rᵢ+Sᵢ. In this paragraph zᵢ is a scalar, separate from the sector vectors above. The squared norm λᵢ of the unwanted entries obeys

    Dᵢ=(1−cᵢ)zᵢ,     Eᵢ=(1−cᵢ)² zᵢ+λᵢ,
    zᵢ Eᵢ−Dᵢ²=zᵢ λᵢ.                                          (3)

Each responding panel with Eᵢ>0 lower bounds zᵢ by Dᵢ²/Eᵢ. If both respond,

    T−D₀²/E₀−D₁²/E₁ = y λ₀/E₀ + x λ₁/E₁.

In particular at x,y>0 zero deficit forces both λᵢ=0. The witness concerns the entire hot tensor, not arbitrary unobserved degrees of freedom. A positive deficit is compatible with a single fixed, conserving channel.

Here is the sharp interval including all degenerate boundaries. Require 0≤T≤1 and process each panel separately, suppressing i.

1. Reject D<0 or E<0. At D=0 the interval is [0,T] when T≤S≤N(1+T)/2, empty otherwise. At D>0 reject E=0.
2. For D>0 and E>0 begin with [max(D/2,D²/E),T]. Put b=2S/N−1−T+2D. If b>0 cap the upper endpoint at D²/b. An inverted interval is empty.
3. With resulting I₀,I₁, the feasible set for x is **I₁ ∩ (T−I₀)**. To impose λ≤L, for D>0 cap the upper endpoint also at D²/(E−L) when E>L. For D=0 require E≤L. A specified gain interval can be imposed directly by D=(1−c)z.

Indeed c=1−D/z for D>0, and the output diagonal mass d=T−2D+D²/z is then ≤T. Its two inequalities in (1) give exactly the lower and upper cuts. At D=0 it equals T. This proves necessity and sufficiency. The conditions are rational for rational exact records. Width, divided by two, is the minimax absolute error under this contract. In particular 1/2 on both mixed reads and 1 on both advanced self-reads at T=1,N=4 gives the full interval [1/4,3/4]. Treating each passive determinant ratio as an equality would reject an admitted record.

For physical attainment, choose the independent sector densities in (1). Every x in the interval is possible on a real pure logical ray, since the active disk can be purified with a real spectator. Even a requirement of global X conservation on **all inputs** does not shrink this interval when the branches may implement different operations. Decode to the logical pure input, discarding the inert mixed factors. Purify the desired output. Its ±X components have the same norms as the corresponding ±A input components. Choose isometries separately in the two bands taking those input components to the target components, extending on unused directions and adding environment dimension as needed. The combined isometry intertwines A and X and gives the required marginal. This attainment may be tailored to the input and branch. It is not a claim about a common fixed pulse or its native availability.

For noisy intervals on T,Rᵢ,Sᵢ retain a *single* latent T. Require x+y=T and x,y≥0, Dᵢ=(1−cᵢ)zᵢ and dᵢ=T−(1−cᵢ²)zᵢ. Add (1), the measurement intervals and any leakage and gain bounds before projecting to x. This constant-variable semialgebraic description is exact, including resonances. With rational bounds, fixed-degree real quantifier elimination gives a polynomial bit bound in the coefficient lengths including n. It can return multiple intervals. Pruning each panel using independently fluctuating T would enlarge this feasible set.

## Common-channel theorem

Now assume *one* CPTP map Λ from the 16-dimensional logical input to the n-terminal output, including the encoding and any fixed memory initialization. The selector applies the grade-3 intervention before this common evolution. There is no external record of which input was selected available to Λ. Require global conservation Λ*(X)=A. Equivalently every Stinespring isometry V of Λ intertwines X and A, since a ±A input must have zero wrong-band probability. Arbitrary hidden output and environmental memory are allowed. A common unitary acting on different selector-correlated initial environments does not meet this premise.

In the real frame write ψ=(α,β) with spectator vectors and ψ′=(p,q)=((α−β)/√2,(α+β)/√2). Thus u=‖α‖²−‖β‖² and v=2⟨α,β⟩. Let w,w′ be the two advanced Y means. Their **exact common-channel support function** is

    max(s w+t w′) = √{ (s v+t u)² + (1−T)[s²+t²+2 max(st,0)] }.    (4)

In particular T=1 forces (w,w′)=c(v,u) for one common c∈[−1,1]. There is no assumption about a cosine Hamiltonian, the absence of spectator mixing or the size of the unwanted tensor components. Thus R₀=x+cy, R₁=y+cx and the [Master VI active intervention](../../reference/DYNAMISM.md) identifies x at every nonresonance. At T<1 one cannot infer drift just from unequal apparent gains. For instance |u w−v w′|≤√{(1−T)[T+2 max(−uv,0)]}, sharp in either direction. To test unknown signs use all compatible u,v with the appropriate squares. No orientation is extracted by fiat.

Proof. Write V₊ and V₋ for the two isometries on the A bands. Then w=2αᵀCβ, w′=2pᵀCq for the real contraction C=Re(V₊* Y V₋) on the at most two-dimensional real spectator span. Conversely every such contraction occurs. Embed the plus vectors isometrically, and embed the minus vectors after Y with prescribed projection C and orthogonal remainder (I−CᵀC)^{1/2}. This can be done already with an active output qubit and an environment, followed by the odd encoder, so equality is possible with zero off-diagonal leakage. The support is the trace norm of 2(s αβᵀ+t p qᵀ), by singular value duality. In dimension two its square is the Frobenius square plus twice the absolute determinant. These two terms are

    (1−u²)s² + (1−v²)t² + (1−T+2uv)st,       (1−T)|st|.

This proves (4), including collinear limits. The set is compact convex, so the support is a complete description of its projection. Equivalently it is the convex hull of the two centered ellipses with shape matrices (v,u)(v,u)ᵀ plus (1−T) times I or the two-by-two all-ones matrix, allowing segments and points. Equation (4) alone has eliminated the two self-reads Sᵢ, which can carry additional information.

### Full finite common-channel criterion

Take one real positive semidefinite block per sector j on two copies of the k-dimensional span of α,β, k≤2,

    [ Pⱼ   Cⱼ  ]
    [ Cⱼᵀ  Qⱼ  ],       Σ Pⱼ = Σ Qⱼ = Iₖ.

For each of the two inputs (r,s)=(α,β),(p,q), form vectors

    Zⱼ(r,s)=( rᵀPⱼr−sᵀQⱼs,  2rᵀCⱼs ).

Then Rᵢ is the dot product of the fresh two-vector with Σ Zⱼ and Sᵢ=N Σ ‖Zⱼ‖². **Simultaneous feasibility of these equations is necessary and sufficient** for a common conserving channel. Cross-comparisons are added by (2), with U rotating each sector vector by the same quarter because it preserves every relative J sign and sends X to Y and Y to −X.

Necessity takes the real Gram matrix in sector j of ΠⱼV₊ and YΠⱼV₋. Conversely factor the Gram matrices and put their vectors into the corresponding plus sectors using an enlarged environment. Apply Y to the second family to place it in the minus sectors. Completeness on each input band gives isometries and the two bands are automatically orthogonal. Extend to all input spectator directions. This realizes the entire data set with one channel. If only T,x are fixed, the required spectator Gram matrix is determined by the signed choices u,v and unit normalization, so it is enough to work with two spectator coordinates. This criterion has O(N) blocks of order at most four, quadratic norm constraints and a finite existential description. It is exponential in n before elimination and is not a linear semidefinite feasibility program.

## A single native turn breaks a substitution collision

At the calibrated axis u=+1,v=0 put S=S₀ and c=R₁. Then R₀=1. Add two reads

    K=Q₀·Q₁,         H=Q₀·(U Q₁)

on independently prepared advanced states, where U acts on each terminal of the second output. This U is *after* the advance. Moving it before would change the question.

**Sharp saturation theorem.** Suppose S=N. At five layouts a common preserving channel exists exactly when |c|≤1 and

    N c² ≤ S₁ ≤ N(1+c⁴)/2.

At seven layouts require |c|≤1, set a=K/N, and instead use the following necessary and sufficient tests:

    H=−N c,     0≤a≤(1−c²)/2,
    a²/(N−1) ≤ S₁/N−c²−a² ≤ a².                               (5)

The common Gram blocks now have scalar entries pⱼ,qⱼ,kⱼ with p,q probability vectors and kⱼ²≤pⱼ qⱼ. The first output has vectors (pⱼ,0) and the turned-input output has ((pⱼ−qⱼ)/2,kⱼ). Thus S=N forces p supported at one sector h. Only k_h=c can be nonzero and q_h≥c². Immediately H=−Nc and K/N=(1−q_h)/2. The nonnegative qⱼ/2 away from h have sum a and therefore squared sum between a²/(N−1) and a². Interpolation between a uniform and concentrated distribution attains this interval. This proves (5). Eliminating a gives the five-layout range since a varies continuously from zero to (1−c²)/2, including with all leftover mass at one second sector. At u=−1 exchange p and q.

Away from saturation p_max≥Σpⱼ²=S/N. Outside the maximizing sector Σ|kⱼ|≤√(1−S/N) by Cauchy–Schwarz. Hence

    S₁ ≥ N max(0,|c|−√(1−S/N))².

The bound is sharp at S=N. The record (T,R₀,R₁,S₀,S₁)=(1,1,1/2,4,1/4) at n=3 passes the common-gain test and both individual positivity tests. It is impossible for a common conserving channel. Two branch channels attain it by assigning the first output to one sector and the second uniformly over all four sectors, each using gain 1/2.

### Actual case search

[The audit](audit.py) executes [E](../../reference/data/AdvanceE.obl) and [U](../../reference/data/AdvanceU.obl) production and turns, recovering 3 and the actual 96↔99 action. Their physical lift remains a hypothesis. At n=3 choose branch channels which dephase the decoded active qubit at common gain 1/2 and route the result into a designated relative-sign sector i or j respectively. Carry both active axes to the corresponding real sector, discarding spectators. Both channels conserve the X measurement on all inputs.

Cases are the 16 ordered pairs (i,j). The question is equality of occupied sectors, necessary for the common preserving mechanism on this bank. The five-record tuple is (1,1,1/2,4,1) in the order above. K is zero even when i≠j. In the matching case the same channel works and (5) forces agreement. In a mismatching case the sectors are orthogonal. Direct relative J signs could detect this in a richer menu. The **minimum claim concerns only the listed scalar layouts**.

Run the original coverage judgments on every offered read, the five-layout bank and the bank enlarged by K. The first failure at six reads is (0,0) against (0,1). The only successful single read is H, equal to −2 on agreement and zero on mismatch. Thus one extra scalar layout is necessary and sufficient here. [TurnedCross.obl](data/TurnedCross.obl) and its [inversion](data/TurnedCross-flip.obl) are the receipts. The interpreter decides finite rank-coded coverage. Real integer matrices independently check this predicted read on every ordered sector pair at n=3,5. No inference of an unseen path follows.

## Coupling to a routed port and bounded imperfections

The [eight-command test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d96c31bda30dc12fbce4328bb38032c8967cdc1/new/quaternionic-descent/PORT.md) locates a logical input at a trusted port under its private intervention and shared-isometry hypotheses. Calibration, both input choices and repeated products must meet the *same* channel assumptions. Without that transfer, passing port trials cannot constrain these experiments.

Here is an additional test if the calibrated binary axis is accessible. Let d=16. Supply a uniform choice of logical ±A eigenspaces with the normalized projector in each band. Read the wrong X sign after the actual operation. Equivalently measure wrong parity between Aᵀ on a reference and X on the output of a normalized maximally entangled input. A phase-insensitive port alone does not supply this oriented measurement. Denote the wrong probability by p. If bracketing already certifies approximation to the specified preserving unitary on the same process, propagate that bound instead.

There exists an exactly preserving isometry V₀ with

    ‖V−V₀‖op ≤ √(2 d p).

Keep each diagonal band block of V and take its polar isometry, completing kernels within the corresponding output sign space. Enlarge the environment if necessary. With singular values tⱼ of both blocks, total squared wrong-band Frobenius mass is Σ(1−tⱼ²)=dp. Total squared Frobenius distance to the completed isometry is 2Σ(1−tⱼ)≤2dp. The operator norm is bounded by the Frobenius norm. The reduced trace-norm error, also with arbitrary input spectators, is at most e=min(2,2√(2dp)) by the pure-state distance inequality and contraction.

With exact fresh inputs enlarge the error bars of Rᵢ by e and Sᵢ by 2Ne. The first bound uses the contraction uX+vY of norm √T≤1, or its turned version. For the second, (2) yields tensor distance ≤√N times trace-norm distance. Resolve the sector, sum norms of the two-vector differences and use trace duality in each sector. Each tensor norm is ≤√N. The same 2Ne correction applies to a cross-read between two advanced states. If certified extra routing or drift contributes at most η trace-norm distance on each advanced output to the **same** fitted channel, replace e by min(2,e+η). With uncertainty in both product factors use N(η₁+η₂) by (2). For a joint state only known to be within trace norm η of the required product, use 2ⁿη instead by the operator norm of the raw product reader. Marginal bounds alone cannot justify independence.

At T=1 clip outward error intervals for a=1−R₀,b=1−R₁ to [0,2]. Intersect the rectangle with a+b≤2, rejecting emptiness. If the origin remains, every x∈[0,1] is possible on these mixed reads alone. Otherwise x=b/(a+b). Its minimum uses b=b_min and a=min(a_max,2−b_min). Its maximum uses a=a_min and b=min(b_max,2−a_min). Every intermediate value occurs. This is exact for independent scalar error boxes on the two mixed reads. The conversion of port loss or p to those boxes was a conservative relaxation. The interval cannot be uniformly small near a full period. At fixed nonzero gain G changing x by h changes both mixed means by G|h|.

## Costs and status

The five layouts need ten independent preparations with six advances and four n-terminal input quarter banks per sample of all records. Each additional K or H layout uses two advanced preparations, one input quarter bank and n paired reads. H adds one further n-terminal bank on output. Each n-terminal layout uses [the same n paired readers and returned marker](../../reference/READER.md). Timing, calibration, supply, records, resets and occurrence remain extra physical services.

[Replay](replay.sh) uses Master VI source fixtures, the same documented historical Rust reader and replacement Space crate, Python with NumPy and Lean 4.36.0. [Exact checks](audit.log) include sector transforms, switched occupancy controls at two sizes, support and interval identities. [Lean](Leak.lean) verifies eight components including displacement, the two-panel identity, algebraic support reduction and a finite minimum bank. [Axiom log](lean.log). Equations (1)–(5) and general stability are written proofs. The projection uses Bloch disks, Walsh character orthogonality, Gram realization and singular value duality. The result under challenge is their joint application to the turned native channel with spectator and sector constraints. No global priority claim is made.
