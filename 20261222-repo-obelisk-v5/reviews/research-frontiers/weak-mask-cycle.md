# Weak-mask separation at an independent receiver condition cap

Consider all ten pairs versus all ten triples on five endpoints. In each write the positive latent amplitudes sum to one after removing a free whole-write gain. Every active share in either hypothesis is at least a. Use the same calibrated mask D=diag(1−c,1,1,1,1) in each hypothesis and one fixed injective receiver per hypothesis, of Euclidean condition number at most K. Measure the maximum angle over the twenty signed rays in one aligned frame. Denote the infimum of this distance between admissible transcripts, allowing button matching, by Δ.

**Result.** For 0<a≤1/32, 0<c≤1/2, and K≥14, absolute constants bound Δ above and below by constant multiples of ca/K. In particular this holds with K=30 fixed and c/a tending to zero. The constants and the condition threshold have not been optimized. An independent audit checked the bounds and reproduced the fixed-condition witness in exact arithmetic. See the [passive threshold and replay](passive-arity.md).

## Lower bound for any matching

Six pair writes are stationary and only four triple writes are stationary. At least two stationary pair writes must face moving triples. In a moving, normalized triple let p be the masked share and q the Euclidean norm of the other two shares. Its latent rotation θ has sine cpq/(‖x‖‖Dx‖). Both norms are at most 1, q≥(1−p)/√2, and a≤p≤1−2a. This gives sin θ≥ca(1−a)/√2. A receiver of condition number K reduces tan(θ/2) by at most a factor K. Indeed, rescale the two input vectors to equalize their output norms and compare the norms of their difference and sum. For acute latent angles their ratio is minimized by equal latent norms. By the angular triangle inequality at least one setting is separated from its stationary rival by half the measured rotation. This proves a uniform Ω(ca/K) transcript distance, irrespective of the two receivers and the button matching. The deterministic disjoint-ball radius in this metric is half the separation.

## Passive-equivalent family with a bounded basis change

Set s=2a and index the four unmasked vertices cyclically by 1,2,3,4. Define a real matrix A by its rows. Row 0 is (−1,s,s,s,s). For vertex j on the cycle, column 0 has value 1. Its own, successor, opposite, and predecessor columns have entries −s, 1, s, and s² respectively.

Use the following unnormalized pair columns x. Set y=Ax in the triple explanation. In each case y vanishes on exactly the pair and the table gives its three positive entries up to permutation.

| Pair | Pair weights | Nonzero entries of Ax |
|---|---|---|
| 0, j | s on 0 and 1 on j | 1+s, 2s, s+s² |
| j, successor(j) | 1 on j and s on its successor | s+s², s+s³, 1+s² |
| j, opposite(j) | 1 on each | 2s, 1+s², 1+s² |

After normalizing each column to sum to one, every positive share in both models is at least s/2=a. For the first two rows the triple total is at most 2 and its smallest entry is at least s. For opposite pairs the smallest triple share is s/(1+s+s²). The common endpoint scaling posited in the numerical fit would give consistent dominant weight ratios around a cycle. Here their product around the directed four-cycle is s⁻⁴.

At s=0 the matrix has block form [−1,0; 1,P], with a four-vector of ones and a cyclic permutation P. Its largest and smallest singular values are √2+1 and √2−1. This follows by decomposing the four coordinates into the constant direction and its orthogonal complement. The Frobenius norm of the perturbation is √(12s²+4s⁴). For s≤1/16 this gives κ(A)<14.

Take the pair receiver BA and triple receiver B. All ten baseline rays coincide because y=Ax. Renormalizing the two sources individually only changes whole-write gains. For the masked observations before B, put z=ADx and z′=DAx. Writing e₀ for the masked coordinate,

    z−z′ = c(y₀ e₀ − x₀ A e₀).

For every pair at most one of x₀ and y₀ is nonzero. We have x₀≤s, y₀≤2s, and ‖Ae₀‖=√5. Consequently ‖z−z′‖≤√5 cs.

## Turning that amplitude bound into ca/K in observed angle

Let u=(1,1,1,1,1)/√5 and B=I+(r−1)uuᵀ, with r=K/κ(A)≥1. Then κ(B)=r and κ(BA)≤K. Both z and z′ satisfy u·z,u·z′≥1/√5. To check the bound, the 0,j group has total 1+4s+s² before masking and loses at most 3cs under AD. The other groups have x₀=0 and lose at most cy₀ under DA, leaving at least 1. Also both vector norms are at most 4 by the table and the masking formula.

On this region the map H(z)=z/(u·z) is Lipschitz with constant at most √5+20. The measured ray through Bz has the unit representative obtained by normalizing u+(H(z)−u)/r. Along the straight segment between two such representatives before normalization, the norm is at least 1 since its component along u equals 1. The spherical angle is at most the normalized path length, hence at most ‖H(z)−H(z′)‖/r. All ten masked angles are therefore O(cs/r)=O(ca/K) with absolute constants. The baseline error is exactly zero. Choosing complementary assignment suffices for an upper bound on the infimum over all assignments.

## Example

Take a=0.02, c=0.0001 and K=30. The smallest actual share is approximately 0.03581. The triple and pair receivers above have condition numbers approximately 6.033 and 14.264, respectively. Evaluating all ten masked angular gaps gives a maximum of about 3.00635 microradians. These rounded values illustrate the construction. The uniform rate follows from the inequalities above.

The exact replay uses a rational stretch of six on the uniform axis at these same parameters. The minimum active share is 13/363, both receiver conditions are below 30, and every measured angular gap is below 3.1 microradians. [Rational replay and passive threshold](passive-arity.md)

[Earlier passive and mixed-arity audit](perplexity-arity-handoff.md)
