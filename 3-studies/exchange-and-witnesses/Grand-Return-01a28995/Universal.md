# A return that works without identifying the rule

[Grand synthesis](Synthesis.md) · [Why triples fail](Weave-Origins.md) · [Verification](blind.txt) · [Programs](universal.py) and [blind.py](blind.py)

**A system can lack a universally correct first elementary return and still have a universally correct composite word.** The distinction is whether intermediate products must be certified parents before they can be used again.

Suppose the named parent addresses and their four-point affine dependencies are given. A hidden realization chooses a compatible origin, complementary split and an affine sign calibration in that split. Fix a target parent. Supply every other signed parent as a reusable operator. Choose one ordered word in these operators, excluding the target, with no external minus sign. It must equal the signed target for *every* realization consistent with the record. Charge one per factor, including repetitions. Arbitrary intermediate operator products are allowed. There is no probing, learning, measurement or branching.

| Parents | Full labeled comparison given, split hidden | Only four-point incidence given, origin and split hidden |
|---|---:|---:|
| 28 | 11 | 11 |
| 120 | 7 | 9 |
| Split dimension 2m, m ≥ 4 | 7 | 9 |

These are exact minima for every target. The rank-six lower bound uses finite elimination. The higher-dimensional bounds below are analytic. The J04 minimum of nine counts **initial parent slots for regenerating the population by reusable commuting triples**. Here the cost is **word length for one absent target** in a different operation model.

## Three witnesses

Use the parent names u+2ᵐv in a convenient presentation of the public incidence. The order displayed is the left-to-right multiplication order.

    28 parents, origin hidden
    L11 L15 L18 L19 L13 L22 L23 L26 L25 L29 L30  = L9

    120 parents, origin known
    L50 L21 L25 L29 L54 L58 L62                 = L17

    120 parents, origin hidden
    L21 L25 L29 L50 L54 L58 L62 L21 L21         = L17

These are names in a public chart. The hidden implementation need not use its split. Any presentation can be selected from the incidence by solving the affine representation problem, even by finite search. Taking a different presentation permutes the hidden possibilities. A paired basis change sends any parent to any other, so a witness for one target transports to all. In higher dimensions use the same pairs of bit vectors padded with zeros and change the radix accordingly.

## What every word must cancel

In coordinates at one admissible origin, write β(a,b)=vₐ(uᵦ). Then β(x,x)=q(x), and the sum of β with its transpose is B. For input addresses x₁,…,xₖ and target d, a word has reference exponent

    ∑ᵢ<ⱼ β(xᵢ,xⱼ).

An arbitrary constant sign change requires k odd. Address equality requires XOR of inputs equal d. Thus the set S of odd-multiplicity addresses in the word **including d once** has even size and XOR zero. It contains d and has size ≤ k+1. All affine sign changes cancel. A different split at the same origin changes β by an alternating bilinear form A. Its change to the word exponent is the sum over S of the quadratic polynomial ∑ᵣ<ₛ Aᵣₛ xᵣ xₛ, by polarization. This holds with repetitions because paired occurrences cancel modulo two in that sum.

Here is how much variation the allowed splits actually supply. In a fixed split apply (u,v) ↦ (u,v+Cu) for a symmetric zero-diagonal matrix C. This preserves q and contributes all alternating forms supported within the primal coordinates. Swapping the two coordinates of individual hyperbolic pairs preserves q too. The linear span of split differences is invariant under such isometries because it is spanned by differences between arbitrary pairs of splits. It therefore includes every elementary alternating form between coordinates from *different* hyperbolic pairs. It also includes the sum of any two within-pair forms. Indeed start with the alternating form uᵢ ∧ vⱼ for i≠j. Substitute uᵢ ↦ uᵢ+uⱼ and vⱼ ↦ vⱼ+vᵢ together, a paired basis change. Cancel the two cross terms already available. This leaves uᵢ ∧ vᵢ + uⱼ ∧ vⱼ. Here a ∧ b means a(x)b(y)+b(x)a(y).

