# A recursive optimum for the December 20 problem

[Original F08](../../4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/gates.md) · [Earlier depth theorem](../discovery-uniform/DEPTH.md) · [Report 28 H5](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4bad7023373d42aa6f21c87c948327701088651f/new/fork-beal/after/shared28/historical/README.md) · [Lean induction](ChainFlag.lean) · [Compiler](chain.py)

**Theorem.** On the union of two binary coordinate spaces of dimensions a ≥ b ≥ 1 with common zero, charge each two-input change once, allow constants, other and arbitrary named reuse. The record has a+c bits, 1 ≤ c ≤ b, and must distinguish every admitted point. The decoder can be arbitrary. Write s=b−c. For s=0 zero products suffice. For s>0,

    floor(s/2)+1 ≤ optimum ≤ max(floor(s/2)+1, s−c+1).

In particular the **exact unrestricted optimum is floor(s/2)+1 whenever b ≤ 3c**. No fixed output coordinates, prescribed depth or flag shape are assumed for the lower bound. At b=3k−1 and c=k the construction saves 2k−1 bits with k products for every k. The old independent five-position blocks asymptotically spent 2k·(2/3) or more for that saving. At b=8,c=3 the price falls from four to three. At b=29,c=10 it falls from fifteen to ten.

## Lower bound

On independent inputs to the two arms, equality of the records is true only at the origin. Its Boolean degree is a+b. Before expanding products, equality uses a+c affine comparisons of raw pins and product differences. The last product occurs only through its difference, so after reducing squares substitution raises degree by at most one. Each earlier product can occur on both sides and adds at most two. Therefore s≤2k−1 for k positive. This is the original argument, not the new step.

## Construction by retaining the unfinished comparison

First take b paired XORs and pass the unmatched left tail through. Within either arm these determine the input. Any unresolved pair has zero tail and the same b-bit word on each side. We design the additional outputs on this surviving collision set. Write U and V for the two input arrays. Every formula below runs identically on the two arms. Subscripts L,R in a formula mean take the coordinate from U,V respectively. They do not denote dispatch.

Use k≥2 flags. Start on four matched positions x,y,z,w with one product

    h = x_L + (y_L + z_R)(1 + x_L + w_R).

Emit h. For a surviving pair the common value is x OR y = z(1+w). Thus h and w cannot both be one. Their sum records whether any coordinate so far is one. Keep two *linear forms* S=x,T=y on the matched coordinates. Write r=w.

For each of k−2 fresh triples (u,q,r') emit one new flag

    h' = u_L + (h + r_L + q_R)(1 + u_L + r'_R).

On a surviving pair it obeys

    h' = (h + r) OR u = (h + q)(1 + r').

Thus h' and r' cannot both be one, and h'+r' records nonzero history including the new triple. If h'+r'=0 the previous history vanishes, u=0 and the right equation forces q=0. Update S,T to T+q,S. This costs no products. The indispensable invariant is

* For h=1 we have r=0 and at least one of S,T is one.
* For h=0 we have T=0 and S=1 implies r=1.

At a step with h=1 the new q and r' vanish, so the two linear readings swap. With h=0 and h'=1 the right equation forces q=1 while T=0. With h'=0 we have h=r=u=0 and S=T=0, with q=1 possible only for r'=1. These are all cases. Hence **h+r = S OR (T+r)** using just two raw parities on this fibre. This is the step missing from a direct repetition of the historical block.

## Final product

Let Y=T+r. For one last matched position v set X=h+r_L+r_R. Emit

    (X+S_L)(Y_L+Y_R+v_R) + S_L + Y_L + v_R.

The two evaluations differ by SY + S + Y + Xv + v. Since S OR Y equals X on the surviving comparisons, this is X OR v. Thus agreement forces every coordinate zero. Only the shared origin survives. In total k flags consume 4+3(k−2)+1=3k−1 coordinates. [Lean](ChainFlag.log) verifies the invariant, whole arbitrary-length induction and terminal identity using propext. The circuit correspondence and the degree argument are written mathematics.

For general s>0 choose k=min(c,ceil(s/2)). Use s−2k+2 final coordinates instead of one and form their OR on the right only. It costs s−2k+1 additional products. Pass the remaining c−k right coordinates through. For k=1 simply OR s+1 matched coordinates on the left and pass the rest on the right. This gives the stated price in every case. At fixed width c far below b/3 the lower and upper bounds can still differ. The [unequal one-bit lift](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4bad7023373d42aa6f21c87c948327701088651f/new/fork-beal/after/shared28/historical/README.md) is better in its own range.

## Discovery and falsification

[First terminal](failed.py) fails first on matched word 5 at b=8. For the correction [search](search.py) restricts the remaining cases to agreements, then tests the residual nonzero demand modulo linear readings. With S,T the two raw operand differences, the difference of a final common product is X·T+Y·S plus an absorbable S·T term in the choice of X. The unknown common coefficients can thus be solved by linear elimination for each choice of differences. Trials k=3,4,5 used 28,60,124 residual cases. [Results](search.log) suggested the alternating linear readings. The recursion, operand family and order of trials were research choices. The induction removes dependence on the trial limit.

[Check](check.py) compares 8388612 matched words across 306 parameter choices with arbitrary unequal tails already ruled out by wiring. [Native fixture](proof/Eight.obl) builds the actual circuit, tests covers and derive and refutes each of the three deletions. A repeated origin is labelled consistently. Force compares the final difference with nonzero history on earlier matches, with a deliberately false control. [Core repair](proof/repair.json) needs all three proposed flags. The degree proof rules out two products even with a completely different proposal. Trial and audit costs are in [ledger](ledger/). The generator uses linear gate and bit work with O((a+b) log(a+b)) serialized bits. The validation expands exponentially many admitted cases. No speedup for arbitrary succinct specifications follows.
