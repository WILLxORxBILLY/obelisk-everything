# A single finite suffix suffices

The [persistent-pair proof](THEOREM.md) quantifies over unbounded future contexts. We can replace its obstruction by **one finite experiment** in the same minimization. It names neither a pair of prefixes nor the meaning of a successful distinction.

## The experiment

Form the directed cube on the $2^n$ grades with one outgoing arc per letter at each vertex. Both directions are included. It is connected and balanced. Take one Euler circuit from zero and retain its letter sequence $E$. One exists by following unused arcs until return, splicing further circuits at visited vertices until all arcs are used. Its length is $n2^n$, minimal for covering all directed arcs. [Tour](tour.py) constructs it deterministically from the grades alone.

Supply the same one spatial bit, appends and forward shortest frame changes as in the word theorem. Require just

$$|\{R(wE):w\text{ any word}\}|>2^n.$$

Equivalently **some** pair with equal initial grade is still distinct after $E$. A test for real observational content uses the number of *future answer classes* at the exit of the experiment. In that version there must be some allowed downstream observation beyond pure grade if this inequality is ever to hold. The additional requirement is a single strict inequality on residual capacity. Imposing capacity on unused hardware instead measures storage bookkeeping.

### Theorem

Among finite reachable records in this formulation the minimum is $2^{n+1}$, with exactly the signed quotient in [the word theorem](THEOREM.md). This remains true replacing the experiment by the weaker demand that **each grade admit a pair separated by each specified outgoing letter**, where the pair can vary with the letter. These tests do not require invariance of distinctions under a change of frame.

**Proof.** Grade is visible as before. Pick two equal-grade prefixes still distinct after $E$. They remain distinct after every prefix of $E$ by determinism. Translating the circuit by their common initial grade visits every directed arc. Thus the weaker local property follows. It costs at least two states at every grade. At equality each outgoing letter takes the two states at its source to distinct states at its destination, so every $A_i$ is a permutation.

Fix $j$. The image $P$ of $S_j$ contains the blank and is closed under appending $j$ as well as under each supplied spelling of $i\ne j$. Because $A_j$ is a permutation on a finite set, $P$ is also closed under its inverse. For the spelling $ij$, append $ij$ then invert $j$. For $ji$, invert $j$ then append $ji$. Both put $P$ inside itself under $i$. All states are reachable by appends, hence $P$ is the whole record set. Each substitution is therefore a permutation too. The square-invariance proof now applies unchanged. Conversely all the signed actions are bijective, and every such circuit preserves every within-grade separation. This proves attainment and uniqueness.

Equivalently the local premise is **no outgoing append is constant on an entire grade fibre**. Failure gives an immediate countercertificate to the signed quotient. For the given experiment, threshold $2^n$ would admit pure XOR, and $2^n+1$ already forces the full doubled alphabet at minimum. This is a sharp integer threshold. No optimality of the circuit length among all possible experiments is asserted.

### Separation from permanent memory

Larger machines can pass the one-circuit test while admitting a universal reset. Keep the grade and a counter of word length saturated at $M>|E|+2$. Length by itself does not support substitution. Instead keep **the entire word below length $M$**, and only grade once saturated. Every substitution is nonshortening. Thus everything descends. The blank and $11$ still differ after $E$, yet appending any $M$ letters erases all within-grade distinctions. To show that the local premise too can coexist with reset, choose $M>n+4$. At any grade take an increasing representative and the same word followed by $11$. Every one-letter extension is still short.

Even splitting every fibre is insufficient on its own. With right spellings, at grade zero split empty from nonempty. At every other grade split by whether the last letter is 1. Both classes exist by padding. Under an append the output is fixed by old grade and letter. Under $S_j$ the target grade is known and the empty flag is preserved at zero, while every substituted nonempty word ends in $j$. This reachable $2^{n+1}$-state machine passes all the forward rules and fails the local test at every arc. It has no surviving square bit.

### Native instance and price

The [native circuit](data/Tour.obl) carries the blank and $11$ through the same **2,048 appends each**. Both prefixes have grade zero, and the final signed readings differ. This tests one explicit witness in the signed implementation. The proof derives the result without guessing those prefixes. A laboratory test would have to pay for source preparation, a means of selecting two prefixes, observation of a residual distinction, the full common input, and all state maintenance. A preselected pair failing to separate does not by itself refute an existential condition. For an arbitrary finite transition table one can instead propagate the set of reachable states through $E$ and count the image, with at most $|R|\,n2^n$ table lookups plus reachability and deduplication.
