# If the initial comparison can be silent

**Equality of retained futures for every triple holds exactly when the present meanings are closed under positive sums or there are at most two distinct meanings.** Testing only triples with $B(y,a)=1$ gives the same criterion, provided the target $x$ can still be silent to $y$.

Use the [same constructions](Retained.lean) and the framework's [retained-meaning view](README.md). The change is to test all $x,y,a$ already present, including $B(x,y)=0$. The right side still computes both inputs to the final comparison. In particular, it retains a positive result from preparing $T_a y$ even if that final comparison is silent. The theorem concerns this evaluation. Skipping an unused preparation would change its record.

## The extra comparison

If $B(x,y)=0$, then $T_y x=x$ and $B(T_a x,T_a y)=0$. The left and right sets are therefore

$$
L=W\cup\{T_a x\},\qquad R=W\cup\{T_a x,T_a y\}.
$$

They agree precisely when $T_a y$ was already present or $x=y$, since the turn by $a$ is injective. In the six-site notation, take $W=\{12,23,45\}$, $x=45$, $y=12$ and $a=23$. The left adds nothing. The right makes $13$ preparing the actor. The set passes the earlier positive-input test because the only positive pair is isolated. A third meaning silent to both now exposes the difference.

Suppose $y,a$ compare positively and $y+a$ is missing. A third distinct meaning $x$ would fail the new comparison if silent to $y$. If positive to $y$, it would fail the [positive-input criterion](README.md) because the missing pair would have a third neighbour. Both failures use $B(y,a)=1$.

Conversely closure puts every product in $W$. With at most two meanings, any missing positive pair is isolated, so the positive-input test passes. For a silent input, a new $T_a y$ requires $B(y,a)=1$. Then $x$ cannot equal $a$ and must equal $y$. This gives equality in every case.

## Count and verification

In the [six-site census](CENSUS.md), the 203 closed sets correspond to partitions of the sites into cliques. The additional sets are exactly two meeting edges. Choose their common site in six ways and their two other sites in $\binom52=10$ ways. The total is **263**. This count is by hand.

[Silent.lean](Silent.lean) imports the unchanged retained programs. `Silent.valid` proves legality of both constructions. `Silent.iff_silent` proves the single-triple test above. `Silent.exact_test` proves both global equivalences without a finiteness assumption. It counts distinct present meanings, allowing arbitrary multiplicities in the underlying record. The [axiom log](Silent.log) comes from Lean 4.15.0 with warnings treated as errors.
