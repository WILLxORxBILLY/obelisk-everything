# Physical boundary and an operational error law

## What the algebra forces

In the model of [Theorem](Theorem.md) the raw occupation table is exact and the device returns each sharp input to its own named mode. A closed linear isometry on these modes, the report and a common finite memory then has the stipulated form. Indeed each basis input must factor from its private update because the returned basis ket and report are sharp. For fixed occupations this map preserves inner products on memory, hence is unitary in equal finite dimensions. Stationarity requires the same four maps at every visit. A fresh bath or a private clock needs its own accounting. The controller uses neither a hidden measurement nor a primitive coherent gate on the payload during preparation.

An internal change of coordinates is harmless. For any unitary frames $S_j$, updates $S_j U_{ab} S_{j-1}^\dagger$ telescope along the entire packet, provided the frames are common to histories of the same public record. A common spectator unitary at each step also factors. More generally all that is needed is that on each public branch the three used packet maps land in the good tensor power in the installed sign frame, with the outputs isolated. The [earlier horizon theorem](../26/Boundary.md) applies to the complete adaptive packet treated as one stationary issuance. With persistent dimension ceiling d and initial rank floor k, exact zero marginal bad-event laws through $d-k+1$ positions suffice for every future packet. This follows by taking the increasing span of the supports of successive unread memory states. It grows by at least one dimension until invariant under all Kraus operators. A positive effect of zero expectation kills the whole support. A cyclic classical counter initially uniform on the first k levels and bad only on the last delays the first nonzero law until exactly that horizon. This certifies a support property under the stated interface. It does not infer the dimension ceiling.

### A packet with more public labels

The same method works if a larger apparatus offers fresh binary histories with m possible public labels, with one fixed pair of hidden two-by-two updates per label. Require the same opening, balanced two-contact revisit and repair operations, and no hidden history-dependent tag on revisits. This is an abstract extension of the access model. Issue balanced pairs until the first repeated label. It occurs by opening m+1. Earlier blocks before the first instance of that label factor to the right for fixed occupations. For k intervening blocks replay all k original pairs in chronological order as one operator E. The proof works separately on each of their joint occupations. The total is at most $2(m+1)+4+4(m-1)=6m+2$ contacts per packet, using two extra two-contact visits to the matched blocks and two replays of the intervening pairs. Adjacent matches can take the shorter route. Three packets therefore cost at most $18m+6$. With one label use the six-contact adjacent route throughout. This extension uses exactly the same two-dimensional determinant identity.

## Exact error law with a free optional randomization

Suppose only the repeated-bit support and isolation survive imperfect preparation. Assume independent payload, ideal downstream pair operations and a fixed correctly oriented code. The packet signs can be arbitrarily entangled across packets and with the device. Write p(w) for the diagonal of the joint six-sign state in the G basis, averaged over all public preparation records after routing. Let f be the Boolean output sign of the [decoder](triad.py).

Before data conversion apply the identity or the full four-left flip to the selected block with equal probabilities, forgetting the choice. One independent fair bit is available by a sharp measurement of a fresh Bell pair. This has bounded cost and is unnecessary in the exact construction. The flip has eigenvalues $+1,-1$ on the two sign states. The step therefore dephases the survivor in its sign basis. Its wrong-sign probability is exactly
$$q=\sum_{w:f(w)=1}p(w)\ \le\ \Pr(ab\lor cd\lor ef)\ \le\ \sum_{j=1}^3 p_j(11).$$
Indeed the join and read maps are injective on compatible sign assignments given the tag. Residual distinct assignments stay orthogonal up to the final trace, so the diagonal agrees with the classical decision on the original sign distribution. Each sign measurement is complete. Even without randomization this formula gives the diagonal. The two signs of the selected cat differ by the relative sign of the quartic term in the return map. Thus the twirled data instrument is exactly the ideal instrument followed by a classical answer flip with probability q, leaving the projected payload intact. Its half diamond distance from the ideal instrument is **q**. The mixture gives the upper bound, and a definite-parity input distinguishes the two record distributions with total variation q. This addresses the delivered instrument after internal flags are discarded. Without randomization, tracing a near-pure resource against the ideal one gives the weaker general bound $\sqrt q$ by pure-state fidelity and contractivity.

