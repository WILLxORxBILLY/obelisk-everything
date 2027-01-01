# Formal certificates for the centre

[Support](Congruence.lean) · [Incidence](Trade.lean) · [Defect](Readout.lean) · [Powers of two](Cycle.lean) · [Tape](Tape.lean) · [Sharp bound](Sharp.lean) · [Replay](replay.sh) · [Axiom log](lean.log)

## The theorem before a measure

Use arbitrary cases $X$, an old record $r$, and a declared family of deterministic partial actions. A missing transition is observable. A refusal that actually advances a controller must instead be a transition with a recorded refusal, as for E. Write $F(x)$ for the function on finite words returning the old record after each viable word and absence otherwise. Equality of these functions is the coarsest reusable refinement. The empty word recovers $r$. Prepending a letter gives a derivative of the same function, hence a consistent next class. Conversely, induction on word length forces any stable refinement to separate different future rows.

For finite $X$ a signed integer trade assigns positive and negative copies to cases. A trade vanishes at a reading when the sum in every fibre is zero. A trade of the form $[x]-[y]$ vanishes exactly on a hidden pair. A record covers a target iff every integer trade vanishing at the record vanishes at the target. One direction groups the finer sums. For the other direction a hidden pair with distinct targets already suffices. In particular reuse fails exactly when an invisible trade becomes visible on future classes. This uses the whole incidence record of a partition. An arbitrary linear moment panel may also have relations requiring more than two points.

For a given additive charge $w$ there is a $k$-symbol supplement which preserves zero charge in every refined cell and makes the old record reusable iff
$$
 \forall o,\quad |\{F(x):r(x)=o\}|\le k,
 \qquad
 \forall f,\quad\sum_{F(x)=f} w(x)=0 .
$$
For necessity, each row over $o$ needs a distinct symbol and a union of balanced cells is balanced. For sufficiency, enumerate the attained rows separately above each $o$. The joint record is then equivalent to $F$. This gives a cardinality bound and an abstract code. The Lean construction uses finite choice and makes no claim of an available circuit or acquisition. A supplement computed from $r$ alone never repairs failed coverage.

## What the entropy reading adds

Take a Boolean answer, positive declared weights and signed weights $w$ obtained by giving each weight its answer sign. The four outcomes depend on which signs are present. Coverage is equivalent to absence of a fibre admitting both, and to existence of a decoder. With the separate fair test on one opposite pair the unresolved entropy is one bit exactly for a collision. This is the A2 and J5 reading in the [pinned ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/joint-closure/LEDGER.md).

In a cell of mass $n>0$ and signed total $a$, the unnormalized F09 residual and conditional entropy in bits are
$$
 n-a^2/n,\qquad n\,h_2((1+a/n)/2).
$$
Both reach $n$ precisely at zero charge. Lean proves the total criterion and the same sharp supplement theorem with both maxima required. F09 equals the weighted squared deviation from the cell mean. It vanishes precisely at coverage, using positivity. Under refinement the loss is exactly the weighted sum of squared changes of means. Equality requires every mean unchanged. This is the scalar finite reading of the [signed operator calculation](../../rollback/lean/Geometry.lean).

## The 512 phases

The cyclic successor here is a specified control. A stable nonconstant record on $2^n$ phases must separate parity. Equal readings at opposite parities would repeat after an odd difference $j$ at all future steps. Since $j$ is coprime to $2^n$, multiples of $j$ then visit the entire cycle, making the record constant. This works for arbitrary record alphabets.

The binary digits of the integer in [Tape](Tape.lean), least significant first, are one for negative four-slide answers. The replay checks all 512 digits at every active address against both the original CSV and mask 51. Kernel reduction counts $(118,138)$ positive and negative on even phases and $(138,118)$ on odd ones. Under one credit per phase, parity therefore gives normalized residual $1-(20/256)^2=4071/4096$. Every nonconstant stable record has at most this residual. Equality holds exactly when its means are the parity means. Parity itself is stable. Neither the conditional maximum nor the counted shell survives such a nonconstant record. The shell proof uses the separate flat bill $r^2=36/49+(4/147)U$ and distinguishes its root $16/21$ from the balanced active value $1/2$.

Run `bash lean/replay.sh | diff -u lean/lean.log -` from the chapter directory with `MATHLIB` pointing at the prepared Mathlib checkout in the log. The run audits 46 theorems with warnings treated as errors. The checked finite tape theorem uses kernel reduction. Neither historical execution nor a scheduler follows from any of these certificates.

The [boundary proof](Boundary.lean) pulls the visible run exits through every stable refinement. A single nonzero exit charge refutes simultaneous cell balance.
