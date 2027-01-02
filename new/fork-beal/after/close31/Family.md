# All sizes · a coupled pair with a varying singleton

[Deletion](Delete.md) · [Rank-eight obstruction](one/README.md) · [Lower-rank input](../force29/DEFECT.md) · [One excess bit](../rigid30/one/README.md)

**Theorem.** Let k≥3 independent sites have an optimal reading consisting of one coupled block and k−2 singleton blocks. Add two linear readings independent modulo these. Suppose at least one added bit varies inside a singleton fibre. No k+1 products with all 2k+2 raw operand rows independent on these coordinates give the signed sum, even on the single axis. This allows arbitrary affine corrections, shared products and arbitrary choices of coarsening in a smaller child.

We always use the original Γ alphabets, all their Cartesian combinations and the [normalized residuals](../rigid30/Profiles.md). A new choice of readings is made only by affine substitution. The coupled contribution is Lx on Z=x+y. Normalizing a new coupled graph or singleton can change the odd signs up to even, hence free, corrections. When two corrected versions both factor through readings, the remaining correction factors as well by actual differences.

## 1. Onto L

If the contributing singletons span one line, use the [transvection proof](one/Transvection.md). It allows the missing direction to move Z. Either rank is retained in some deletion or the same kernel is required at both values of the killed operand. The latter is impossible by [deletion](Delete.md). In this application a dead gate would give a k-product optimum, which is impossible: the common shift (u,u) on the paired sites can be compensated at an active singleton whenever Lu lies in its line. This projects the full reading kernel onto at least three dimensions of the paired site. An optimal purely singleton layout has only two. The argument works also with a full singleton.

More generally if the **retained** singleton residuals span the plane, they supply at least three different offsets at simultaneous triples. Consider any proposed kernel shift (s,t,j) in the remaining singleton bases, Z and h respectively. Fix those singleton bases at the triples, the displaced bases at s and any one displaced choice of their residuals. For at least twelve of the sixteen shifts u of the first paired label, the second label can be displaced by u+t with the required total residual change j: L is onto and each colour has four preimages among the shifts. All displacements of each label are actual. Thus

    δ(u)+δ(u+t) = B(t,u)+D(t)+[u=0]+[u=t]

must be constant on at least twelve u, in the notation of [the hyperplane proof](one/Transvection.md). For nonzero t the affine term splits 8:8 and two flips cannot suffice. So t=0. Now at every singleton base S and S+s take any two residuals and choose u by surjectivity, keeping Z unchanged. The derivative of the singleton quadratic must be constant, hence s=0. A nonzero kernel shift can only be vertical. The resulting rank-one extra bit still varies on a singleton, excluded by [Report 30](../rigid30/one/README.md) and [Report 29](../force29/Eleven.md).

Keep one active singleton, deleting others successively with full rank. The last three sites give case 38, 39, 42 or 43, all [impossible](one/check.csv).

## 2. A line L

Use [the two possible losses and the second substitution](two/Drop.md). The only remaining rank-loss scenario has a separate singleton flag. A change of coordinates using the actual feed column then eliminates a second product and would attain a purely singleton optimum despite a forced pair. Keeping a singleton with a contribution outside the paired line gives endpoint 37 or 41, both impossible.

## 3. Zero L

Keep singleton contributions spanning the plane. A loss of one rank in a deletion would give an optimal coarsening plus a single extra bit. The inactive pair remains paired: all diagonal differences of its two labels with other coordinates zero belong to the kernel. At most two original singleton sites can become paired. A site without full variation has a nonzero pure local kernel vector and cannot pair. Any two full sites admit simultaneous nonzero triple differences cancelling in h with all other sites fixed. If one is paired it must be paired with every other full site, by the graph kernel description. Thus there can be at most one additional pair. If the coarsening contains a second pair, restrict to these two pairs by deleting the other singleton blocks **in that coarsening**, each time using two unambiguous labels. This is legal even without full rank: a singleton base direction must occur in an operand with nonzero coefficient, since its entire two-bit cube occurs on these sections with zero residual and a nonlinear target. When a succession of substitutions has removed some raw rows, apply the same argument to the retained bases. This gives five products with only the two paired words plus at most one bit, excluded by [the two-pair rank-eight and rank-nine proof](two/README.md#2-two-paired-blocks-at-rank-nine). If there is only the original pair, the extra bit must vary on a singleton. Indeed there are only four pure pair readings. This again contradicts Report 30.

Thus retain full rank until either one full singleton remains or two distinct lines remain. In the former case [40](one/README.md) is impossible. With just lines, all singleton bases admit zero contributions and one may retain just one line's variation. The restriction has rank 2k+1 by invertibility and has an active singleton, impossible by Report 29. The same section settles the entire zero-L case with no full singleton.

The all-size theorem uses two finite endpoint tests and structural lemmas, including the independent coarsening bound. It does not say every k+1-product decoder must have rank 2k+2, or exclude a decoder that simply ignores the two extra bits.

## 4. At least two coupled blocks, any k

There is a stronger exclusion here. Suppose the decoder gets the optimal base readings and **at most two** additional linear readings, and at least two blocks in that base are coupled. Even without full raw rank it cannot succeed at k+1 products.

Keep any two coupled blocks. Eliminate every other site one label at a time, including sites of surplus coupled pairs. On the Cartesian product take the earliest gate with an operand distinguishing two labels of the site being removed. Such a use is necessary, since otherwise the output at this site is free. Switch between those two labels to set this factor to zero, exactly as in [§1](Delete.md). Each reading and the removed odd term on the two labels now contribute only an affine combination of remaining readings and earlier products. Before that gate, insensitivity on the site means literal constancy there. A site already switched need never be queried again. The remaining raw forms stay in the span of the **restrictions** of the original reading rows, by substitution. Thus the surviving inputs lie in the two paired words plus at most two further linear readings. They normalize to Z,W,Lx+Mu after subtracting base forms, padding with zeroes if necessary.

With four sites left, five products fail by the [two-pair proof](two/README.md) at every rank. A shorter circuit is also excluded by the same proof (or pad to five). This reduction does not need a coarsening theorem at ranks beyond those used at the four-site endpoint.

Together §§1–4 put an all-size restriction on an optimal coarsening with two redundant directions at full raw rank. Either all blocks are singletons, or there is exactly one coupled block and **all residual variation lies there**. Neither alternative alone certifies a circuit.
