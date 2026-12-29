# Optimal equality tests when cyclic return is known

**Four questions are necessary even with adaptive choice of arbitrary legal trees.** The four comparisons below attain the bound. They also minimize the total number of written firings at **20**, the largest comparison at **6**, the largest individual tree at **4** and the maximum tree depth at **3**.

Use the [same equality-query model](SUITE.md) on the two original seeds. Here the promise is cyclic return $b*(a*b)=a$ for every active pair in the generated reading. The target is right carrying, which in this setting is equivalent to carrying on both sides. Cyclic return gives both maker recoveries. No bound on the reading size, order distinction or access to the sign is assumed.

## Four short comparisons

Let $z=x*y$, $Z=y*x$, $X=z*y$, $Y=x*z$. These are [the six sign representatives](RETURN.md). Each uppercase letter represents the other sign of the corresponding lowercase meaning in the reference table. A tested reading may identify them.

| # | Compare | Left tree | Right tree | Firings |
|---:|---|---|---|---:|
| 1 | $y*Z=X$ | `[y,[y,x]]` | `[[x,y],y]` | 2 + 2 |
| 2 | $Z*x=Y$ | `[[y,x],x]` | `[x,[x,y]]` | 2 + 2 |
| 3 | $z*X=Y$ | `[[x,y],[[x,y],y]]` | `[x,[x,y]]` | 4 + 2 |
| 4 | $Z*Y=X$ | `[[y,x],[x,[x,y]]]` | `[[x,y],y]` | 4 + 2 |

Accept when all four comparisons return equal. On active inputs the left and right turns by the same actor are inverses, so $R_b^4 a=a$ is equivalent to $R_b^2 a=L_b^2 a$. The first three [fourth-power tests](PROBES.md) reduce to comparisons 1–3. The fourth reduces to $y*Z=Z*(Z*x)$, which becomes comparison 4 once 1 and 2 pass. This proves sufficiency and necessity by [the four-test theorem](Exact.lean).

Equivalently, an equation $a*b=c$ supplies the two cyclic rotations $b*c=a$ and $c*a=b$. The sign table's 24 ordered cells split into eight such triangles. The four definitions of the representatives cover four triangles. The four comparisons supply exactly the other four. Thus every active product is covered.

## Four independent hidden bits

Start with the six-state sign table. Assign bit zero to each defining triangle, and independent bits $h_1,h_2,h_3,h_4$ to the four triangles in the displayed order. Write $h(a,b)$ for the bit assigned to the triangle containing $a*b$. Refine the answer on the original tree by a bit, initially zero on both seeds, using the update

$$(a,p)*(b,q)=(a*b,\ p\oplus q\oplus h(a,b)).$$

Take only the generated states. The triangle bit appears twice in the cyclic return and cancels, so the promise holds. Opposite orders always differ by the underlying sign. Every representative has bit zero. The short comparison failures are precisely $h_1,h_2,h_3,h_4$. The original fourth-power failures are $h_1,h_2,h_3,h_1\oplus h_2\oplus h_4$ in this family. Thus **all 16 patterns** occur for either list. Every nonzero choice fails carrying.

Follow any exact tester on the six-state sign reading. Every answer of “different” stays different under every refinement. Every answer of “equal” imposes at most one homogeneous binary linear equation on the four bits, since a tree accumulates the XOR of its triangle bits. With fewer than four equal replies a nonzero choice has the same entire transcript. This proves the lower bound even if the tester can adapt after either reply. It also holds under the additional promise that every reversal is distinguished.

## Cost lower bound

Let $d(a)$ be the fewest firings reaching label $a$ in the reference table. For $x,y,z,Z,X,Y$ the costs are $0,0,1,1,2,2$, also the minimum depths. The representatives attain these bounds, and the only products of two leaves are $z,Z$.

On the reference transcript the linear equations must have rank four. Select four independent rows. A nonzero determinant term pairs the four variables with distinct comparisons in which they occur. For a variable on triangle $(a,b,c)$, one of the compared trees must contain a product from that triangle, say $a*b=c$ after rotating. That subtree costs at least $1+d(a)+d(b)$. The rest of its tree and the other tree together cost at least $d(c)$. Indeed, the other tree reaches the same reference root. Walk down the path to the occurrence. At each step cyclic rotation recovers the desired child from the parent and the sibling in one firing.

Thus the assigned comparison costs at least $1+d(a)+d(b)+d(c)$. The four bounds are $4,4,6,6$. For triangles 3 and 4 any rotation uses two children costing at least one and two firings, one of depth at least two. Hence an individual tree must reach four firings and depth three. The displayed tests achieve all bounds when every written occurrence is counted.

## Smallest proper refinements retaining the sign

The hidden-bit construction also classifies the smallest proper refinements **when the reference label is recoverable from the reading**. In a generated refinement, the states over any two different-meaning labels correspond bijectively by a turn with a fixed partner and its inverse. Such a partner exists by the reference sign table and all six labels are reached. Consequently all six fibres have the same size. A proper refinement requires at least twelve states.

Each nonzero choice above doubles one label by a failed comparison, hence doubles all six. Conversely, at size twelve index the two states of each label by bits, choosing its representative as zero. Recovery makes each ordered cell a binary Latin square, necessarily XOR plus a constant. Cyclic return forces the same constant around the triangle. The four defining constants vanish, leaving precisely the four free bits. The zero choice would generate only six states. The other 15 choices are distinguished by their comparison outcomes, so these are exactly the smallest proper refinements up to renaming preserving the starts.

[`cycle_suite.py`](cycle_suite.py) checks the triangle partition, the cost bounds on representatives and all 16 generated tables, including both carrying equations and the original probes. Run `python3 -IB cycle_suite.py` to reproduce [the log](logs/cycle_suite.txt). The adaptive lower bound and the refinement classification are hand arguments.
