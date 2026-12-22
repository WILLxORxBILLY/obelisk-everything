# HC₄ · one bit on two sets of inputs

**Result.** The two historical nine-product near misses share their first eight products. Even given all eight for free, the remaining computation of directed Hamiltonian **parity** needs at least six more products. The same is true with both alternative ninth products simultaneously available. On the 258 inputs below the incremental cost is exactly six. Thus any implementation retaining the common ordered prefix costs at least 14. Retaining all nine of either candidate costs at least 15. This is a restriction on implementations. The unrestricted interval remains 9–14.

## Where the scalar bridge already lives

* [PanelCost.one](../../obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L128) and [threshold](../../obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L107) identify the entropy game with decision cost at width one. Each encoder must separate all opposite-label pairs. Its counterexample pair can depend on the encoder. A free decoder of one bit gives at most a complement for a nonconstant target.
* [split_last](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/Recursive.lean#L139), [collapse and one_iff](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/Recursive.lean#L318) give the shared prefix. For a non-affine scalar target f, if A is the raw affine bank, then
     
      C(f) = 1 + min { C_joint(a,b,c) | f = c XOR ab }.

  The upper bound appends one product. In a shortest circuit the last product has output coefficient one. Its two operands and the remaining affine readout are jointly available immediately before it. This gives the reverse inequality. A scalar obligation is a minimum over all admissible shared triples. Requiring an independently selected vector of outputs can overcharge.
* More explicitly, for any prefix with affine span B, one more gate suffices iff some a in B makes both restrictions f|a=0 and f|a=1 affine readings from B on their respective domains. If those readings are c₀,c₁, output c₀ XOR a(c₀ XOR c₁). Conversely c XOR ab restricts to c and c XOR b. [lastDual](Rec.lean#L371) quantifies over every such control.
* [HC₄ noSevenTwo](../multi-cut-complexity/hc4-kernel-and-scaling/HC4Nine.lean#L1491) already excludes seven products followed by an arbitrary decoder of two readings. [Cycle 2](../completeness-pnp-cycle2/p3b-hc4-tri4/HC4Cycle2.lean) makes one output impose all Walsh layer equations on the same circuit. [Cycle 7](../pnp-cycle7/GovernorMod8AndCollisionReuse.lean#L1115) eliminates an input-dependent gate in the conjunction model. The descent below allows an arbitrary bank subject to a joint observation condition.
* The [full chain study](../multi-cut-complexity/full-chain/REPORT.md#L76) warns that recovering a gradient simultaneously and deciding one bit have different prices. The [December correction](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/CORRECTION.md) shows why invariant quadratic intermediates must remain available. This calculation retains all earlier wires, including nonlinear ones.

## The witness

Index the twelve directed edges in [the established order](../../obelisk-frontier/lanes/hcfour/hc4_14.json), starting at zero. Edge 1 is 0→2. Use [the six original masks](../multi-cut-complexity/hc4-kernel-and-scaling/HC4Nine.lean#L849). Consider the 256-point affine set

    x₇=x₃=x₁₀=0,   x₂=1+x₉.

Write t=x₁ and z=(x₀,x₄,x₅,x₆,x₈,x₉,x₁₁). Addition is XOR. On this set only masks 785 and 2145 survive, giving

    H(z,t)=g(z)=x₀(x₄x₈x₉ + x₅x₆x₁₁).

For the two [nine-gate candidates](../multi-cut-complexity/hc4-kernel-and-scaling/gauss.json), all eight common products vanish here. Their ninth products restrict to x₈+x₁₁ and zero. Outside, take masks 1288 and 1290. These differ only in t. All ten supplied products agree on this pair. H changes from 0 to 1. On the affine set, flipping t has exactly the same effect on every supplied wire as moving from 1288 to 1290, and a different effect on the target.

## Why the extra crossing is forced

On the seven independent coordinates, g has 14 ones. Its sign sum is 128−28=100. Any affine reading has sign sum 0 or ±128. With s paid products, 128 divides 2^s times the sign sum of any affine output. To see this eliminate the last product by expanding the signed output:

    2χ(c+ab) = χ(c)+χ(c+a)+χ(c+b)−χ(c+a+b),    χ(u)=(-1)^u.

Each term uses only earlier products, regardless of fan-out. Since 100 is divisible by four but not eight, at least five products are needed on z.

Now consider any continuation of the supplied bank. A first product must occur whose operand separates 1288 from 1290. Otherwise all products are insensitive to the pair and invariant under t on the affine set. An affine readout then has the same flip in both places, impossible for H.

Before that first product every intermediate is independent of t on the affine set. The separating operand there is t+b(z), with b already available. Choose t=b(z). This choice leaves g unchanged and makes that product zero. All earlier gates can be evaluated at t=0. Every later gate can reuse b for t and zero for the killed gate. Thus an s-product continuation gives an (s−1)-or-cheaper implementation of g. Consequently s≥6. The argument still works for arbitrary supplied readings affine on the set with the same t slope as their difference on the outside pair.

**Tight local construction.** Form the two triples with four products. Multiply their XOR by x₀. Add x₁x₃. The last term is zero on the entire affine set and gives precisely the needed difference outside. [Kernel request](six.json) · [output](six.result.json).

## Audits

[Native driver](native.py) uses the original binary with a pinned digest, in 16 batches replayed against their receipts. It evaluates the six-term target directly, both historical nine-gate proposals, and the [14-gate witness](../../obelisk-frontier/lanes/hcfour/HC4Fourteen.lean#L114). [Receipts](receipts.log) · [checks](cert.log). Respectively 1,896, 1,608 and 0 truth-table differences. Both near misses agree at every Walsh frequency modulo 64 and fail at 1,636 modulo 128. [Certificate driver](cert.py) checks every prefix value used above, all 256 affine characters of the seven coordinates and the native recovery test. With x₁ withheld and all supplied products retained, the minimum extra probe count rises from zero to one on adding the pair. That probe count alone does not establish a gate lower bound.

A separate eight-point parity witness in [cert.log](cert.log) annihilates the constant, every wire in the union bank, and every pairwise product of those wires while detecting H. By bilinearity it excludes every final control and every partner at once. The six-product argument is stronger.

Reproduce the finite checks here with `python3.12 native.py` then `python3.12 cert.py`. The search files bank.py, restrict.py, flat.py and shared.py record exploratory methods. The proof needs only the displayed set and pair.

## A simultaneous condition on every unrestricted scalar circuit

Let D be the 258 inputs above and A_D the restrictions of raw affine functions. A_D has dimension ten. On the 256 points it consists of nine affine degrees of freedom, and x₃ permits an independent common offset on the added pair. Its outside difference must equal the slope in t. All supplied historical products together contribute **zero** extra dimensions on D. The fourteen-product circuit contributes thirteen. See [the direct rank check](cert.log).

For any scalar circuit computing H, let W_D span the raw affine functions and all its product wires on D. Then dim(W_D/A_D)≥6. Otherwise process the circuit in order on D. When a product lies in the current span, replace it with the corresponding affine combination of earlier wires. Every paid product retained raises dimension by one. This would build H on D with fewer than the six required products. The product wires need not be consecutive. In particular any nine-gate solution has at most three independent gate combinations modulo global affine functions lost on restriction to D, assuming all nine are independent globally as follows from noEight.

The same bound works on any coordinate eight-cube with H independent of a free coordinate t, weight 4 modulo 8, and any outside pair along t on which H changes. On the seven-cube the weight is 2 modulo 4, so the sign sum is 4 modulo 8. The same division and elimination steps apply. [Family search](family.py) found 588 cube-and-direction choices and 263,424 tests after including the outside pairs. The [histogram](family.log) counts tests with multiplicity by construction. In 1,536 cases even the union of the two nine-gate banks has relative rank five, below six. The valid fourteen-gate circuit has minimum seven on this coordinate family. The displayed affine set uses a non-coordinate equation and is separate.

One implementation must satisfy every one of these rank constraints. They cannot be added across cuts. The proof charges each independent product once within a restriction and leaves its uses free.

For any given prefix of k products whose relative rank on D is r, a continuation costs at least max(0,6−r) and total cost is at least k+max(0,6−r). Take the maximum over D. For the common eight r=0, so changing just the tail cannot yield thirteen. A thirteen-product circuit must spend at least one of its first eight products outside the restricted affine space in every admissible ordering.

## Formal status

[Rec.lean](Rec.lean) is an unchanged local copy of the December recursion. [Descent.lean](Descent.lean) proves the aligned observation elimination and the six-crossing implication in that Build model. [Price.lean](Price.lean) proves signed divisibility for the same recursion. [Descent axioms](descent.log) · [Price axioms and linter warnings](price.log) · [original recursion audit](rec.log). Reproduce with `bash base.sh` and `bash check.sh` using the existing local toolchain and dependency paths. The specific HC₄ values, alignment, local truth table, character sums and ranks were checked computationally. The Lean theorem accepts these as hypotheses. The family extension and dimension argument are written proofs.
