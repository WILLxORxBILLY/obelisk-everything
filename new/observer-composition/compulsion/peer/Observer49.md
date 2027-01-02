# 49 · The comparison is the write

[Interactive lab](elementary/index.html) · [Mathematical plates](elementary/evidence/plates.pdf) · [Lean](elementary/Signal.lean) · [Native words](elementary/controls) · [Checks and sources](elementary/ATLAS.md) · [Publication](releases/README.md)

**Yes, inside the encounter.** An enacted F18 turn evaluates a comparison and writes its value directly into another relationship of the very same recipient. That relationship is already the enabling condition of an ordinary next turn. There is no separate observation, transport of a bit, copy of the old recipient or ninth resident in this construction.

**No, as an unconditional certificate of execution.** A scalar relation has a value whether or not any particular turn ran. Neither activation nor material provenance follows from its value. Two effective turns can certify a specific causal dependence on the original eight, with no separately retained intermediate grade. Allow just one more effective turn and an identical ordered exit can have a different cause.

## 1 · Identity at the elementary operation

Use a binary grade space with symmetric alternating bilinear comparison B. The offered action is $y'=T_x(y)=y+B(x,y)x$. This is the grade rule of the installed language. No positive trace, phase convention, scheduler or external measurement is used. For any third resident z write

$$c=B(x,y),\qquad h=B(x,z),\qquad t=B(y,z).$$

**Elementary theorem.** The action on these three incidences is exactly

$$\boxed{(c,h,t)\longmapsto(c,h,t+ch).}$$

Indeed $B(x,y')=c$ by alternation. Neither x nor z changes. Distributivity gives $B(y',z)=t+ch$. The same equality holds simultaneously for every other z. The comparison table of the entire roster is updated by commuting controlled-controlled flips that share the first control. The three-bit restriction is the Toffoli permutation. Correlated bits remain correlated. A faithful representation of this gate on a quotient is not an unrestricted three-wire interface.

In particular, when $h=1,\ t=0$,

