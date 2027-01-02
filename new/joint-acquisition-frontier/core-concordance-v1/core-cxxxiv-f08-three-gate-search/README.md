# Core CXXXIV — close original F08: three ANDs, not four

## Result and precise scope

The previously open test explicitly named in [the Dec 20 research strategy](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/obelisk-reductions-20261220/strategy.md) is settled **exactly**. On the union
`S=(F2^6 × {0}) ∪ ({0} × F2^5)`, 95 allowed records can be encoded injectively using seven binary outputs with exactly THREE AND gates, of nonlinear depth two. This is the unrestricted common encoder requested by [F08](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/programs/F08.md), not an encoder constrained to emit five paired XORs.

The result extends to all a≥6, b≥5 (a≥b) with four-bit saving m=a+b−4. It also extends when the two spaces share a common c-dimensional subspace, with c extra input/output linear coordinates: choose a common basis and split off the common coordinates; restrict those coordinates to zero for the converse. The extra output coordinates are retained exactly. It is an exact multiplicative-complexity result on the partial domain, not a time or P/NP separation, and not a claim about free acquisition, decoding or coherent physical synthesis.

## Constructive witness

All arithmetic is over F2. Let u=(u1,...,u6), v=(v1,...,v5). On S at least one entire block vanishes. Use four free comparisons (u_i+v_i, i=1..4) and these three paid products:

    g1=(u4+u6+v4)(u1+u4+v1+v3+1)
    g2=(u2+u4+u5+u6+v4+1)(u1+u4+v4+g1)
    g3=(u1+u2+u4+v4+v5)(u1+u3+u4+u5+v1+v4+v5+g1)

The last three outputs are:

    f1=g1+u1+u2+u3+u4+u5+v2+v5
    f2=g2+u1+u2+u4+u5+u6+v1
    f3=g3+u2+u3+u6+v2+v5+1

The two last ANDs run in parallel after g1. The affine constant merely translates the image; it is not an extra paid operation. The first four outputs identify the common comparison address z. The table below exhausts the 16 possible addresses; the three-bit flag is written as f1+2f2+4f3. At z=0 the only common flag (4) is the common origin. Every row has four distinct A flags and two distinct B flags. All other rows have disjoint flags. Thus each side is individually injective and only their common origin has equal images.

0000 A=[2, 3, 4, 7] B=[4, 5]
0001 A=[0, 1, 4, 5] B=[3, 6]
0010 A=[2, 3, 4, 7] B=[0, 1]
0011 A=[0, 1, 4, 5] B=[3, 6]
0100 A=[1, 2, 6, 7] B=[4, 5]
0101 A=[0, 1, 4, 5] B=[3, 6]
0110 A=[2, 3, 5, 6] B=[0, 1]
0111 A=[0, 1, 4, 5] B=[3, 6]
1000 A=[2, 3, 6, 7] B=[0, 5]
1001 A=[1, 2, 4, 5] B=[3, 6]
1010 A=[2, 3, 6, 7] B=[0, 5]
1011 A=[1, 2, 4, 5] B=[3, 6]
1100 A=[2, 3, 6, 7] B=[0, 1]
1101 A=[0, 1, 4, 7] B=[2, 3]
1110 A=[2, 3, 6, 7] B=[4, 5]
1111 A=[0, 3, 4, 5] B=[6, 7]

## Converse

The [original gate-cost proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/gates.md) gives a universal bound, reproduced here. For an injective common m-output encoder F with k positive paid ANDs, form the cross-collision polynomial
`D(u,v)=∏_{i=1}^m(1+F_i(u,0)+F_i(0,v))`.
On the Boolean domain this is precisely the indicator of the origin, so its unique multilinear polynomial has degree a+b. Initially treat each gate's side evaluations as formal Boolean variables. The factors see the last gate only through its XOR across sides, so reduce repeated powers of that XOR first. Substitution for it increases degree by at most one; eliminate remaining gate evaluations backwards, two copies per gate, each increasing degree by at most one after Boolean power reduction. Hence a+b≤m+2k−1. Saving four bits requires k≥3. A circuit with no AND is affine and cannot compress because S−S spans and in fact equals the full vector space.

For a single parallel AND layer every gate difference is already quadratic and occurs at most once per reduced term in the collision product; degree≤m+k. Thus no three-gate depth-one circuit can achieve a saving of four. The displayed circuit reaches both optimal gate count and optimal nonlinear depth among three-gate encoders. For balanced a=b=5 at minimum width six, the old parity theorem still forces four gates; there is no contradiction. For a≥6,b≥5 append unused coordinates unchanged to the witness. A fixed common intersection splits as an independent linear coordinate block and the same proof follows by restriction.

## How the construction was forced by collision repair

The original difference-space obstruction is the starting point. Retain only four free comparison directions, then search the residual forbidden equalities on the 16 fibres instead of stipulating all five paired XORs. Each candidate is a common XOR/AND straight-line circuit; score counts colliding unordered pairs within the same comparison fibre (including intrablock collisions and cross-block collisions, excluding the duplicated origin). The C++ search changes affine masks and accepts local repairs with annealing; it is heuristic discovery, not a complexity upper bound on synthesis. It reaches score zero at seed 5461, restart 11, iteration 16157. Exact independent replay proves the witness, so no inference depends on search quality or randomness. The restricted search uses rank-four linear address and three independent gate outputs; the universal converse is unrestricted.

`replay.py` directly evaluates all 95 records, all 2,048 cross pairs, and the 11-variable degree certificate. The native arithmetic here is XOR and paid product, the same Boolean resource model as historic F08; this is not a new native .obl/Rust or Lean execution. `search.cpp` and `search.log` preserve discovery. Run `python replay.py` for verification and optionally compile search.cpp with a C++ compiler.

## Correspondence and priority

F08 is an actual historical unresolved resource question, now closed with an explicit small circuit. The result joins the bit-width and multiplicative-cost components of the critical binary exponent/continuation theory; the dimension lower bound alone cannot give this bill. The earlier five-paired-XOR restriction required four ANDs for the single flag; allowing a nonlinear change in representation saves one product without changing the minimum seven-bit width. It is a concrete algorithmic reason to jointly optimize the free comparison chart and nonlinear repairs.

Prior art: [Find and Boyar, Multiplicative Complexity of Vector Valued Boolean Functions](https://arxiv.org/abs/1407.6169) establishes the standard circuit model and general bounds. A targeted search did not establish an equivalent solution to the specific partial-domain benchmark; external priority remains unverified. Next investigate exact composition of these small gadgets and whether large dimensional savings can attain the historic degree lower bound. This theorem does not establish universal computational advantage.
