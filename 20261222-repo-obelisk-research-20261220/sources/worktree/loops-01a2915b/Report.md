# Which sign is lost when the ports close?

[Interactive braid and operator](explorer.html) · [Link laboratory](explorer.html#cycle) · [All-strand theorem](Wilson.md) · [Verification](Evidence.md)

There are two independent failures of recovery. The first identifies a pair wound twice with a commutator of overlapping pairs. The second identifies the empty braid with a nested commutator. Each failure costs exactly one extra binary coordinate in the problem below. The second coordinate is invisible even if we keep every signed Ising sublink and allow every pure continuation.

| Marked word | Integer pair windings (12,23) | Full Ising sign | Sign after deleting 3 | Image in E | t | v | New operator trace / 4 |
|---|---:|---:|---:|---|---:|---:|---:|
| empty | 0,0 | + | + | 1 | 0 | 0 | +1 |
| F² | 2,0 | − | − | F² | 0 | 0 | 0 |
| L = [C,F] | 0,0 | − | + | F² | 1 | 1 | 0 |
| [C,L] | 0,0 | + | + | 1 | 0 | 1 | −1 |

Here F is the marked positive double crossing of ports 1 and 2, C the analogous operation on 2 and 3. Brackets mean xyx⁻¹y⁻¹. Products are read left to right. Identifying their **quotient images** with field exchange and conjugation is an explicit representation choice. In particular the 12 winding is not itself an identification of particles. The last column uses a constructed representation, different from the Ising trace. The table shows why both interventions matter.

## The exact question

Use the [Obelisk recovery criterion](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean). An allowed state is a finite group G with a surjection π to the official E. The two requirements are

1. Lift a to a closed Wilson charge using the pulled-back b action.
2. Remove the relative obstruction represented by (b ∪ r on H, 0 on J) after pulling back to the **full preimages** of the two ray stabilisers. Thus some common scalar 2-cocycle must restrict to that pair up to separate coboundaries. The branch circle factor stays unchanged.

**The least possible order is 64.** The lower bound runs over all such groups. The construction uses only the current coordinates and an incoming loop. There is no global update counter, metric, averaging convention or hidden path list. A chosen order of ports, orientation, endpoint identification and the supply of a new measurement are experimental data.

These are the degree-one and branch-circle tests of [WilsonLift.lean](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/WilsonLift.lean#L6) and [OPEN item 85](/Users/will/Developer/obelisk-v7/OPEN.md#L3316). E itself still fails them. We change the boundary record. This theorem concerns the stated representative of ε₃ and the specified pullback. It makes no assertion of a new absolute lift on E or of a physical SymTFT implementation.

### 16 to 32 · Why the missing bit is forced

Write the official E as F^I C^j with I,j mod 4 and CFC⁻¹ = F⁻¹. Set a = I mod 2, b = j mod 2, r = ⌊I/2⌋, H = ker a, J = ker(a+b). The Wilson labels are 1,f,m,e encoded as 0,1,2,3. Conjugation swaps m and e and fixes f. Hence a lift q=2a+η has to obey

    η(gh) = η(g) + η(h) + b(g)a(h)              over F₂.

On E this is impossible by the kernel theorem a_no_lift. On any surjective repair the map g ↦ (πg,ηg) is a homomorphism to the order-32 extension with this multiplication. If η vanished on the kernel it would descend. Thus the image contains both bits over each element and **32 divides |G|**. Equality forces that exact extension over E.

Useful coordinates on it are i,j mod 4 and t mod 2, where I=i+2t mod 4 and η=t. Write s=⌊i/2⌋, u=⌊j/2⌋, so r=s+t. The product adds i and j separately and adds b(g)a(h) to the sum of the t bits. The projection law follows from 2b(g)a(h) ≡ ((−1)^j−1)i(h) mod 4. Either s or t recovers the whole state from E. The split fibre product in the official development cannot do this, since its section would give a lift on E.

In the marked Ising record of [the companion proof](Wilson.md), F² and C² are separate pair coefficients and L contributes the triple coefficient t. Keeping only the full three-strand spin operator identifies all three central signs with −1. The E quotient identifies only F² with L. In particular t is an observable of that marked experiment. Projecting away t as above gives the official obstruction. The quotient map is a chosen bridge between the two models.

### Why the branch obstruction survives the only 32-state candidate

Use the encoding i + 4j + 16t. Put h=12, k=28, l=15, d=8. They project to 12,14,15,8. In the 32-group

    k²=h²=d,     k l=l h=11,     d l=l d.

In the binary bar complex take [k|k|l] + [k|l|h] + [l|h|h]. Its boundary is the sum of the H cycle [k|k]+[h|h] and the J cycle [d|l]+[l|d]. Indeed the internal faces cancel by the three displayed identities. The first pair is closed since k²=h², the second since d and l commute. The desired restrictions pair to 1+0. Every common cocycle pairs to zero on a boundary, and ray coboundaries pair to zero on cycles. This is the lift of the [official three-term witness](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/WilsonLift.lean#L351). Thus order 32 fails. Divisibility excludes every intermediate order.

### 32 to 64 · Derivation of the correction

All products in this paragraph are ordered cup products of binary cochains. Directly from the carries,

    δs = aa,    δu = bb,    δt = ba,    δr = aa + ba.
    δ(br) = baa + bba = δ((t+u)a).

Consequently K = br + (t+u)a is closed. In coordinates,

    K(g,h) = b(g)(s(h)+t(h)) + (t(g)+u(g))a(h)
    (g,v)(h,w) = (gh, v+w+K(g,h)).

K is normalized, so this defines an associative group with central binary kernel. On the preimage of H the last term vanishes. **δv = br there.** Choose common cocycle zero, ray primitives v on H and zero on J. This meets requirement 2 directly. In terms of the relative marking, the f component cancels the obstruction on H and the unchanged circle factor can be multiplied back in. The m component on H still reads r. The repair has not erased the marking. For example F² still reads r=1 there.

The native experiment [force.py](native/force.py) starts with all 16 combinations of bs, bt, ta, ua. The commuting H pairs (C,F²), (C,T) with T=(0,0,1) force the first two coefficients even allowing a ray coboundary when the common cocycle is zero. Associativity on (C,F,F) and (C,C,F) forces the other two. All nonzero associativity tests reduce to these two rows and their sum. Obelisk found three optimal panels of four tests, each selecting the sole passing assignment 1111. Uniqueness here is inside this four-term family. The order lower bound above has no such restriction.

The same bit has a direct braid-word meaning. Expand a positive F as 1+X and C as 1+Y in noncommuting variables over F₂ through degree three. Use the truncated inverse series for negative loops. The coefficients of X, Y, XX, YY, YX are a,b,s,u,t. The coefficient sum **YXX + YYX** (meaning the sum of those two coefficients) is v. Splitting each monomial between two factors gives exactly K. This also explains why merely adding an independent sign fails.

### A genuine braid test and two-bit operator

The chosen loops generate a free subgroup. For a short check, send the Artin generators to the two determinant-one shears with off-diagonal entries +1 upper and −1 lower respectively. Multiplication verifies the braid relation. Every nonzero power of the first square takes |x|<|y| into |x|>|y|, and the second square reverses the domains. For an alternating reduced word whose ends differ, conjugate by a power of one end so both ends agree without cancellation. The domain argument now excludes identity. Thus the new rule is well-defined on these marked braids. There is no claim of Markov stabilization invariance of v or the new trace.

With the specified zero-bit lifts of F,C, the inner commutator L has t=v=1 and i=j=0. Both [C,L] and [F,L] are the central V=(0,0,0,1). They die in every 32-state reading above. All pair linking numbers vanish. Deleting any component kills the nested word after reduction. Even retaining all three, the Ising image of L is scalar so the nested commutator is identity. No Ising suffix experiment can see it. The marked record has nilpotency class two. The extension has class three since its kernel is central and V survives.

Use row input convention, applying each operator to the right. Two binary coordinates x,y give a four-dimensional real Hilbert space, complexifiable without changing the dimension.

    |x,y⟩ F = (−1)^(y(1+x)) |x+1,y⟩
    |x,y⟩ C = (−1)^(xy)     |x,y+1⟩

The signs use binary arithmetic. These are signed permutations. [branch.py](native/branch.py) checks a reaching word for every state and verifies each generator and inverse transition. By induction they give a representation. More explicitly the subgroup with a=b=0 is elementary abelian with character (−1)^v. Induce it with right coset representatives F^x C^y, evaluating the leftover subgroup factor on the left. This yields the two rules above. The 00 row ends at (a,b) with sign (−1)^(v+a(t+u)). Thus the 32-state record and a coherent sign reference decode v even away from the central witness. The operator alone need not be faithful.

**Four dimensions are necessary** for a representation of this group that detects V. On its nonzero V=−1 eigenspace the involution L is sent to −L under conjugation by C. Therefore L has equal positive and negative multiplicities. Its determinant is +1 since it is a commutator on this invariant space. The negative multiplicity is even, so the dimension is a positive multiple of four. The construction attains four. The normalized Wilson trace changes from +1 to −1 on the two central words. With controlled access and a common reference, initial control |+⟩ and any normalized target, the final X probabilities are (1,0) versus (0,1). Without coherent control the opposite global signs give identical density operators.

The explorer projects the current 00 row onto the normalized Walsh functions (−1)^x, (−1)^y, (−1)^(x+y), each divided by two. The missing constant coefficient is ±1/2. This is a literal orthogonal projection of the derived representation. The display does not put a distance or clock into the primitive rule.

## Where the electric–magnetic sign reappears

The two signed permutations need only ordinary binary gates in the chosen representation. In chronological order F uses Z on y, controlled-Z, then X on x. C uses controlled-Z, then X on y. Consequently

    F² = Z_y,      C² = Z_x,      L = −Z_x Z_y.
    C L C⁻¹ = −L,                  F L F⁻¹ = −L.

The two flips meet a Z on exactly one common port apiece. This is the binary anticommutator χ of the signed words, now acting on an operator generated by the previous loop. The nested sign is therefore an ordinary electric–magnetic crossing sign **on a derived observable**. The scalar Ising image of L cannot participate in this second crossing. The same algebraic mechanism describes the loss at closure and the gain from retaining the operator. No fermion has been assigned a trajectory, and the f charge and the physical realization of an exchange remain separate questions.

An immediate falsifier of the proposed implementation is to measure the conjugation of Z_x Z_y by either supplied double crossing. If either conjugation preserves that product, these gates cannot realize this lift with the specified port identification. With the reference protocol one can also run both nested commutators, reverse either word, and compare with the negative control [FC,L]. The predictions for the four traces divided by four are −1, −1, −1 for either reversed nested word, and +1 for the control. In the original Ising representation all four are identity.

## Why a closed charge still misses V

For any group, any binary action character b and any crossed charge q in the frozen four-charge module, the map g ↦ (q(g),b(g)) is a homomorphism into W ⋊ ℤ/2. Both bits m and b are additive there. Their joint kernel is the central subgroup {1,f} with trivial action bit. Thus all commutators land in that central subgroup and **every nested commutator maps to identity**. This holds even with arbitrarily many different choices of b and q. Appending a fixed suffix cannot restore the missing information since the combined map is multiplicative.

In particular the Wilson charge displayed in the explorer is the crossed charge 2a+t. The trace is a Wilson loop in the wider sense of a character of a chosen holonomy representation. These two observables have different targets. The relative primitive v on the H ray is not an additional globally crossed four-charge sensor. This is why solving a relative lifting problem and reading the extra sign experimentally are distinct tasks. The direct control [FC,L] is included in the explorer.
