# Two ports around an unknown binary advance

[Native derivation](native.py) · [Issued table](data/schedule.json) · [Leaks](EXCLUSION.md) · [Transfer](TRANSFER.md) · [Between cuts](TIME.md)

## The theorem

Let p be the acceptance probability of the one terminal test below and F the joint three-slot fidelity to the permitted operations. At the same fixed apparatus with private settings,

    F ≤ p ≤ F + (7/8)(1−F).

Both bounds are attained for every F. Eight paired axis choices are necessary and sufficient for any strict gap in the original single-positive-axis menu with grade masks. The minimax false pass at F=0 is 7/8. This counts settings of the grade-changing turns. The masks are separately paid random operations. The proof works on a single 16-level wire and the entire n-terminal encoded port of dimension D=16ⁿ for odd n≥3 with arbitrary complex apparatus memory.

## Native search before synthesis

Use [the December register](../native/README.md), [algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190) and [the two charts](../reference/READER.md). Supply eight reciprocal self-silent rows with their ordered signed refinement. Charge witnesses permit positive production. Comparison B, XOR and F18 turn tᵢx=x+B(i,x)i act on profiles. Real signed words Jₓ and Rᵢ=(I+Jᵢ)/√2 are a separate representation. No new native words are used.

1. Enumerate the 256 offsets in each chart. [Original occurrence](data/occurrence.obl) is identical to the [peer source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06033b58de07ffcb795ec04b4839f4b693fdc947/new/quaternionic-descent/occurrence.obl). The [E](data/SourceE.obl) and [U](data/SourceU.obl) specimens regenerate the actors, including h=produce(1,2), then issue each original turn at every offset. The search uses their returned transition tables. The exterior question is whether the offset is zero. Each deleted axis has a nonzero offset hitting only that axis. The shared 88 charged actors cover all grades by pair sums.
2. At the middle a multiple of A=J₉₆ is legal. The local score sees the coset modulo a=96. The zero coset leaves cleanliness free on 0 and 96. [FutureE](data/FutureE.obl) and [FutureU](data/FutureU.obl) refute coverage and one-step reuse of the coset. Compilation returns 256 classes. Any actor hitting a separates x from x+a at the next query. All eight comparisons restore reuse.
3. On composing two cuts the hit bits have four cases. Their displacement modulo a is 0,j,i,i+j. The native [Wire](data/Wire.obl) search proposes every cover before selecting a coupling. The 54 surviving edges exclude equal axes and pairs summing to 96. Host enumeration returns 10,860 perfect matchings. In order 1,2,4,8,16,32,64,128 the first partner list is **2,1,8,4,32,16,128,64**. Equal axes would let equal offsets cancel for every test.
4. For all 65,535 nonzero pairs of exterior offsets per chart the highest agreement counts over middle cosets are 1 through 7 with multiplicities 4,176, 37,350, 16,296, 5,925, 1,512, 252 and 24. [Logs](logs/native.log) include the witnesses. This is a finite table calculation at n=1. The tensor proof follows.

## Supplied experiment

In physical order use

    one Bell half → V → C → N → D′ → W → terminal Bell measurement.

The other half stays isolated. Apparatus isometries V,N,W include hidden memory, discarded systems and a purified initial memory ξ. V can store the input elsewhere. N and W have access to all retained memory. The referee intervenes at the named physical ports with no setting signal elsewhere. Every attempt counts. A device controlling where the intervention actually lands violates this premise.

Choose uniform i among the eight axes and its partner j. On all wires in parallel issue

    C = Rᵢ^⊗n J_z,              D′ = J_w Rⱼ^⊗n.

Here J_z and J_w are full tensor grades with independent uniform offsets per wire and cut. The masked order matters. Score the normalized Bell vectors of D′C and D′LC, where L=A^⊗n. Accept their span. They are orthogonal since L is traceless. The Bell preparation and frame-aligned read are paid. Every audit pulse and Bell vector can be real, but these controls resolve absolute axes beyond the invariant Gram menu.

Expand each slot in the full product word basis with normalized matrix trace on the system and memory coefficients Vₓ, N_b, Wₗ. In each slot the coefficient adjoint-products sum to identity by partial trace of the isometry equation. Thus

    m(x,b,l) = ‖Wₗ N_b Vₓ ξ‖²

sums to one. Write ā=(96,…,96). F sums m on x=l=0 and b in {0,ā}. Equivalently use fresh Bell inputs and require the two outer Bell identities and middle Bell plane, keeping the apparatus memory. No classical path ontology is assumed.

## Proof

For one path the terminal grade in the compared frame is the product of (D′† Jₗ D′), J_b and (C Jₓ C†), by cyclicity of system trace. Exterior grades become tⱼl and tᵢx componentwise. Mask signs are the characters (−1)^{B(w,l)+B(z,x)}. Orthogonality kills all cross terms with different exterior labels. At fixed exterior labels and one particular terminal answer at most one b contributes. Hence

    p = Σ m(x,b,l) Prᵢ[tᵢx + b + tⱼl ∈ {0,ā}].

Good triples always pass. A bad middle alone always fails. Otherwise take a wire with a nonzero exterior pair. The sum of its two hit increments must equal the same coset of x+b+l on every passing row. For the zero coset both hit bits must vanish by the native cover. This fails at least once. For any nonzero required coset, if represented by one axis it can occur on at most four rows, because only 32 and 64 coincide modulo 96 and each axis occurs once on either side. A two-axis coset can also occur in at most four rows by exchanging 32 and 64 or reversing order. Equivalently use the exact modal counts. A global pass requires this local condition, even though just two global grades are accepted. Thus the upper bound follows.

For equality insert on one wire a Jₓ hitting just one left axis k in V and undo it in N. It passes except at k, where the residual grade is k on that wire. This gives F=0 and p=7/8. For the lower endpoint use a fixed bad middle grade. Orthogonal memory flags mixing with the ideal give both bounds for every F. Under any distribution one left axis occurs with probability at most 1/8. Its single-hit offset proves minimax optimality, and an omitted axis would permit certain false pass. The argument also works on the right. A grade mask alone contributes only a sign.

## What perfect acceptance buys

For F=1 the ingress is identity tensored with v=V₀ξ. The middle on that memory is exactly

    P₊⊗n₊ + P₋⊗n₋,       P±=(I±L)/2,     n±=(N₀±N_ā)v.

Both n± are unit. Delivery is identity on data tensored with an isometry on their span. This follows by setting the nonnegative losses to zero and using the slot isometry equations. The conclusion holds with arbitrary reference correlations. The middle still includes orthogonal energy records. [The Gram test](TRANSFER.md) closes this remaining question under explicit conditions.

The schedule costs 16n private mask bits, three axis bits and 2n original positive pulses. Each local mask takes at most four positive pulses by squaring two charged quarters, excluding production. The tables take linear online work in n. Bell resources, intervention placement, calibration and actual occurrence are supplied.

[Port](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d96c31bda30dc12fbce4328bb38032c8967cdc1/new/quaternionic-descent/PORT.md) locates one port with eight positives and a known target. [Continuity](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06033b58de07ffcb795ec04b4839f4b693fdc947/new/quaternionic-descent/CONTINUITY.md) and [Bracket](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06033b58de07ffcb795ec04b4839f4b693fdc947/new/quaternionic-descent/BRACKET.md) randomize independent gaps for specified unitary sequences. Here the coupling is synchronized and the target is an unknown two-dimensional plane. Twirling and trace orthogonality are established tools. The [unmasked one-port result](port/README.md) has a different menu.
