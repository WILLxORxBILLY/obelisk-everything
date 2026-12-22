# What preservation can force at D

[Interactive viewer](View.html) · [Earlier composition study](../gamma-compose-01a2913b/Report.md) · [Linked witness](../witness-29078/Read.md) · [Run log](verify.log) · [Polar calculation](polar.log)

## Finding

The sender selected by the linked contact rule **cannot** be recovered universally from D4. A stronger result is available. Once the required post-interaction distinction is specified, D4 constrains choices at different inputs jointly. Sometimes a second preparation forces which of two locally available turns must be taken. In the recovered eight-sender system it also forces an exact deficit of 15 if one insists on a single positive primitive turn everywhere with full recovery. Both the obstruction and a repair are computable from the comparison table.

This calculation deliberately removes the leaf and degree selector. It retains the original frame, a common receiver D, a fixed leaf A, the eight possible senders B C E F G H I J, the other connections held fixed and the conditional turn. The family of preparations varies the eight D contacts freely. The original 256 preparations include one with no positive sender among the eight. It is excluded when asking for activity everywhere. This is a finite boundary model with no clock, position or metric. No degree selector is used to compute its sectors, cost or matching. The H–I cycle is retained as an explicit compatibility condition in some example realizations.

## Which question does Obelisk have to preserve?

