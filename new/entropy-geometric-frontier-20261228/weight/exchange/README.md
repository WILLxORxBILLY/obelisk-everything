# The exact cost of connecting the two kinds of history

The [archived counters](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/hardness.md#L5-L9) define a feasible firing vector by $Ah=\mathbf1$. They are passive observations. The [scope statement](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/boundaries.md#L31-L35) separates inverse feasibility from choosing a history and enforcing an update. Here a **trade** is a prospective change between two feasible firing vectors. Its cost is their Hamming distance, the number of packet bits toggled. No permission to execute a trade is presumed.

## Sharp separation at every size

For $q>0$ the [cyclic equations](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/hardness.md#L19-L37) and [classification](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/ThreePorts.lean#L20-L43) give a baseline $B$ firing all $3q$ packets $z$ and all $q$ packets $c$. Each flat history $L_S$ fires all $3q$ packets $b$ and exactly $q$ indexed triples $x$ from an exact cover $S$. Thus

$$
d_H(B,L_S)=8q,\qquad d_H(L_S,L_T)=2(q-\#(S\cap T))\le 2q.
$$

**No sequence of edits of cost below $8q$ can connect the two sides while every intermediate history remains feasible.** A single trade of cost $8q$ suffices whenever a cover exists. Equivalently the exchange removes $4q$ firings and inserts $4q$. The count excludes controls, signs and scratch storage.

With at least two flat covers, the baseline alone has distance $8q$ to every other history. Hence every isometry of the feasible firing vectors fixes it. This covers packet relabelings, global bit complements of selected coordinates, or combinations that permute the feasible set. With just one flat cover the two-point swap is an isometry, so the proviso matters.

**A partial swap survives.** For any fixed $S$, apply the mask $B\oplus L_S$ to an input history by XOR. The result is feasible precisely on $B,L_S$. On another $L_T$, all early packets would fire together with the nonempty set of late triples $S\mathbin{\triangle}T$. Thus the mask connecting the two sides is an involution on a two-history domain. Extending it by the identity elsewhere requires a conditional action.

## Why each such trade is indivisible

Restrict the homogeneous integer equations $A\delta=0$ to columns of $B\cup L_S$. The first two rows force all $\delta z_i=t$ and all $\delta b_i=-t$. The block rows give all $\delta c_j=t$. At each element the one selected triple must have coefficient $-t$. Every selected triple contains an element, so this determines every remaining coordinate. Conversely every integer $t$ works. The kernel is exactly $\mathbb Z(B-L_S)$. Every nonzero solution uses **all** $8q$ columns. The move is a primitive circuit, even if smaller intermediate moves were allowed to use signed integer coefficients on this support.

[Exchange.lean](Exchange.lean) proves the two cost bounds, the obstruction for arbitrarily long paths, the isometry result and the full supported integer kernel directly from the archived equations. The partial-mask argument above is a written proof.

## Exhaustive check on three blocks

The [indexed instance](../../intrinsic/packet/README.md#what-was-counted) has 310 packet bits, 36 unit rows and 287 solutions. [Independent enumeration](graph.py) branches on the first uncovered counter and checks every unordered pair. On the symmetric difference every active row joins exactly two packets with opposite coefficients. Connectedness of that graph forces one free scalar with alternating signs. All 41,041 pairs pass this circuit test.

| Maximum cost allowed | Newly available pairs | Component sizes |
|---|---|---|
| 1 | 0 | 287 singletons |
| 2 | 36,182 | 1, 17, 269 |
| 4 | 4,573 | 1, 286 |
| 23 | 0 | 1, 286 |
| 24 | 286 | 287 |

Even granting all these trades and requiring equal transport under every two-history swap would equate **history** masses. The [conditional sign law](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/prediction.md#L19-L30) then gives a flat word 4,096 times the mass of a curved word. To obtain 512 by equal transport, a swap would have to couple one flat atom to **one particular eighth** of the early history. The firing mask has no such restriction. Nor is transport invariance itself a consequence of feasibility.

[Lean log](lean.log) · [Enumeration log](graph.log). Run the following in this directory with the [pinned toolchain](../../Verification.md#reproduce) and prepared Mathlib checkout. The replay uses a fresh scratch build. The six new dependency reports use only standard Lean axioms.

```bash
bash replay.sh
python3 -I graph.py
```
