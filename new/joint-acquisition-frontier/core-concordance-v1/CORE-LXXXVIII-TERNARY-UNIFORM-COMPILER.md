# Core LXXXVIII — Ternary count normalization is sufficient for every finite uniform carrier

2 January 2027. Directly closes the explicitly open sufficiency half of [Core LXXX](https://github.com/WILLxORxBILLY/obelisk-everything/blob/aebb3e2b15c51c63ddb5936bf1ff4820a05c634e/new/joint-acquisition-frontier/core-concordance-v1/core80-normalization-arity.py), using the earlier binary obstruction at [LXXIX](https://github.com/WILLxORxBILLY/obelisk-everything/commit/74c74bbe9be11a4a6015b9aaa15296bc5c601fe4). This is a conditional compiler theorem for the integer coherent-count operation model, not a claim that native .obl supplies the physical mixer unaided. Classical Legendre three-square theorem is the external arithmetic ingredient; worldwide novelty of this synthesis is not asserted.

## Theorem

Suppose allowed coherent normalizations prepare at most three orthogonal addressed alternatives with real amplitudes proportional to nonnegative integer counts, together with their inverses, conditional block operations, and the ability to permute/identify orthogonal address labels. A binary equal-count rotation and the ability to operate independently on distinct addressed registers are included. Then every finite uniform positive amplitude carrier |U_k> = k^(−1/2) Σ_{i=1}^k|i> is exactly preparable by a finite deterministic coherent circuit, with no measurement, retry, or postselection. Under the earlier finite binary-count model, including coordinate measurement and allowed complex phases, k=3 is impossible with only binary count normalization. Thus the minimum universal normalization arity is **exactly three**, not merely between three and four.

## Derivation

Legendre: a positive integer cannot be written as a sum of three integer squares exactly when it has form 4^a(8b+7). If k has that forbidden form, 2k=4^a(16b+14) does not: after removing maximal factors of 4 the odd-prime-residue part is 6 mod 8. Therefore for each k at least one of k or 2k can be written as r₁²+r₂²+r₃².

Induct on k. k=1 requires no operation; k=2 is the ordinary equal-count two-way mixer. For any k≥3 choose t∈{k,2k} with the three-square representation, omitting zero summands. Every r_i≤√(2k)<k. The ternary count normalization makes Σ_i (r_i/√t)|i>. Within branch i, recursively prepare two independently addressed uniform r_i registers and identify their paired coordinates with the r_i² orthogonal positions assigned to that branch. Every resulting amplitude is exactly (r_i/√t)(1/√r_i)(1/√r_i)=1/√t. Thus the output is uniform over t positions. This step uses controlled coherent addressing; it is not a claim that independent tensor preparations arise spontaneously.

If t=k, done. Otherwise t=2k. Permute the t positions into k pairs. Apply the inverse equal-count binary rotation on each pair to map its equal positive component to the first coordinate with amplitude √2/√(2k)=1/√k, leaving zero amplitude on the orthogonal difference coordinate. The total map is a genuine unitary on the full address space, not deletion or postselection. Relabel the surviving k coordinates. This completes the induction and never needs a four-way normalization.

Examples: 7 cannot be three squares, but 14=1²+2²+3². 15 cannot be three squares, but 30=1²+2²+5². 28 cannot be three squares, but 56=2²+4²+6². Each case first constructs exactly twice as many equal coordinates and then uses equal-count pair return.

If each addressed register operation can operate simultaneously on all copies of a tensor-factor coordinate, and each pair mixer is charged separately, the recursion has cost T(k)≤1+2ΣT(r_i)+k·1_{t=2k}. Since Σr_i≤√(3t)≤√(6k), induction with a sufficiently large constant yields T(k)=O(k) under that specific accounting (for sufficiently large k, 2√(6k)≤k/2; absorb finite cases). If the physical interface forces enumeration of every individual coordinate interaction or charge for coherent routing, this bound changes. No free global addressing is presumed to follow from the primitive algebra.

## Why this closes an outstanding thread

1. LXXIX establishes the arithmetic obstruction for prime factors ≡3 mod4 in any finite deterministic adaptive binary-count procedure under its gate and measurement contract. In particular, binary arity cannot universally prepare even three equal coordinates.
2. LXXX proved ternary arity breaks each such prime-integrality obstruction, but four squares was the best general sufficiency proof. The argument above supplies the missing *constructive universal ternary compiler*, not just a ring-membership condition.
3. This directly informs the Gaussian maximal three-mode entropy work (equal W3), native multiparty fusion, critical binary exponential, and the pure Markovian return program. It distinguishes deterministic reversible pair combination from lossy dimension reduction: the orthogonal difference mode remains available in the full unitary. It also connects to the language/algorithm handoffs' M19 unequal integer counts, without confusing dense approximation with exact uniform preparation.
4. The next obligation is to derive a legitimate ternary normalization from the original charged interaction grammar, or prove that the physically realizable model is only binary. The present theorem eliminates arity uncertainty, not the genuine physical supplier gap. Wyner noisy parity's convex mixture and monitored carrier undercut involve different resource measures and cannot be identified with this amplitude construction by vocabulary alone.

## Exact finite controls

The Python test constructs recursive recipes through k=4096, verifies each three-square sum and strict recursion, each rational squared amplitude and paired output weight. All 4096 passed; 682 used doubling. This is arithmetic verification, not fresh native Rust/Lean/hardware.

```python
from math import isqrt
from fractions import Fraction
from functools import lru_cache
def three(t):
    for a in range(isqrt(t)+1):
        for b in range(isqrt(t-a*a)+1):
            c=isqrt(t-a*a-b*b)
            if a*a+b*b+c*c==t:return tuple(x for x in (a,b,c) if x)
@lru_cache(None)
def recipe(n):
    if n==1:return 1,(),0
    if n==2:return 2,(1,1),1
    t=n;parts=three(t)
    if parts is None:t=2*n;parts=three(t)
    assert parts is not None and 1<=len(parts)<=3 and sum(x*x for x in parts)==t
    assert all(1<=x<n for x in parts)
    # Induction: two independent uniform r_i states make r_i^2 equal amplitudes.
    for r in parts:
        recipe(r)
        assert Fraction(r*r,t)*Fraction(1,r*r)==Fraction(1,t)
    if t==2*n:
        assert 2*Fraction(1,t)==Fraction(1,n)
    return t,parts,1+sum(2*recipe(r)[2] for r in parts)+(n if t==2*n else 0)
# upper resource count here charges every conditional tensor-register operation and n pair mixers
twice=[];mx=0
for n in range(1,4097):
    t,p,c=recipe(n)
    if t==2*n:twice.append(n)
    mx=max(mx,c)
print('4096 exact recursive recipes; doubled',len(twice),'max charged count under declared addressing',mx)
print('7',recipe(7),'15',recipe(15),'28',recipe(28))
```
