# Both turns can have exact period four and still fail

**Twelve states are necessary and sufficient** for a fully symmetric counterexample on the [three meanings](CENSUS.md) if every right and left turn must have fourth power identity. Here each active input actually has period four. Every pair with different meanings generates all twelve states, both makers are recoverable, and the order always matters. Yet cyclic return fails and no actor carries on either side.

Full symmetry here means that all permutations of the three meanings lift to the active table. The example has a compatible choice of the six lifts and is transitive on states. There are several orbits of ordered active pairs.

## The table

Use states $x=(i,u,a)$, $y=(j,v,b)$ where $i,j$ are meanings in cyclic order $0,1,2$ and the remaining coordinates are bits. Write $+$ for XOR on bits. When $i\ne j$, let $k$ be the remaining meaning and let $e=0$ if $j$ follows $i$ cyclically, $e=1$ otherwise. Set

$$x*y=(k,u+v+e,a+b+u+e).$$

The output meaning and one input determine the remaining meaning and hence $e$. Then recover the missing middle bit, then the last bit. Reversal toggles the middle output bit. Each silent turn keeps the state it acts on.

A permutation of meanings lifts by toggling the middle bit everywhere if the permutation is odd. Indeed $e$ changes by its parity. One can also add a constant $t_i$ to each last bit in meaning $i$, provided $t_0+t_1+t_2=0$. These 24 symmetries act transitively on the twelve states.

## What the turns do

For active $x,y$, the first turn changes the meaning to $k$ and the next turn by the same actor uses the opposite cyclic orientation. Substitution gives

$$R_y^2x=(i,u+1,a+v+e+1),\qquad L_y^2x=(i,u+1,a+1).$$

Applying either double again restores the input. On the other hand,

$$y*(x*y)=(i,u,a+u+v).$$

Cyclic return fails on 48 of the 96 ordered active pairs. The left double is independent of the partner, yet it need not reverse the makers. For example, reversal changes the last output bit by $1+u+v$, while the left double always changes it by one.

For generation, project to the first two coordinates. Any two starts with different meanings yield both middle bits of the third meaning by reversing their order. Pairing those outputs with each start supplies both middle bits at every meaning. For each reached $x$ take a reached $y$ with different meaning and $v\ne u$. The return formula gives the other last bit of $x$. Hence the closure is the whole table.

For completeness let $c$ have middle bit $w$. The discrepancy between $T_c(x*y)$ and $T_c(x)*T_c(y)$ occurs only in the last bit. Direct substitution gives the XOR of these bits.

| Meaning of $c$ | $R_c$ | $L_c$ |
|---|---|---|
| $i$ | $u+e$ | $0$ |
| $j$ | $v+w$ | $w+1+e$ |
| $k$ | $u+v+w+1+e$ | $w+e$ |

This gives 576 right and 384 left failures out of 1,152 on each side. State transitivity makes these 48 and 32 per actor.

## Minimality

Fibre sizes agree by recovery. Size one cannot distinguish the two orders. At size two, full symmetry gives the uniform binary table up to relabelling, and that table satisfies cyclic return and carries on both sides. At size three the [four-class classification](CENSUS.md) gives a period-six active input on at least one side in every fully symmetric class. This rules out even the weaker requirement that every period divide four. The bound applies both to failure of cyclic return and to failure of carrying, with the stated symmetry and recovery assumptions.

Run `python3 -IB fourth.py` to reproduce [the log](logs/fourth.txt). The [script](fourth.py) verifies the displayed example, including the discrepancy table. It reconstructs every automorphism from the images of two generators. Minimality uses the smaller tables in [the census](census.py). No enumeration of all twelve-state tables is asserted.