$$\boxed{B(y',z)=B(x,y).}$$

This is an identity of an output incidence with the answer. An offered $y'\to z$ changes z exactly on a positive answer. The acting incidence $B(x,y')$ alone would tell the same value even after omitting the first turn. The new incidence has a stronger property.

**Causal test.** Hold the initial triple and second opportunity fixed. The response of the second turn differs between execution and omission of the first exactly if $ch=1$, where response means hit versus silence. Execution enables an otherwise silent response exactly if $(c,h,t)=(1,1,0)$. Reverse polarity gives inhibition at $(1,1,1)$. These conditions follow by comparing t and $t+ch$. For a data channel required to transmit either value of c at fixed h,t, $h=1$ is necessary and sufficient. Direct transmission requires $t=0$. There is no such requirement for accidentally correct values on a restricted input fibre.

Only the first operation is needed to establish the receiving relationship. Actually using it is a second opportunity. This distinction between an incidence and its compulsory use is essential. In particular, the language's literal scalar `compare` and grade-valued `turn` remain differently typed.

### The actual eight

Use [48's two openings](REPORT-48.md). The E comparison row masks are $22,41,73,134,97,146,148,104$ in binary coordinates with least significant bit first. E begins with the eight unit vectors. U replaces the first four by $(14,13,11,7)$. Both contain the following mechanism on the first three grades. The names below display a witness. The later recognition test receives no such names.

| Bank | Before | After first turn | After second | After restoring y |
|---|---|---|---|---|
| E | 1, 2, 4 | 1, 3, 4 | 1, 3, 7 | 1, 2, 7 |
| U | 14, 13, 11 | 14, 3, 11 | 14, 3, 8 | 14, 13, 8 |
| Incidences | 110 | 111 | 101 | 101 |

Here the last row needs care. After the second turn the comparison $B(x,z')$ is zero, while $B(y',z')$ is one. The third turn restores y and leaves the two displayed incidences unchanged in this example. Omitting the first turn leaves the original $y\to z$ silent.

The actual two-turn data path of [E](elementary/controls/EIsolated.obl) and [U](elementary/controls/UIsolated.obl) is

~~~text
v0 = turn(p0,p1)
v1 = turn(v0,p2)
~~~

The succeeding measurements in those files are independent audit taps. No audit value enters either turn.

### Restoring the first recipient

Apply $x\to y$, then the current y into z, then x into the current y. The final tuple is

$$ (x,y,T_{T_x(y)}z). $$

Reapplying the word restores the literal input. The final incidence triple is $(c,h,t)$ if $c=0$ and $(c,t,h)$ if $c=1$. For the third component expand $B(y,z')=t+c(t+ch)$ and for the second use $B(x,z')=h+c(t+ch)$. This is the controlled swap, or Fredkin permutation, on the three comparisons. In particular the final $B(y,z')$ records the answer for a prepared $h=1,t=0$. The ambient z may change even when its two displayed bits do not. This is why full grade checks matter.

**Sharp length.** On the eight possible comparison triples, any one directed turn exchanges 111 with one of 110, 101, 011 and fixes the rest. These star transpositions generate exactly the symmetric group on those four points. The controlled swap interchanges two leaves while fixing the centre. One available transposition cannot do that and two have even parity. Three suffice. This lower bound concerns only turns within the triple with fixed bit positions. The [checker](elementary/proof.py) reaches all eight input triples on fixed positions in each bank with at most three preparatory turns in E and two in U. The native checks include those preparations. The [18 Lean declarations](elementary/evidence/lean.log) prove the algebra, causal tests, echo and terminal-pair criterion independently of that search.

## 2 · Can the encounter select the next resident?

Sometimes it gives multiple equally legitimate receivers. For a positive ordered pair x,y, let $Z$ contain every *other occupied* grade z with $B(x,z)=1$ and $B(y,z)=0$. The same offered turn enables every member of Z.

| Opening | Positive directed pairs | Two possible receivers | No such receiver |
|---|---:|---:|---:|
| E | 24 | 24 | 0 |
| U | 40 | 32 | 8 |

The eight exceptional U pairs have the same neighbours outside the pair. All four other incidences with the actor that can change switch off. For every nonempty Z an opening automorphism fixing x and y exchanges its two members. **No permutation-equivariant deterministic rule chooses one of them** from this input. The same symmetry constrains the exit since the update commutes with any such automorphism.

Even synthesizing a single invariant linear combination of the six spectators fails here. Independence makes its coefficients constant on each orbit of the pointwise stabilizer. Every orbit sum has equal pairings with x and y, as the [finite proof](elementary/proof.py) checks on all 64 directed opening hits. The equality persists under addition. Actual first contact can enable an entire family without nominating its next member. Distinct subsequent contacts can resolve that freedom when they occur.

## 3 · An ordered causal history in one anonymous exit

Here is the stronger result about a **realized** continuation. Assume either of the two opening classes up to arbitrary relabelling and isometry. Allow arbitrary directed contacts on distinct residents. Assume at most two effective writes since opening. Permit any number of silent opportunities or waits. Receive only the final live multiset in its common comparison algebra. The opening chart, order, slot identities, requested commands and intermediate state are absent from the decoder.

Call a history forward if its effective contacts were

$$x\to y,\qquad y'\to z,\qquad B(x,y)=B(x,z)=1,\quad B(y,z)=0.$$

The reverse use of the new incidence instead has $z\to y'$. This changes which grade is written.

**Terminal theorem.** The sorted degrees of the final comparison graph give a necessary and sufficient test. Read each string as eight separate degrees.

| Opening | Forward use | Reverse use | Forward histories | Reverse histories |
|---|---|---|---:|---:|
| E | 22334455 | 22334444 | 48 | 48 |
| U | 24444455 | 24444556 | 64 | 64 |

For a forward exit the actual three involved grades, in causal order, are themselves recoverable from the final stock, without any coordinate carried across the gap. Undo is an equivariant composition on that same stock.

**Finite proof.** For each bank generate one representative of no change and every directed positive edge from the opening. Repeat that operation at each ensuing cut. This enumerates 721 and 1,617 effective-or-idle histories respectively. Compare the degree predicate with the definition of the two orientations, evaluated on the actual earlier operands, on each history. The remaining 625 and 1,489 cases match neither row. As a separate check include every silent ordered pair explicitly along with idle at each position, giving $2\cdot57^2=6,498$ cases. The [enumeration](elementary/proof.py) also finds one orbit per bank of forward histories. The terminal comparison automorphism group has size one for E and two for U. In both cases every member fixes all three participating grades. The following constructive decoder removes any reliance on arbitrary canonical naming.

### A single comparison after forming operands

Write V for the unordered final roster. Define

$$s=\sum_{v\in V}v,\quad p=\sum_{\deg(v)=2} v,\quad
L(a)=\sum_{v\in V} B(v,a)v.$$

Then an exact common test is

$$\boxed{\quad B(Lp+L^2p,\ s+L^3s)=1.\quad}$$

This single incidence is positive exactly on the forward histories above. The preparation is real work. A grade circuit can compute p without a scalar observer. For each v start with three grade accumulators $(v,0,0)$. For another grade w use $\Delta_a(w)=T_a(w)+w$ on each accumulator a. Add the resulting pulse both to the same accumulator and to its successor when one exists, using the old values in parallel. Induction gives v at the index equal to the number of hits seen, or three zeros after overflow. Early unreachable positions can be omitted. The second-index output gives the required term. Sum over v. Both p and the applications of L are order independent.

Put $q=(s,p,Ls,Lp,L^2s,L^2p,L^3s,L^3p)$, and let $[m]$ sum its components selected by a little-endian binary mask. The common test is $B([40],[65])$. The decisive cases can also be split as follows.

| Positive comparison | Current x | Current $y'$ | Current $z'$ |
|---|---:|---:|---:|
| $B([4],[162])$ | [201] | [164] | [134] |
| $B([34],[65])$ | [49] | [30] | [2] |

Each comparison vanishes off its own forward class. On the representative 01 then 12 the moment lists are
$$
 (253,9,211,144,164,13,177,221),\qquad
 (242,8,35,131,171,87,78,142).
$$
The mask equations give the three current grades in the table of §1. Every other positive case follows by transporting the same calculation. Testing all six attained moment Gram tables proves the rejection cases. Testing all 32,385 pairs of distinct nonzero masks finds 1,104 exact single-comparison tests. The smallest sum of the two required walk depths, counting each sequence from s or p once and sharing prefixes, is five. This is sharp for linear combinations in this eight-moment family. It is not an unrestricted price bound on acquisition.

Gate the two sets of masks by their respective comparisons using the [two-turn relay of 48](REPORT-48.md). Sum the gated results positionwise. In a rejected case all three grades vanish. In an accepted case act with $y'$ on $z'$, then x on $y'$. The native inverse addresses both destinations by grade equality against the delivered basis. For a difference a, all $B(a,v)$ vanish exactly when $a=0$ on this full nondegenerate span. The program gates by these tests over every candidate. No location label is supplied. Both updates use the appropriate original incoming address tests, and the distinct affected slots allow their per-slot evaluation. [EBirth](elementary/controls/EBirth.obl) and [UBirth](elementary/controls/UBirth.obl) take a scrambled exit, return the participants and restore the opening in that same scrambled order. The inverse clears the live evidence unless something else carries it.

### No clock is inferred

The two-write bound is a promise on effective history, independent of elapsed time. A different conditional test permits any number of effective writes but requires every successor to act outwards on an incidence made positive by the immediately preceding write. Include all possible first hits and every allowed successor, with no restriction on revisiting residents. The complete positive prefix counts in E are 24, 48, 96, 48 and then zero. In U they are 40, 64 and then zero. The same forward degree test recognizes length two in this entire alternate service. This is an exhaustive termination proof for the stated orientation on the two banks. There is no requirement to take any step. Neither this successor restriction nor the two-write bound is a primitive law.

## 4 · The sharp obstruction

On every initial triple with $(c,h,t)=(1,1,0)$, the paths

$$
 01,\ 12
 \qquad\text{and}\qquad
 02,\ 12,\ 01
$$

end in exactly $(x,x+y,x+y+z)$. In the first, $x+y$ is actually used as actor on z. In the second, z first becomes $z+x$, which y now hits, and only at the very end is $x+y$ formed in the second position. It never acts. Both paths are entirely positive. The original **ordered**, full eight-grade exit is identical. Prepend the silent 12 to the shorter path if the number of opportunities must agree. This proves sharpness against one extra effective write even with an exact terminal snapshot. [E detour](elementary/controls/EDetour.obl) · [U detour](elementary/controls/UDetour.obl).

If no resident may be written twice, the positive path 01, 10, 13 hits three different destinations on both banks. It has the same anonymous terminal table as the forward witness under $(23)(45)(67)$. No predecessor's newly enabled outgoing contact is used immediately in that path. Even restricting to a simple directed walk is insufficient in E, by 01, 13, 35. These failures concern the anonymous graph. The first detour is stronger and needs no relabelling.

**Exact obstruction for a bare pair.** Let P be the allowed ordered starting pairs, with both idle and application of the turn available. A function of the terminal pair alone identifies a performed positive turn against idle and misses exactly when

$$
 (x,y)\in P,\quad B(x,y)=1\quad\Longrightarrow\quad (x,T_x y)\notin P.
$$

Otherwise the same exit is an admitted idle start. Conversely the decision “the terminal pair lies outside P” then works. This fails even on the promise that every starting pair is positive. [Lean proof](elementary/Signal.lean). In the unconstrained case any genuinely identical exit supports identical future replies under the same continuations. Choosing a longer interrogation cannot recover a discarded difference.

This settles the physical question. The forward theorem refers to the actual roster. If a second process may supply every argument in its place, substitute an isomorphic copy enacting the successful word while the designated process idles. Every subsequent term, test and inverse on the supplied channel is identical by induction. The [detached execution of 48](attachment/controls/ESplit.obl) demonstrates this obstruction on the longer signed return. Even without a second supply, the three-turn detour already defeats unconditional historical inference. Finally a world can stop immediately after the first update. All the conditional equations still hold. The compulsory second event cannot follow from them.

## 5 · What is settled

* A **comparison as a value** is a relation among the grades.
* **Receipt as a change of relationship** can be the very same elementary turn. In the clean case the next contact uses exactly that answer.
* **Causal proof** needs a distinction surviving in the jointly available evidence. The anonymous exit of the two-write experiment provides it. The third write destroys the implication in the unrestricted class.
* **Actual enactment** needs a law requiring an enabled action to happen. No such law is used or derived here.

[Origin 85](elementary/peer/Origin85.md) already proves the edge update, the three-role stopping example and an eventual ring theorem under a different successor condition. [Origin 86](elementary/peer/Origin86.md) uses one occupied dependence and a signed return condition to select a direction. All eight original independent grades stay independent under ordinary shears. The held dependent child in that test is a genuine extra resource. Here one parent is actually updated, and a new comparison can be used directly. [Lincoln's fork](elementary/peer/Places.md) also gives an act testing silence. What this report adds is an exact ordered historical inverse and a short, identical-exit obstruction for the same live comparison mechanism. The Boolean permutation is an algebraic identification. Neither a universal computer on unconstrained bits nor quantum measurement follows.

[Full operational costs, native controls, formal scope and reproducibility](elementary/ATLAS.md)
