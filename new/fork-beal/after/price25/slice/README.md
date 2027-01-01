# What one free equation can save

[Lean proof](Slice.lean) · [Dependency log](Slice.log) · [Replay](replay.sh) · [Two axes](../SLICE.md)

Run `bash replay.sh` with Lean 4.36.0 on PATH. The script recompiles [Protected](../../../Protected.lean) and [Defect](../../bank24/Defect.lean) and checks their saved dependency reports first. The twelve new reports list at most `propext` and `Quot.sound`.

## Exact score test

Use a free affine bank A, any additive integer functional T, k sites and a free selector l. Let $s(f)=T((-1)^f)$. The theorem `lower` requires two hypotheses.

* `Base` asks that $2^{2k}$ divide every free sign score.
* `Match` asks for a free z with $s(F+z)+s(F+z+l)=2^{k+1}(2j+1)$ for some integer j. A sufficient test is that the two scores divided by $2^k$ are odd integers agreeing modulo four.

**Any program agreeing with F only where l is zero still requires at least k−1 products.** The circuit may behave arbitrarily elsewhere. Mask T to that slice. Twice the masked score equals the sum of the two whole-domain scores. Thus every free masked score carries at least $2k-1$ powers of two and one required translated score has exactly k. The proof invokes the unrestricted reverse expansion `Defect.scaled` with multiplier two, so no division or nonempty conditional distribution is used.

## Why the actual signals pass

On the local multiset $(0,0,0,5,13,12,14,10)$ from [Report 24](../../bank24/FOUR.md), a free local contrast is zero at the origin and has even weight. Its sign score is divisible by four. The initial sign q has odd weight and every free translate keeps odd weight. Its score is twice an odd integer. Taking the Cartesian power gives `Base` and the required odd normalized scores for $F=\bigoplus_i q_i$ up to free correction.

Normalize l to vanish at the origin. On the chosen support, a constant l is then zero, so `matchZero` applies. Otherwise choose a site where l varies. Relabel its five nonzero test cells to put one toggled and one untoggled position first. Both exist because the local parity is even. Take z supported on just these two positions. This is a legal free contrast since V consists of the functions vanishing at zero with both total parity and test parity zero, by dimension thirteen.

For the four local functions at translates $0,l,z,l+z$, `half` gives their sign scores divided by two. The other three selector bits must XOR to one. The kernel calculation `localPolar` checks that the four local half scores sum to two modulo four. The theorem `tensorMatch` permits multiplying by any odd factors from the remaining sites, one shared by $0,z$ and one shared by $l,l+z$. A common sign correction can be included in these factors. The polar congruence survives since each pair has even sum. By `matchPolar`, either zero or z supplies the required shift.

## Shared mask consequence

A `Gate` specifies a pair of free operands and a Boolean selection tag. `build` constructs a shared program computing an XOR of the tagged products with a free correction. If all k products together give F up to free correction, a selected XOR that agrees with a free wire on the zero slice has at most one selected index by `atMostOne`. If on the other axis the selected XOR instead agrees with the required sum up to a free correction, `selected` requires at least the other site's group size minus one selected indices. The theorem `clash` rules out matching counts whenever the second group has at least three sites.

The Lean file proves the implications from the displayed hypotheses and the local polar and arbitrary odd-factor calculations. The observed V, identification of the Cartesian test on the two actual axes, production of the tagged lists from an arbitrary program, and the equality-case rigidity used in that reduction are separate arguments. The tagged lists require free operands on each axis. The slice lower bound itself permits every earlier product in later gate operands.
