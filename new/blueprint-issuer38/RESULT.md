# Blueprint 38 • Who issues the turn?

**In the old example the writer supplied the sequence.** A legal word of station-1 offers refutes a quantifier over arbitrary offered words. It supplies its own example of an input, so it cannot establish autonomous repetition. If no service of any kind is given, take the empty continuation. No selector is needed for that countermodel.

There is a stronger test. Even if **only effective final turns may happen** and **one must happen whenever possible**, a new installation using the same dictionary can keep every served encounter identical on a shared resident and a split one. It changes the occupied grade on every effective step. There is only one possible effective address. Here is the construction and its exact local cost.

## From the returned grade to a unique positive cycle

Use three or more stations on a directed cycle. The launch $x$ and heads $d_i$ are charged and every distinct pair is hot under the alternating form $B$. The index belongs to the wiring. Each station has $d=d_i$, $v=d_{i-1}$ and the current grade $z$ of its own block. The native term

~~~text
M = turn(v,produce(z,produce(v,other(d,z))))
~~~

has value $o_i d_i$ with $o_i=p_i(1+q_i)$, $p_i=B(d_i,z)$ and $q_i=B(v,z)$. Expand the inner product. It vanishes for $q_i=1$. Otherwise its value is $v+d+z$, which meets $z$ exactly when $p_i=1$. The outer product then returns $v+d$ and the turn removes $v$. This derivation uses the binary profile product. Its zero output is permitted. All terminal actors below are charged.

Grant a first contact at **any** $i$. The whole touched block now has $a_i=x+d_i$. Other blocks have $x$. The head-hit vector on $a_i$ is the singleton $i$. Fresh blocks have all hits, so only station $i$ is marked on every partition. Applying the old station to its own mark is silent. Can we keep that unique name while making a positive turn?

**Sharp local obstruction.** Every profile expression in $d,v,z$ lies in their linear span, by induction over other, turn and binary produce. A positive final turn with actor $u=\alpha d+\beta v+\gamma z$ keeping the marker must keep both readings. Thus $B(d,u)=B(v,u)=0$, so $\beta=\gamma p,\ \alpha=\gamma q$. Then $B(u,z)=\alpha p+\beta q=0$. Contradiction. The result allows nonlinear choice of the coefficients. It concerns a single final turn preserving this marker, with no hidden scratch resident.

**One further held profile suffices.** Search over the prepared tags $a_j$. A different tag produces the grade $d_i+d_j$ from $a_i$. Its head hits are exactly $\{i,j\}$. The unique start of the run must remain $i$, testing also the placement in which all names share. This forces $j=i+1$. Every other choice either fails to move, changes the owner, or creates two owners. The measured [E](native/CarriersE.obl) and [U](native/CarriersU.obl) panels search every ordered pair.

Install $c_i=a_{i+1}=x+d_{i+1}$ as a held **value**. This is an additional input to each local term, computable from existing preparation, with a real distribution cost. It pairs hot with $a_i$ and with $b_i=d_i+d_{i+1}$. Turning by $c_i$ exchanges those grades. Both have exactly the same unique owner. For a nonowner the actor should be the current grade itself. No conversion of bits into profiles is needed.

~~~text
s = other(turn(z,M),M)
u = other(z,turn(c,s))
out = turn(u,z)
~~~

Here $s=o_i z$. Hence $u=z$ on all nonowners and $u=c_i$ at the owner. At a fresh site this rule alone stays quiet. It requires an initial grant. Alternatively attach the following fixed launch term at one distinguished head and replace the first argument of `other(z,turn(c,s))` there by $L$.

~~~text
L = other(d,produce(v,other(d,other(v,z))))
~~~

$L=d$ when $q=1$ and equals $z$ otherwise. It starts the marked root on $x$, then equals $z$ in both phases forever. This is a time-independent installation with a **paid initial asymmetry**. The subsequent address needs no action-word input on the effective transition relation.

## Exact interpretation

After the opening there is one effective final turn and it is always at the owner. Under maximal effective continuation the orbit is forced up to the occurrence of steps. Its service record on every static partition is identical, including the served actor, incoming and outgoing grade, final hit and any function of the served local calculation. Even the full panel of final hits agrees. This includes signed traces with matching launch signs under the declared lift. The grade period is two. Two forward positive signed turns by the same charged actor reverse sign, so the signed period is four.

This agreement does **not** include every possible local observation. For instance, after opening at 1, station 2 has $p_2=0$ if it shares and $p_2=1$ if fresh. Exposing its unserved input, intermediate work or idle actor can separate those worlds. The full future-test state with such probes is richer. For one block under the post-grant term, Swift Core closes 15 grades into eight states for the **hit panel only**, one cold state plus seven owners. It reports the phase collision. These are not eight global layouts.

The original Blueprint 37 station is unchanged in the historical control. Its repeated offer was silent at the final turn, with real internal work. Its theorem for maximal positive contacts survives. The positive cycle above uses **a different derived term and one additional held profile**. No recursive call, fairness, instruction pointer, transformation of a profile into a named port, or law of physical activation has been added. The pinned interpreter performs only the finite slots in [the E](native/OrbitE.obl) and [U](native/OrbitU.obl) experiments. The induction proves the claim for arbitrary continuations. See the [interpreter audit](engine/ENGINE.md), [Lean calculation](lean/Orbit.lean) and [Rust execution](rust/law.rs).
