# Passive joint observability on the actual odd rings

**Theorem.** At every n ≥ 2 the unmodified Cone3D amount generator L at g=0 and its original fine pooled sensor R satisfy

    ker(λI−L) ∩ ker R = 0    for all complex λ.

Consequently the initial amount vector is determined by the pooled trace on any open time interval. The stacked derivatives eventually have rank N=n(n+1). This proof gives no disjoint-spectra assertion. It tests a *single proposed cancelling vector* on both sheets. The sharp saturation order is a separate question.

This is a hand proof. The two main lemmas are [the unit case](UNIT.md) and [the small case](SMALL.md). Throughout, use a common scaling of links and volumes by 2n, so r_i=2i+1, the face between k−1 and k has conductance 2k and depth conductance in row i is r_i. Time and the generator are unchanged. Give diagonal cells half volume on each sheet. Coordinates are (radial i, depth j). E has j≤i and I has j≥i. Write x for density, so that site amount is volume times x. Each site sends half its amount to each of its indices. These conventions are precisely [the pinned sources](../LEDGER.md).

## Starting facts and arithmetic convention

The eigenvector test is sufficient by finite-dimensional invariance of the common kernel of the powers, or Hautus. A nonzero complex solution to this rational problem would give a solution over a number field by algebraicity of λ and linear algebra. Embed the field in a finite extension of the 2-adics, enlarging it as needed. Use v(2)=1. All density matrix entries are integral there, hence v(λ)≥0. A bar denotes reduction to the residue field of characteristic two. The notation O(b) means valuation at least v(b), o(b) means strictly greater, entrywise. For b=0 both mean exact zero. We distinguish congruence modulo 2 from equality in the residue field, since the extension can be ramified.

Use the [v6 single-sheet, stationary and n=2 theorems](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/OPEN.md#L2110) as inputs. The stationary case is also in [TRANSPORT §1](../TRANSPORT.md), and n=2 follows from [the passive determinant](../exchange/PERSISTENCE.md) at zero. We can take n≥3, λ≠0 and both sheet components nonzero. No arithmetic comparison of the two characteristic polynomials is required.

## The face identity

Put K=n−1, let A_i be radial amount summed over both sheets and δ_i=x_E(i,i)−x_I(i,i). Let d_i=r_i δ_i/2. A blind eigenvector has depth marginal −A. Summing both currents at cut k as in [TRANSPORT §1](../TRANSPORT.md) gives

    t_k = (A_{k−1}+d_{k−1})/r_{k−1} = (d_k−A_k)/r_k,      1≤k≤K,
    λ A_i = 4i t_i − 4(i+1)t_{i+1},

with missing currents zero, including the outward one at K. In particular, for i<K, substituting both t values gives

    (λ+4) A_i = −2δ_i.                                      (1)

The incoming coefficient at i=0 is zero. The outer wall is different and must be kept. At 1≤i<K one also has

    (λ r_i+8(i+1)) t_{i+1} = (λ r_i+8i) t_i.                 (2)

For v(λ)=0, [UNIT](UNIT.md) uses (2) and the reflecting depth equation to contradict the support of the putative cancellation. For v(λ)>0, [SMALL](SMALL.md) first proves λ=8w with integral w, then uses (1), the wall current and an exact interior checkerboard subtraction. It excludes both possible residues of w. These cases exhaust the proof.

## Consequence for rungs

Every incomplete stack gains at least one row at the next order, since a stall is permanent. With the [simultaneous arrival bound](../TRANSPORT.md), writing m=⌊n/2⌋, this gives rank at least min(N, n+m(n−1)+(k−m)) at k≥m, and saturation no later than N−n−m(n−2). This inequality alone cannot certify the conjectured n+2.
