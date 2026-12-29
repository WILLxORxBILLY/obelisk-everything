# When losing just one state costs the most

[Price theorem](Price.md) · [Native three-bit example](Return.obl) · [Checks](Check.py) · [Reciprocal examples](Reciprocal.md)

## The smallest possible surviving set

Let x be lost, let m be the number of distinct states still possible from y, and suppose m is finite. Let d be the price. Then

    m ≥ 2^d − 1.

Equality holds **exactly** when adjoining the lost x to the surviving set gives a complete affine space of dimension d.

The lower bound follows from the image argument at zero paid gates. For the rigidity, translate x to zero and write Δ for the surviving differences. Suppose m = 2^d − 1. For each linear form on their span, let w count the vectors in Δ on which it answers 1. At least d−1 further forms are needed on the remaining vectors, so m−w ≥ 2^(d−1)−1. This is immediate also for d=1. Thus w ≤ (m+1)/2.

Over all forms the arithmetic mean of w is m/2 and that of w² is m(m+1)/4. Indeed each vector answers 1 on half the forms, and each ordered pair of distinct vectors answers 11 on a quarter since they are linearly independent over the binary field. The nonnegative quantity w((m+1)/2−w) therefore has mean zero. Every nonzero form on the span has weight (m+1)/2. If the dimension of the span is s, the first mean now gives

    (1−2^(−s))(m+1) = m.

So s=d and every nonzero vector in the span occurs. Conversely a projection with fewer than d bits on a full d-space always has a nonzero kernel vector. This is a counting proof with no sampling assumption.

## Two commands attain every price

Display the first of n bits. One command rotates, the other sets the displayed bit to 1. Start at all zeros and apply the set command once. Every nonzero string remains reachable. Rotate the existing one to a desired final place, then set any additional bits by conjugating the set command by a rotation. Zero is lost forever. Before this step all strings were reachable.

Every suffix displays either an original coordinate or the constant one. Rotations supply every coordinate. Thus the row embedding is affine and injective. The equality case above applies with d=n. **Losing just one state can require arbitrarily many paid operations to detect with one output bit.**

Two commands are necessary here for d>1. On a finite unary orbit, start at the earlier row and write the future display as an eventually periodic sequence with least preperiod ℓ and some period p from ℓ on. Irreversibility implies ℓ>0. The readings at ℓ−1 and ℓ−1+p disagree, or the preperiod could be shortened. At every later position the shifted readings agree. One XOR certifies the loss.

## All thresholds in one run

Add an interchange of the first two bits for n≥2. Together with rotation it generates all permutations, by conjugating to swap adjacent positions. From any string of weight j the reachable states are now exactly the strings of weight at least j. Every suffix is still a projection or a constant.

For any earlier x of weight i<j the price against these states is **n−j+1**. Checking n−j+1 zero positions of x suffices. Conversely the fibre through x of fewer linear tests has dimension at least j. Projection onto j independent coordinates of its direction space is onto. Setting those coordinates to one produces a surviving string with the same answers. Thus increasing the weight one at a time gives costs n,n−1,…,1. The whole journey costs one.

More generally start at zero and take any nonempty upward-closed family of surviving supports excluding zero, in this coordinate model. Its price is the fewest positions meeting every minimal surviving support. Indeed a set of such positions gives a test. Conversely set all free coordinates of a row-reduced description of the kernel of any successful k tests to one. The resulting string is excluded. By upward closure no surviving support lies entirely in those free positions, so the at most k pivot positions meet every surviving support. This gives an exact reduction to a hitting-set problem.
