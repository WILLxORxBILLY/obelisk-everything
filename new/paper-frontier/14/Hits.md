# Which target can reveal an odd cycle?

## An installed start can rule out every length

The [board odd-girth theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a1bac9a874e4aaba57a8928bf92877b4287f28d0/new/joint-acquisition-frontier/ODD-GIRTH-NATIVE-RETURN-20270101.md#L4-L18) concerns legal changes of one live target by signed actors. The relative sign counts swaps of hitting actors. Remove the central actor squares when comparing an even word with the grouped word. This differs from the letter-sum action in [Length](Length.md).

Take a chordless odd actor cycle of length $g\ge3$, with no other permitted actors. The fixed input is $h_i=B(x,a_i)$. Use indices modulo $g$. For two legal orders of the same multiset to have opposite sign the exact criterion is
$$
 h\ne0,\qquad \sum h_i=0\pmod2 .
$$
If it holds, the shortest orders have length $g$ each. The shortest even-count relative minus takes $2g$. Otherwise neither exists at any length. This includes dependent actor grades and repeated visits.

**Construction.** Orient edge $i,i+1$ forward when $f_i=1$, where $f_{i-1}+f_i=h_i$. A solution exists by even parity. It is nonconstant, so there is no directed cycle. Take a topological ordering. The parity of earlier neighbors of $i$ equals $f_{i-1}+1+f_i=1+h_i$. Hence every hit is legal. The reverse works too since the degree is two. The orders differ on all $g$ edges. Repeating one works because every guard is restored and produces the opposite of the grouped squares. To obtain the lower bounds, in an even word mark edge $ij$ by the parity of earlier $j$ visits at occurrences of $i$. This is symmetric by even counts. Summing the guard at $i$ gives even incident degree. A minus requires an odd number of marked edges. The only possibility on this cycle is every edge, hence every actor twice at least. Concatenating one order with the reverse of another is legal by reversal of each hit and gives this same lower bound.

## Integer area detects the blocked case

Let $y_i$ be the bit recording parity of visits so far. A hit at $i$ toggles $y_i$, with the guard
$$
 y_{i-1}+y_{i+1}=1+h_i\pmod2.
$$
For a closed parity path define the **integer** edge quantity
$$
 F_i=\sum y_i\,\Delta y_{i+1},
$$
using the left endpoint of each step. Since only one coordinate changes at once, discrete summation by parts gives $\sum y_{i+1}\Delta y_i=-F_i$. When $h_i=1$, the two neighboring bits agree at every change of $y_i$. Hence $F_{i-1}=-F_i$. When $h_i=0$, they are complementary. The sum of all changes of $y_i$ vanishes, giving $F_{i-1}=F_i$. Thus
$$
 F_i=(-1)^{h_i}F_{i-1}.
$$
Odd initial parity forces each $F_i$ equal to its negative, hence zero over the integers. Reduction modulo two now kills every marked edge. Zero input separately has no first hit. [Lean](Law.lean) verifies the sign propagation around an arbitrary list and the odd obstruction given the recurrence. [Search](cycle.py) independently checks all 680 starting vectors for lengths 3, 5, 7 and 9 by exhaustive reachable parity and sign. [Counts](cycle.json) are exact. This is an obstruction on a single allowed cycle. An additional actor can alter its entrance record.

For example, on five actors start with $10000$. The graph has an odd cycle but no legal negative return. With $11000$ the pair exists and length five is sharp. Both starts can be realized in dimension six using an independent cycle and a dual to its radical.

## Sharp dimension cost when the start is selectable

In a nondegenerate comparison space of dimension $d$, a shortest odd cycle in any nonbipartite actor graph has length $g\le d+1$. Indeed the chordless cycle matrix has kernel exactly the constants, from $u_{i-1}=u_{i+1}$ and odd length. Its rank is $g-1$. Any dependency of the actor grades on that cycle must therefore be the all-ones relation. Every even reading vector is possible, even if this dependency occurs. In fact the cycle actors themselves span every even reading vector under comparison. One can simply choose a target with the grade of a cycle actor, provided a distinct target position of that grade is admitted.

The order and return lengths are exactly $g$ and $2g$ at the best start. The peer lower bound applies to the whole graph. For the even-word form its marked-edge argument gives a nonempty Eulerian subgraph of odd size, hence an odd cycle. No independent-roster assumption is needed when even counts are required. For a matching example quotient the cycle space on $d+1$ vertices by its constant radical, using the vertex basis images as actors. They are distinct for $d\ge2$. This gives the sharp worst-case selectable-start lengths $d+1$ and $2d+2$. With independent actors the odd cycle instead uses at least $g+1$ dimensions.

This calculation prices the grade space. It grants the actors and a permissible moving recipient. It supplies neither an extra physical copy nor a permission to call an unavailable actor. The [original-bank quadratic wall](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a1bac9a874e4aaba57a8928bf92877b4287f28d0/new/joint-acquisition-frontier/NATIVE-ROOT-ADMISSION-20270101.md#L5-L17) is relevant here. A formal point in a symplectic completion need not be reachable from a specified roster.
