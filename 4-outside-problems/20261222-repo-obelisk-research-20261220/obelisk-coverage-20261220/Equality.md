# Exactly when the entropy correction vanishes

For a full-support product law on finitely many bits X and a deterministic finite output Y, the following are equivalent.

1. H(Y) equals the sum over inputs of binary entropy h₂(pᵢ) times flip influence Iᵢ.
2. Conditional on each occupied output, the inputs are independent.
3. Each occupied fibre is a subcube, defined by fixing a subset of coordinates.

For a Boolean output this leaves just the two constants and the coordinates and their negations.

## Proof

Fix the other bits. Either flipping i changes the output, in which case knowing the output recovers that bit, or the output leaves the bit at its original distribution. The conditional entropy of input i given the others and Y is therefore (1−Iᵢ)h₂(pᵢ). By independence and determinism the difference between the weighted influence sum and output entropy is

    H(X | Y) − Σᵢ H(Xᵢ | X excluding i, Y).

This is the conditional dual total correlation. Expand the first term by the chain rule in any order. Each difference is nonnegative by conditioning. At equality place each i first in turn. Its conditional mutual information with all the remaining coordinates given Y must be zero. Thus in each positive-mass fibre each coordinate is independent of all the others jointly. Factor off the first coordinate and repeat on the marginal of the remaining coordinates to get the product. Conversely conditional independence makes every term vanish.

A product distribution has rectangular support, which for bits is a subcube. Full support before conditioning ensures the whole fibre is seen. Conversely restricting a product to a subcube fixes some coordinates and leaves the remaining ones independent. If the output is Boolean and nonconstant, each of two proper subcubes has at most half the vertices. Both must have exactly half, fixing one coordinate. Distinct coordinates would give intersecting halves, so these must be opposite values of the same bit. This counting argument needs no fair-input hypothesis.

For a fair four-bit input, checks.py enumerates all 65,536 truth tables, computes entropy and edge sensitivity from separate counts, and tests the fibre condition. Only ten attain equality. This deduction elaborates the identity in the earlier foundations report, section “Counting a bit twice”. No literature priority is asserted.
