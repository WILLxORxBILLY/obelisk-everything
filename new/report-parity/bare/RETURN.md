# Four experiments after cyclic return

Take any reading of the bare pair in the framework's [`TwoIsForced.Reading`][source]. Keep just the readings actually reached from the two seeds $x,y$. There is no fixed bound on their number. Put $z=x*y$ and $Z=y*x$.

**Theorem.** Suppose the product and the first maker determine the second, exactly `Reading.KeepsSecond`. Then the following are equivalent.

1. Every turn with actor on the right carries every firing.
2. The reading satisfies **cyclic return** $b*(a*b)=a$ on every active pair and passes these four checks at the original seeds.

$$ R_y^4 x=x,\quad R_x^4 y=y,\quad R_z^4 y=y,\quad R_Z^4 x=x. $$

3. All active products obey the framework's sign table on the six representatives below, allowing identifications.

In each case turns on the left carry too. If cyclic return is already known, recovery in both directions follows and just the four checks are needed. These tests are **equalities of the supplied readings**, not of their profiles. Four checks alone do not establish cyclic return.

## Why four suffice

Set $X=z*y$ and $Y=x*z$. These are the framework's `val` representatives of the opposite readings of $x,y$. By cyclic return, every product equality $a*b=d$ gives $b*d=a$ and $d*a=b$. Thus $R_b$ and left multiplication by $b$ are inverses on the other two meanings. A fourth-power check on $a$ is equivalent to equating their doubles on $a$.

The first two checks give $y*Z=X$ and $Z*x=Y$. Now the third gives $z*X=Y$, and the fourth gives $Z*Y=X$. Together with the four definitions, we have eight triples. Rotating each supplies all 24 active products of the six named representatives. They agree exactly with the signed table. This is [Return.close](Return.lean), which uses no carrying axiom and no loss hypothesis. If $x*y$ and $y*x$ differ, all six are distinct by recovery and rotation. If they agree, the table collapses to three meanings.

Induction on `Made` now places every generated reading among those six. Substitution in the table proves both carrying laws. Conversely the source [`round` and `table`][round] give cyclic return and the signed table from right carrying and `KeepsSecond`. The table gives fourth powers on every active pair. See [Exact.probe_criterion, four_iff and table_iff](Exact.lean). The generation condition excludes unused elements of a supplied carrier. It can always be met by restricting to the closure of the seeds.

## What happens without the checks?

Even cyclic return, full symmetry on ordered active pairs and recovery of both makers can coexist with failure. The [native comparison](native/ROUND.md) also shows a reading where the original quaternionic sign remains recoverable. On the active node with children labelled $r,s$, read $-r-s$ in forward cyclic order and $1-r-s$ in reverse, modulo four. Its parity is the framework's sign. With both seeds labelled zero, use $c=y*x$. The two routes have the same meaning and sign and give **0 versus 2**. No extra actor is supplied. Two turns add one or subtract one to a label, so this reading fails the fourth-power checks.

[All four checks are independently necessary](PROBES.md) in the cyclic class, even distinguishing both orders at every active pair. This is irredundancy of this list, without a claim about every conceivable kind of experiment. The count and explicit witnesses use Latin squares and a separate exhaustive replay.

[source]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/TwoIsForced.lean#L32
[round]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/TwoIsForced.lean#L76