### A quadratic bound under coherent drift

Keep the occupation controls exact, but at each reached contact allow an operator-norm deviation at most $\epsilon$ of each conditional unitary from the fixed ideal quadruple in a common moving frame. This permits public-history dependence. Condition on the packet's opening reports and earlier public history. The report probabilities are unchanged and the normalized vector consists of orthogonal fine histories with their usual equal amplitudes. Each n-contact product differs from its ideal counterpart by at most $n\epsilon$ by telescoping. Orthogonality of the retained fine labels gives the same bound on the vector norm including all unused labels and arbitrary references. The ideal bad component vanishes even for the actual incoming memory state. Its actual squared norm is at most $n^2\epsilon^2$. Average over the exact route law and sum over three packets. The optional dephasing yields
$$ \tfrac12\|\mathcal I_{\rm out}-\mathcal I_{\rm ideal}\|_\diamond
\le \min\{1,3(36/2+64/4+196/4)\epsilon^2\}
=\min\{1,249\epsilon^2\}.$$
This estimate assumes ideal decoding, conversion and independent payload. An arbitrary small probability of a classical apparatus fault or a linear error in the final data operation need not obey the squared bound. The constant is an upper bound.

## Sharp failure of this construction at dimension three

In both sectors use $A=\operatorname{diag}(1,1,-1)$ and $B:e_0\mapsto e_1\mapsto e_2\mapsto e_0$ with initial memory $e_0$. This is a closed stationary reversible device. A balanced visit advances the hidden index once. In a forward visit starting on level j, the sign is minus when $j=2$ for bit zero and when $j+1=2\bmod 3$ for bit one. In a reverse visit the roles interchange. The relative signs therefore add modulo two separately for each live block. The retained signs and next levels are

| Start | Direct | Tail | Gap |
|---|---|---|---|
| 0 | 11 → 0 | 11 → 1 | 00 → 1 |
| 1 | 11 → 1 | 00 → 2 | 01 → 2 |
| 2 | 00 → 2 | 11 → 0 | 01 → 0 |

Starting at zero, all three direct packets alone force a wrong answer with probability mass 1/8. Summing all route paths gives **q = 29/32**. [witness.py](witness.py) independently finds the signed permutations, expands every occupation path, checks factorization and sums all 216 report triples. This is a counterexample to extending this compiler with the dimension promise removed. It is no lower bound against different qutrit programs.

## The physical gap

The native truth table still admits an implementation that reads both occupations, stores a fine record, and publishes their XOR. Every pure refinement of that device with the free tools leaves a paired state from paired inputs. A four-mode cat has no sharp endpoint pair, and a successful coherent comparator on halves of Bell pairs would produce one after correction. Thus the bare table cannot force a coherent comparison at any deadline. Finite sampling of a successful device also cannot exclude a larger hidden clock that leaks only later. Finally, moving a state to a spare and back inside inaccessible time intervals preserves every input-output map. Literal continuity of the body requires independently located interventions. The protocol returns the named data wires, without claiming a private reset, an authenticated material trajectory or hardware execution.

### The exponent two is optimal for this error model and circuit

Use the same two unit quaternions $(1+2i,1+2j)/\sqrt5$ in both sectors. On direct packets the four weights in binary order are $(3577,10000,2048,0)/15625$ for every incoming private state. The signed sums are real quaternion multiples of a common scale and therefore have scalar squared norm. On the first contact of the first packet only, multiply the conditional update for first occupation one by $e^{i\theta}$. The distance is $\epsilon=2|\sin(\theta/2)|$. This is a phase gate on x. It mixes the two x signs with off-diagonal magnitude $\epsilon/2$. The direct-packet mass on 11 is now exactly $(16/25)\epsilon^2/4$ because its initial amplitude vanished. Require both first packets direct and the second pair 01. Its probability conditional on that second opening type is $16/25$ on every memory input. The controller sees a different first sign, reads a=1 and returns the wrong b=1 regardless of the third packet. Thus
$$ q \ge \tfrac14(16/25)^2\epsilon^2/4=16\epsilon^2/625.$$
The direction of the perturbation matters. A constant phase on that same update across all calls would cancel by the balanced counts. No minimax lower bound over all alternative protocols follows.