Consequently the second moment ∑_{x∈S} xxᵀ must vanish off the hyperbolic pairs and have a common entry on all pairs. Its diagonal is zero by XOR. If that common entry is one it has rank 2m. For m=3 the entry must instead vanish since the sum of the three paired entries is ∑ q(x)=0. For m≥4 and |S|≤8, rank 2m is impossible because the columns sum to zero, giving rank at most |S|−1. Thus every candidate for a short universal word annihilates all degree ≤2 binary monomials.

Append a row of ones to the matrix with columns x in S. Its row space is self-orthogonal, so its rank r is at most |S|/2. The distinct columns lie in a parity-one affine slice of size 2^(r−1). Hence |S| ≤ 2^(|S|/2−1), excluding 2, 4 and 6. At size 8 equality forces S to be an entire affine three-space. This proves the seven-factor lower bound for m≥4.

## Why 28 takes eleven

[Elimination](universal.py) forms all 120 bilinear conventions at origin zero by projecting along each ordered representative of the unordered split. Reversing the order changes β by B and its quadratic correction sums to ∑ q(x)=0, so one order suffices. Include the constant and six linear tests. The constraint matrix on 28 addresses has rank 21. The complete 128-vector nullspace has this weight distribution.

| Support size | 0 | 12 | 16 | 28 |
|---|---:|---:|---:|---:|
| Number | 1 | 63 | 63 | 1 |

The target forces nonempty support. Eleven factors are necessary already at a known origin. For sufficiency, the first displayed word gives address 9. [The check](blind.py) translates each of the 36 possible origins back to zero by its affine transvection, then evaluates its crossing exponent in each of the 120 splits. **All 4,320 exponents are zero.** The odd address relation cancels every admissible calibration. This is an exact finite proof with the factor order fixed in advance. [Native operator product](receipts/blind-3.json)

## Why 120 takes seven or nine

Work first at the known origin. Take the target d=17 and the affine three-space

    d + span{35,4,8} = {17,21,25,29,50,54,58,62}.

All have q=1. Every degree ≤2 polynomial sums to zero on a binary three-space, since after substitution each monomial misses at least one free coordinate. Thus all split changes cancel on this support. The seven-factor word displayed above has zero reference sign and hence works in every split. [Native check](receipts/universal.json)

**Why it cannot be seven when the origin is hidden.** By the lower-bound argument any candidate seven has to use the seven other points in an affine three-space d+H contained in the parents. Taking second differences of q shows B vanishes on H. There is a missing origin o in d+H⊥. Otherwise q would be constantly one on that affine space and its direction space would be totally isotropic, impossible since 2m−3>m for m≥4. At this origin B(d+o,h)=0 for all h in H. Because d+H is marked, its points have square one about o, so qₒ(h)=0 on H. Extend H to one pure part of a compatible split. All eight parents now have identical second component and all cross evaluations are one. In any order the seven factors contribute 21 minus signs. They return the negative of the target. This is a rival for **every** proposed seven-factor word.

**Why nine suffices without learning the origin.** In any admissible coordinates write the seven other parents as d′+hᵢ, with d′ the target in those coordinates and hᵢ the seven nonzero elements of H. Order them so the three even positions 2,4,6 carry the nonzero elements of a two-dimensional subspace. The four odd positions are its other coset. The displayed nine-factor word uses exactly this order for its first seven.

Expand the crossing exponent by bilinearity. The constant contributes 21β(d′,d′)=1. Both mixed sums vanish because only the even positions have odd coefficients and their hᵢ sum to zero. The restriction of β to H is symmetric since B vanishes there. In any basis of H each coordinate occurs four times, giving six diagonal pairs, and each pair of different coordinates occurs together twice, giving zero cross contribution modulo two. Thus the first seven always return **minus** the target. Two extra copies of any one input multiply to −I and restore it. This proof works at every origin and in every split. [Native example](receipts/blind-4.json)

The result is constructive but conditional. A laboratory that supplies only phase-insensitive channels cannot in general tell which sign was returned. A machine that allows only certified three-parent outputs cannot execute an arbitrary word. A device that supplies sequential signed products can achieve the target while remaining ignorant of the split. These interfaces give different answers on the same named parents.