The [author's D4](../../../ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md) says equal records must give equal required answers. [D6](../../../ArkenOS/qntm-oblsk/obelisk/spec/D6/text.md), [D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md), [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md), [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) separate the turn, the admitted continuation, the trace and the state. The supplied whole-computer synthesis, pp. 4 and 8, distinguishes an execution law and target from the reversible congruence result. The supplied language transcript, pp. 47–49 and 151–158, contains both the live-configuration proposal and an explicit warning against inferring a firing law. I used the actual [zero-record theorem](../fundamental-9d56c052/lean/UnifiedDots.lean#L288) and the actual [dictionary implementation](../fundamental-9d56c052/rust/src/engine.rs). A bijection for each fixed action does not imply a bijection for a state-dependent choice whose label is then unavailable.

There are two questions here.

1. Which turns can be queried as continuations of the current state? For the free-turn test all eight names are available. A silent turn is an identity when used as a comparison experiment.
2. After one chosen positive turn whose label is forgotten, can the previous preparation's full continuation answers be recovered? This second question is an **additional target**. The original witness only needs specified future answers, and merges histories. Its transient cannot coexist with a perpetual permutation of the same finite state set. In particular its F and I transitions both land at row 997.

Let M be the fixed comparison matrix with rows encoded in the order above, low bit first.

    76  84  59  181  110  156  147  104

The rows come from [Relay.lean](../witness-29078/Relay.lean#L17) by removing A and D. They define an invertible alternating binary form B. Represent the vector of D contacts r as Mx. This is an invertible relabelling. The eight updates in [Field.obl](Field.obl) then read

    T_i x = x + r_i e_i,     r_i = B(e_i,x).

No successful motion has been inserted by a table. The original compiler computed all 2,048 transition entries. [language.py](language.py) checked each entry. For adjacent i,j, the XOR of the j answer before and after testing i is the i answer. Consequently if two preparations agree on all continuations of a single fixed contact probe, they agree on all continuations of its neighbors' probes. Connectivity propagates this to all eight. Invertibility recovers x. Both the compiler and [Core](native/field.receipt.json) return 256 classes for the B probe. Core checks the same for each of the other seven. Under this target D4 requires an injective overall choice on every preparation being preserved. If only the conserved quadratic answer below matters, two classes suffice. Full recovery is not an axiom of the model.

## A quadratic form obtained from active edges

For support coordinates x write

    c(x) = XOR over i<j of M_ij x_i x_j
    q(x) = c(x) XOR parity(x).

The polarization of both forms is B. The difference of c across an i toggle is exactly r_i, since the diagonal vanishes. Thus every positive primitive turn flips c, preserves q and flips support parity. In fact q is the unique refinement of B vanishing at zero and invariant under every basis turn. A refinement differs from c by a linear form, and each basis coefficient must be one because each generator can act positively. No geometric chart enters the derivation.

| q | c=0 | c=1 | Nonzero total |
|---|---:|---:|---:|
| 0 excluding the origin | 63 | 56 | 119 |
| 1 | 72 | 64 | 136 |
| Both | 135 | 120 | 255 |

Enumeration gives precisely the origin and these two nonzero orbits. If one also closes the sender set under conjugating turns, the 8 directions generate 24, then 78, then 136 directions, exactly the q=1 vectors. At a representative of each orbit the turns fixing it already act transitively on its 64 or 72 positive generated directions respectively. Conjugation transports this to every representative. Hence an equivariant unique choice cannot exist with only this unmarked quadratic structure. Keeping the eight original named directions is extra structure. The count and transitivity checks are in [certify.py](certify.py), extending the comparison-only distinction in [Enact.lean](../Otherness-Actuality/Enact.lean).

### The link to open-probs

The [dual polar construction](../../../open-probs/conceptual-proof-dual-polar-space-structure/POST.md) begins with a split rank-eight quadratic space. Here c produces exactly its input. [polar.py](polar.py) finds a hyperbolic basis with pairs of binary masks (1,4), (3,14), (33,61), (122,190). The example basis is chosen by enumeration. In that basis c is the XOR of four products of paired coordinates. All 256 reconstructions and evaluations agree. The 135 nonzero zeros of c give 1,575 distinct totally singular lines of the form {x,y,x+y}, 35 through each point. The invariant q instead equals c plus B(x,153). It has 119 nonzero zeros. [Polar.obl](Polar.obl) refutes recovery in both directions between c and q as single static readings. The split incidence is a result of this preparation and choice of primitive generators. It does not supply an octonion product or a unique ruling.

[Four.obl](Four.obl) realizes c using four change operations and linear comparison inputs. This is minimal in a Boolean circuit with free affine operations and binary AND as change. For a circuit with k products, restrict the input successively so all earlier products have become affine. At each next gate either it is already affine or one nonconstant affine factor can be set to zero, costing at most one dimension. The output becomes affine on a flat of dimension at least 8−k. Polarization then makes its direction totally isotropic. Nondegeneracy bounds that dimension by four. Thus k≥4. This is a proof for this gate model, not the total cost of the chosen selector. The reference comparison in Polar.obl contains additional checking operations.

The [quadratic work](../../../open-probs/quadratic-easy-coefficients-conjecture/POST.md) motivates a signed imbalance calculation. No rotation symmetry is required here. In even dimension 2m with nonsingular alternating polar form, set S equal to the sum of (−1)^c over all x. Square it, set the second argument to x+z, and sum the character (−1)^B(x,z) over x. Only z=0 survives, so S²=2^(2m). Removing the inactive origin leaves imbalance |S−1|. Here S=16. This gives an obstruction in any such dimension. Attainment of that lower bound was checked for the present graph.

## The exact selector obstruction

Let P and Q be the two color classes on active inputs, with 135 and 120 members. Every primitive move crosses the cut. An overall function has image size at most 120+120=240. A matching in each direction attains 240. Equivalently at most 240 inputs can be assigned distinct immediate outputs with those moves. The deficit is 15 inputs beyond the available distinct outputs, not 15 bits.

For arbitrary candidate moves, full recoverability on a finite domain is equivalent to assigning a distinct allowed destination to each input. This is the bipartite matching problem on input and output copies of the state set. An edge is forced precisely when a full assignment exists and removing the edge destroys all full assignments. For minimum-cost assignments use the same test at the optimum. In [solve.py](solve.py) dual labels certify cost. Any optimal assignment uses tight edges because the nonnegative slacks sum to zero. An unused tight edge is attainable exactly when it lies on an alternating cycle with the attained matching. This gives the [complete support](support.json) without a choice of tie-break affecting necessity.

### Repair by composition

At least 15 images from P must stay in P under a permutation. A comparable pair i,j gives T_(i+j)=T_i T_j T_i by conjugation. When active, exactly two of the three primitive tests change anything. The resulting turn preserves c and q. All 16 linked pairs work individually as the sole additional direction. Each admits a permutation with exactly seven composite uses in q=0 and eight in q=1, even with the linked four-cycle retained. The [plans](plans.json) and [Select.obl](Select.obl) give explicit witnesses. These count composite choices, not change gates. Treating two positive sends as one externally resolved interaction changes the observable boundary. Intermediate states are not assumed invisible to an arbitrary observer.

### The compulsory case

Write only the varying D contacts, suppressing AD. With E+G as the one composite choice, at F only F can act. At BH only B and H can act. H sends BH to BEFGHJ, exactly the result of F acting on F. B sends BH to BEFHI. D4 therefore forces B. The witness is a competing **input**, with no second copy present in the execution. [Dispute.obl](Dispute.obl) and its [certificate](Dispute.lean) distinguish the two proposed updates by the resulting G contact.

Even when all 16 composite options are available, at the optimum no member of the smaller side can move within that side. F and BH are both on that smaller side. Hence the same argument still applies. Eight inputs have forced destinations at that optimum. At the original CFG input, [C](native/firstC.json), [F](native/firstF.json) and [G](native/firstG.json) each extend to a minimum permutation with the same E+G option. At the later CFGHIJ input both [H](native/thirdH.json) and [I](native/thirdI.json) do. The global losslessness condition cannot recover the linked degree law. The alternative witnesses here are not constrained to enact its whole history.

### Repair without a composite step

For a reversible extended system containing all original preparations and projecting every step to one positive original turn, the projected color still flips. A permutation requires equal numbers on each side, so at least 15 extra live configurations are necessary. Add W, touching C and optionally D. A C send toggles WD under the very same wiring rule. All other permitted senders leave WD alone. W is a participant in the incidence structure, outside this experiment's fixed sender menu.

[Lift.obl](Lift.obl) evaluates a solution on 255 original and 15 additional preparations using present contacts only. [Lift.lean](Lift.lean) checks every row's positivity, update and the bitsets establishing a permutation. [Core](native/live.receipt.json) decodes all predecessors and finds a collision after deleting WD. Specifically profiles 4 and 7 give written masks 367 and 111, which agree once bit 256 is removed. This achieves the lower bound. The chosen example uses 15 two-step returns involving the added states. It preserves the H–I cycle and makes no claim of irreversible progress. WD XOR the C coefficient of x is invariant, so this construction adds a second possible live realization at selected profiles. It does not create arbitrary historical information.

Python chooses a feasible matching and compiles its truth function into Boolean polynomials. The .obl programs evaluate those polynomials. A unique autonomous derivation of that matching has not been established. [Bound.lean](Bound.lean) proves the general counting and collision lemmas. The enumeration and matching searches are executable checks.

## Why the same turn gives a half or a quarter

For two positively comparing named actors i and j, use the two current D answers (r_i,r_j). The i turn exchanges 10 and 11. The j turn exchanges 11 and 01. The 00 case is fixed. Each active connected component of these two turns is a three-element set. Both toggles cancel on immediate repetition, and one endpoint can move only along its incident edge. This description follows from the comparison equation before introducing any scalar lift.

On rational-valued functions let P identify the two i-active configurations, giving them a common value and vanishing elsewhere. Require additivity, invariance under swapping those two inputs and preservation of constant values on the pair. The only possible common value is their average. Indeed f(a,b)+f(b,a)=f(a+b,a+b)=a+b. Write E for the indicator projection on simultaneous positive contact 11. Write Q for the corresponding average on the j-active pair. Then

    P(a,b,c) = ((a+b)/2,(a+b)/2,0)
    E(a,b,c) = (0,b,0)
    Q(a,b,c) = (0,(b+c)/2,(b+c)/2)

    P E P = P/2,     E P E = E/2,     P Q P = P/4.

The distinction between testing contact and projecting onto a second orbit is decisive. Weighting the first coordinate alone also defines an idempotent onto constants on the pair, yet it gives P E P = 0. Thus the exchange requirement matters. The factor 1/2 lives in the rational lift. It cannot be formed by division in the binary profile algebra. [Compression.lean](Compression.lean) proves the averaging lemma and the identities after clearing denominators, including both relative signs. [compression.py](compression.py) checks them over 32 ordered adjacent pairs, four sign choices and 256 basis inputs using the original interpreter's transitions. Neither identity selects an exchange sign.

The [twisted gauging study](../../../open-probs/character-weighted-projector-identity-under-twisted-gauging/POST.md) makes the orientation and normalization of a sector test explicit. The [KW study](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/POST.md) separates a local commuting projection from a more general enlarged-space realization. The [fermionic work](../../../open-probs/fermionic-gaussian-genuine-multi-entropy-n2-vanishing/POST.md) makes the lifted sign structure consequential. Here those distinctions lead to controls. None of their physical assumptions is imported. The two identities cannot on their own identify an Ising category, particle statistics, or a physical metric. The earlier [half study](../gamma-half-01a2913b/Report.md) operated on a different carrier.

There is also a direct linear obstruction. A square unitary with nonzero entries confined to active primitive edges would have to map a 135-dimensional coordinate subspace isometrically into 120 dimensions. No choice of phases repairs that. In any unitary extension on the same 255 states allowing additional edges, at least 15 units of squared entry mass must remain inside the larger side, by the column norms and the 120 available row norms. The minimum permutation attains equality. This counts squared entries over a whole matrix, not the probability for one preparation.

## Reproduction

Run `bash verify.sh` in this directory with the adjacent studies and cached Lean toolchain present. The original dictionary compiler is used throughout. The four independent proof files are Bound.lean, Compression.lean, Lift.lean and the generated Dispute.lean. The programs Field, Polar, Four, Lift and Select were executed, with separate Python checks against their outputs. Only Dispute used the dictionary's Lean certificate emitter. The frozen repositories are read-only. The viewer was tested with a DOM test double.

Source scope covers the two supplied PDFs, the linked witness and earlier Γ work, and a survey of all 19 open-probs POST files with the targeted connections above. This is no independent audit of those projects' paper claims or every local Lean file. The generated matching witnesses and linear projection calculations are internal results on the stated models.
