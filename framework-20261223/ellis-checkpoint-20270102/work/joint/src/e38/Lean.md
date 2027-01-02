# When every exhaustive order agrees

[Formal source](Cuts.lean) · [Fresh replay](replay.sh) · [Axiom reports](lean.log)

## The contract

Take a fixed family of compulsory events with a precedence preorder. A cut is a finite set containing every predecessor of every member. Assume there is one increasing sequence of cuts exhausting the events. Give each event a nonnegative exposure $w$ and a real discrepancy $d$. Write $W(I)$ and $D(I)$ for their sums over a cut $I$. Assume arbitrarily large exposure is possible. Every exhaustive sequence then reaches every exposure threshold.

For example, an event reporting a binary sign $s$ contributes $ws$ when testing fairness. To test a share $p$ for a particular report, use $w(1_{\rm report}-p)$. Restrict exposure to a cell when testing conditional fairness there. The diverging exposure premise must hold for that cell.

## From one bad cut to one bad chronology

**criterion** in [Cuts.lean](Cuts.lean) proves that $D/W$ vanishes along every exhaustive increasing sequence iff for each $\epsilon>0$ there is a threshold $M$ beyond which all finite cuts satisfy $|D|\le\epsilon W$. Equivalently, for each $\epsilon>0$ there is one integer $k$ such that
$$
 |D(I)|\le\epsilon W(I)+k
$$
on every cut. No per-event bound on discrepancy is required for this equivalence.

The additive formulation is crucial. If it fails, start with any finite required past $P$. Adjoining it to a bad cut reduces the excess by at most $\sum_{x\in P}(|d(x)|+\epsilon w(x))$. Choose a violation larger than this cost, then adjoin $P$. Repeat with the preceding cut and the next piece of a fixed exhaustion. The resulting nested bad cuts contain every event eventually. The proof never chooses frequencies. On a partial order permitting every legal serialization, order each finite difference by repeatedly taking a minimal remaining event. This last argument turns the nested witness into a single-event chronology. It requires that legal execution has no further restrictions.

## An exact matching test

For integer reports write $d=a-b$ with $a,b$ nonnegative integer counts, and let $t$ be integer exposure. Assume each event has finitely many predecessors including itself. **matching_iff** proves that $A(I)\le B(I)+k$ on every cut is equivalent to one injective assignment of all $a$ tokens to distinct $b$ tokens at the same or preceding events, with $k$ additional shared exception slots. Indeed, for a finite set of demands take the union of their causal pasts. That cut gives Hall's inequality for those demands. Mathlib's Hall theorem for finite neighbourhoods supplies one assignment on the entire event set.

**account_criterion** tests vanishing discrepancy without quantifying over orders. For every positive integer $n$, require a finite $k$ and two injections as above, using demands $na$ against capacity $nb+t$ and, separately, $nb$ against $na+t$. These are exactly the two inequalities $n|D(I)|\le W(I)+k$. One may clear a fixed rational denominator in a target share. The two injections are mathematical certificates and need not coincide or be produced online.

## A sharp test for freely ordered blocks

A roof $R$ of $I$ consists of maximal events that can be independently removed. **roof_bound** compares the cuts obtained by removing the positive or negative roof terms. Their discrepancy difference gives
$$
 \sum_{e\in R}|d(e)|\le 2(\epsilon W(I)+k).
$$
Hence every exhaustive order agreeing implies that roof variation is negligible. **layer_iff** gives a converse for blocks whose new events form such a roof, with every cut lying between two block endpoints. For $|d|=w$, every order is fair iff the completed discrepancies vanish relatively **and** the latest block's exposure vanishes relative to the completed total. If both fractions are at most $\eta<1$ at a block end, any intervening cut has relative discrepancy at most $2\eta/(1-\eta)$.

These tests assume compulsory events, admissible cuts and a declared readout. Neither progress, physical attachment nor a sign reference follows from them.

## Replay

Set `MATHLIB` to a prepared Mathlib checkout at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` for Lean 4.36.0 and run `bash replay.sh | diff -u lean.log -`. The script compiles a fresh copy with warnings fatal. The 20 axiom reports use only `propext`, `Classical.choice` and `Quot.sound`.
