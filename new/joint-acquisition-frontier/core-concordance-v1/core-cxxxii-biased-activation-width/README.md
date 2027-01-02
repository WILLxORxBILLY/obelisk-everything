# CXXXII — Biased activation, exact affine width and a genuine geometry switch in the historical entropy problem

The pre-cutoff [F03](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/programs/F03.md) already gives two sharp fair-activation entropy extrema, and F08 separately prices nonlinear gates. The following adds the exact biased law, its all-size full-width minimum, a rigorous small-activation regime at arbitrary optimal affine width and a complete three-bit transition. It uses the original binary ideal records rather than assuming entropy equals stored bits. The underlying ideal and chain-rule identities are combinatorial; no worldwide priority claim.

## Setting and exact signed difference criterion

Let P be a finite poset with n elements. Independently activate each element with probability p∈(0,1), q=1−p. The observed record is the down-closure I of the active set. It is a binary indicator vector and ranges over all ideals, each with positive probability. Define optimal affine width d as the minimum number of output bits of an affine map injective on these ideal vectors, with arbitrary decoding and no gate budget.

A difference of two ideals is exactly an order-convex subset. Indeed, if x≤y≤z and both endpoints lie in the symmetric difference, they cannot be in opposite difference sides by ideal closure. If on the same side, y lies on that side. Conversely for convex S, the down-closure of S minus S is an ideal: if z∈S lay below an excluded y below another element of S, convexity would put y in S. Thus S is the difference of nested ideals. This identifies the permitted kernel of an affine record exactly: it must contain no nonzero convex subset. In particular d=n iff every subset is convex, iff P has no three-element chain (height at most two). This is the source of the old full-width height restriction.

## Exact biased entropy

Read the ideal bits in a reverse topological order. When any strict upper element is already in the ideal, the current bit is forced to one. Otherwise all strict upper activations were zero and the current bit is its independent activation. Thus entropy in bits is

    H(I) = h₂(p) ∑_{x∈P} q^{u(x)},   u(x)=#{y>x}.

At p=1/2 this is exactly the historic fair formula. Probability here is explicitly supplied independent activation; it does not follow from otherness alone.

At full affine width n every poset has height ≤2. If b is the number of maximal elements, every nonmaximal x has u(x)≤b and every maximal x has u=0. Therefore the exact full-width biased minimum is

    min H(I)/h₂(p) = min_{1≤b≤n} [ b+(n−b) q^b ].

It is attained by the complete two-level order with b top elements. At q=1/2 this recovers the original F03 formula, now with all bias parameters. Different b can attain at different bias: for n=4 the b=1 and b=2 values cross at q=1/2.

## Fixed optimal affine width: sharp regimes and an exact three-bit phase change

For any n-point poset, in a reverse topological enumeration u(x_i)≤i−1. Hence

    H(I)/h₂(p) ≥ ∑_{j=0}^{n−1} q^j,

with equality for the chain. Because d≤n, a sufficient *exact small-activation regime* for arbitrary d is

    ∑_{j=0}^d q^j > min_b[b+(d−b)q^b].

Then every n≥d+1 is strictly more expensive than an available full-width d-point order. Therefore the exact optimum in that regime is the full-width two-level formula. For each fixed d this regime holds at q sufficiently near one (left →d+1, right →d). This conclusion is uniform over all finite posets, not a finite search. A midpoint example d=4,q>.5 can favor the two-maximal-element order; its affine width is four even when the cardinality width is only three, which is why width must be defined exactly.

For d=3 there is a full all-p solution. At n=3 the full-width minimum is 1+2q (single top over two incomparable bottom elements). At n≥4 the chain lower bound is 1+q+q²+q³, attained by the four-point chain with affine width three: assign five distinct three-bit codewords to its successive ideals, set each column to the XOR of consecutive codewords, so the map is linear up to its constant. Fewer than three bits cannot store five ideals. Hence

    min_{optimal affine width 3} H/h₂(p)
       = min{1+2q, 1+q+q²+q³}.

The two minimizers cross at q=(sqrt(5)−1)/2, or p=(3−sqrt(5))/2≈0.381966. For rarer activation the three-point star is optimal; for higher activation the four-point chain is optimal. This is a genuine change of the optimizing relational geometry at fixed exact storage width, not a change of the entropy definition.

d=1 and d=2 similarly attain at the one/two-point chain. For arbitrary d outside the proved small-activation regime, the old fair point is established but we do not assert the entire biased phase diagram. The fixed-width bounds above do not imply any new P/NP separation, and F08 nonlinear gate cost is a distinct resource.

## Replay

Exhaustively enumerate all topologically numbered partial orders through five points. Compute their ideals, actual minimum affine width by checking possible linear kernels, test the full-width/height equivalence and full-width optimum at four rational q values. Exact rational replay passed, with no new Lean or hardware claim. This directly extends F03; use existing F08 gate proofs before pricing nonlinear encoders. The previous fair proof remains intact.
