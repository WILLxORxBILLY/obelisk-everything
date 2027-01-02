# Which part of the apparatus has to change?

[Two-button theorem](BUTTONS.md) · [Permutation order and paired trials](program_price.py) · [Lean](ProgramPrice.lean)

The two-button test forces two logical factors and a reusable exchange on reachable histories. Here is a sharper physical distinction. A large device can pass without moving its initial entangled data at all until the stop. That alternative has an exact memory price. There is also an unconditional lower bound on how much of the apparatus must be dynamically involved, irrespective of the rest of its size.

## 1. Every realization needs an active space of at least 256 dimensions

Fix any proposed physical decomposition of Bob's specimen as C⊗F. Suppose every pre-stop button channel acts only on C, leaving F untouched as a channel, including its correlations. Count **all** changing systems and wires in C. Initial entanglement with F and arbitrary joint terminal detection are allowed. We do not assume the extracted factors already sit inside C.

**Theorem.** Perfect play implies dim C≥256. At equality, the two logical banks together occupy exactly the active matrix algebra on reachable states. No upper bound is imposed on F.

Indeed from [the compiler](buttons.py) the available words realize every J_x⊗J_y as a channel on the logical slots. Square each required positive axis turn and multiply. The sign is immaterial here. For each of the 65,536 words so selected choose a Kraus path whose restriction to the reachable space is nonzero, possible by trace preservation. On the full specimen it is M_{xy}⊗I_F. In the common reachable coordinates of [Buttons §4](BUTTONS.md#4-why-every-perfect-deployment-contains-the-same-two-banks) its restriction is

    (J_x⊗J_y) ⊗ D_{xy},     D_{xy} ≠ 0.

These restrictions are linearly independent. Take the partial trace against each corresponding normalized grade product to isolate its coefficient times D_{xy}. Thus the M_{xy} are linearly independent, forcing (dim C)²≥65,536. This argument applies to arbitrary controller memory and passive systems of any finite size. Eight actual active qubits suffice by the ideal construction.

**Equality.** When dim C=256 these maps span End(C). The reachable space is therefore invariant under End(C)⊗I_F and has the form C⊗F₀ by the matrix units. In extracted coordinates its restricted active algebra has vector space basis the 65,536 displayed tensors, with each coefficient direction one-dimensional. The identity direction has residual span ℂI because the algebra contains I. For each single-slot axis a it also contains a nonzero path for (I+J_a)/√2 on that slot tensored with a residual map. Its identity component forces that residual map to be scalar. Subtracting the identity component puts J_a itself in the active algebra with identity on the residual. These axes generate the complete two-bank matrix algebra, so equality of dimensions identifies the two algebras.

The statement holds for every proposed physical factorization satisfying the locality premise. If each button acted on one site, different sites would imply commuting channels. The two ideal channels do not commute, so such sites must coincide and the common site costs at least 256 levels. There is no need for a site map to test the causal distinction. For arbitrary multi-site commands this does not identify a microscopic location.

## 2. Exact price for leaving the tested data untouched

Use a different physical hypothesis. A designated pair of 16-level registers D carries the initial Bell data matched to the two extracted Alice factors, in a fixed frame. No pre-stop command touches D. All other degrees that can affect the final readout on Bob's side form a program P. The initial Bell pair on the logical factors is pure, so this program is initially independent of D and its Alice halves. Count every register available at final measurement, including any static correlated partner of the program. The apparatus may run a quantum channel on P on each button and read D and P jointly at stop.

**Exact price.** The smallest possible dimension of P is

    N = 2 × (256 × 348,364,800)²
      = 15,906,640,216,593,530,880,000.

Thus 74 binary memory units are necessary and sufficient even with quantum programs. This is the capacity of the whole program, not a time or energy cost. It is additional to the idle eight qubits. The previous lower bound charges only changing factors and allows arbitrary passive data.

The relevant group is the permutation of **signed stop questions** induced by a command prefix. Its action has exactly this order by [direct Schreier–Sims replay](program_price.py) on the 540 signed detector labels. Independently the [single-bank signed group](SIGNED-DESCENT.md) has a kernel of 256 characters over the [grade action](COMMON.md#2-certificate-of-the-index) of order 348,364,800. The two-button compiler realizes each single-slot action independently and exchange. Every letter belongs to the resulting two-factor group extended by exchange. Its action on the tested labels is faithful since they contain matrix generators. Absolute scalar phases do not enlarge this count.

**Attainment and obstruction to identifying a moving body.** Store the permutation of pullbacks in a classical register initially at identity. Update it by each incoming button. At stop apply the stored permutation to J₆ on the first slot and measure the resulting signed question on the original, untouched data. No advance access to later commands or to the prefix delimiter is used. Every response distribution in the test agrees with the intended implementation. This also explains why (2) in Buttons can hold. The extracted identification of a logical slot can be conditional on the stored permutation. A logical exchange is exact in that common, controlled change of basis.

**Lower bound.** Take two distinct prefix permutations. A signed question on which they differ can be realized by a common future suffix. On fixed D the two induced binary measurements after this suffix must be the corresponding two different sharp measurements. To see this even for a noncanonical decomposition into prefix and suffix, use the pullback identity (2) on the initial support. Equivalently every full script is also tested as an entire prefix ending in the empty suffix at grade 6 in the transported frame. Equality with the corresponding Alice reflection on the Bell pair determines the sharp effect on all of D.

Include that future suffix in one fixed measurement on D⊗P. Two program states for different sharp effects must have orthogonal supports. In a spectral decomposition, each populated vector realizes the same sharp effect because probabilities zero and one at its eigenvectors cannot come from a nontrivial mixture of different values. For such pure programs u,v and joint effect M the sharpness gives

    M(x⊗u)=Ax⊗u,        M(y⊗v)=By⊗v

for projections A,B, by first considering each eigenspace separately. Self-adjointness implies ⟨u,v⟩⟨x,(A−B)y⟩=0 for all x,y. Since A≠B, u and v are orthogonal. Thus the N possible histories need N pairwise orthogonal program supports. The [Lean check](ProgramPrice.lean) verifies the matrix-element cancellation for abstract factorizations of the pairing, the active dimension implication and the numerical widths. This argument uses the established [sharp measurement programming principle](https://arxiv.org/abs/1412.0419).

### A variant counting only changing program levels

If an uncharged passive program partner F may be entangled with a changing program C, the preceding N bound still applies to the joint program. In addition dim C≥√N. Indeed all N program states on CF have the same marginal ω_F. A positive state ρ_CF with that marginal satisfies ρ_CF≤k I_C⊗ω_F for k=dim C by Schmidt decomposition and Cauchy on each pure component. Tracing against its support gives at least 1/k of the trace of I_C⊗ω_F on each of N disjoint supports. Their sum gives N≤k². This gives at least 37 changing qubits in this variant. No attainment statement is made for that lower bound.

## 3. Physical meaning

The extra physical input needed to exclude the fixed-data model above is **some evidence inconsistent with the controller implementation**. A separate bound of fewer than N program dimensions is exact for the size-only exclusion in that model. A trusted intervention on a particular carrier during a run asks another question. For example replacing D by an uncorrelated state immediately before final joint read makes all predicted nontrivial Alice signs independent fair bits in the fixed-data construction. Applying such an intervention requires grounded access to D. A global exchange of all references remains a symmetry. No score can by itself upper bound the capacity of an inaccessible spectator or identify an externally named material owner.
