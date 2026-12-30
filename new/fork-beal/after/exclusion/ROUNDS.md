# 1. Can a larger exclusion alphabet simulate a smaller one?

[Contract in report 04](../sensitivity/COLOURS.md) · [Conflict](Conflict.lean) · [Reserve](Reserve.lean) · [Stages](Stages.lean)

## 1.1 Direction and access

$D_m$ asks for one wrong colour out of $m+1$. The sampler is an **explicit** circuit. It has at least half nonblank seeds and all nonblank outputs agree. With $1\le j<m$, $D_j$ implies $D_m$. Postcompose the sampler by the fixed surjection from the larger alphabet onto the smaller taking $i$ to $\min(i,j)$, preserving blank. A returned index in $[0,j]$ itself works on the original input. This call is legal. In the reverse direction we can rule out the following kinds of reductions, unconditionally.

Use $J=j+1$ possible source colours. The unknown table $H$ on $N=2^n$ addresses returns blank or one fixed source colour with at least $N/2$ nonblanks. A deterministic controller has a known input circuit consisting of the table gate on its seed. It sees the full description of that **oracle circuit**, can read table entries directly and can submit arbitrary explicit target circuits with table gates to an exclusion oracle. They may adapt addresses within a seed computation, but may not embed the exclusion oracle itself. Each seed reads at most $s$ table entries. The answers must work for **every** choice of legal exclusions, with arbitrary in-alphabet replies when a target fails. Repeated identical queries receive the same answer. More general tasks covered by the same proof include outputting a list of fewer than $J$ candidates guaranteed to contain the source colour. Such a list would give an exclusion.

Write $D$ for the total number of direct probes and $T$ for the total number of distinct target queries allowed. Use worst-case bounds over the transcript tree, truncating clocks as necessary. A round consists of a batch fixed before seeing its exclusion replies. Direct probes can be adaptive between batches, including before the first and after the last.

1. **Any number of rounds.** Suppose every target has at most one nonblank colour for every legal source and every admissible history. It can fail density, even be entirely blank. No reduction succeeds if
   $$D+JT s^2+2s\ \le\ N/2.$$
2. **No promise discipline on targets.** Allow arbitrary conflicting target colours too. For at most $r$ rounds of at most $b$ new targets each, put $A=Jb(2s+1)$, $C=D+2sT+s^2$. No reduction succeeds if
   $$(A+1)^r C\ \le\ N/2.$$
   In particular any polynomial-resource success in this model requires $\Omega(n/\log(n+2))$ adaptive batches with unrestricted targets. If $C=0$ the transcript can always be shared.

These are lower bounds on specified oracle reductions. There is no conclusion that an ordinary circuit of length polynomial in $n$ has a hard-to-read colour, or even that different $D_m$ have different truth values. A reduction exploiting the particular implementation of an exclusion function is also outside this universal-reply model.

## 1.2 Trace lemma

Keep a common set $B$ of forced blank addresses, replying blank to direct reads. Consider one target and one proposed source colour $a$. Treat the source as a membership table for this colour. A nonblank target trace specifies a seed, its output and the sets $P,M$ at which that run read $a$, blank respectively. Their union has size at most $s$. Replaying those answers suffices for the identical path by induction through the circuit. Take traces respecting the current blanks. Two differently coloured traces conflict if one demands $a$ where the other demands blank.

If all pairs of different colours conflict, at most $s^2$ further blanks suffice to leave at most one possible colour. At residual width $w>0$, select any two live traces with distinct colours. Their remaining footprints intersect since a live positive demand cannot be in $B$. Blank both footprints, adding at most $2w-1$ addresses. Every surviving trace differs in colour from at least one of the two, so its residual width falls by at least one. At width zero distinct colours cannot remain. Sum the odd integers. This is [`stabilize` and `traces`](Conflict.lean). This use of incompatible certificates is related to the classical decision-tree certificate argument, for example Nisan, [CREW PRAMs and Decision Trees](https://www.cs.huji.ac.il/w~noam/crew.pdf), §2, and Buhrman and de Wolf, [survey](https://homepages.cwi.nl/~rdewolf/publ/other/tcs.pdf), section on certificate complexity. We charge an adversary's forced blanks, with no requirement that the adversary find traces efficiently.

For part 1, two compatible traces with differing colours would extend jointly to a legal source by filling all other cells with $a$. At most $|B|+2s$ blank cells are required. Earlier responses are still valid on every such extension, by induction. This contradicts the one-colour hypothesis. Stabilize each of the $J$ worlds in turn, enlarging the **same** blank set. Restrictions never introduce new traces. There are at most $J<m+1$ forbidden replies. Choose a spare one, valid for every future extension in every world. At the end fill all unforced cells with whichever colour the controller excluded. Density holds and that answer is wrong. Cached repetitions change nothing.

## 1.3 Allowing illegal calls

Here differently coloured traces may be compatible. Use a collision to make the target fail, so any answer is legal. The choice of cells supporting this collision must survive **future** probes. Committing positive cells immediately would let the controller read them.

Let $W_0=0$ and $W_h=(A+1)W_{h-1}+AC$, so $W_h+C=(A+1)^hC$. This bounds the extra forced blanks from processing targets in the last $h$ batches, excluding direct probes. With $h$ batches left including this one, set
$$L=W_{h-1}+D+2sT.$$
Consider all pairs (new target, source colour) in this batch. For each, form the family of footprints **outside current blanks** of compatible pairs of traces of different target colours. Use all consistent local traces with the specified source colour, irrespective of density. Each footprint has size at most $2s$ and carries its required replies.

Repeat these steps in any order, recomputing the remaining families after each change.

* If a family is empty, the different-colour traces conflict pairwise. Stabilize this target for this world by the trace lemma, and remove this pair. This costs at most $s^2$ blanks.
* If a nonempty family has a hitting set of size at most $L$, force the set blank. A hit on a negative demand need not kill the collision. It still **strictly decreases the maximum residual footprint size** among surviving collisions of that pair. Further restrictions only decrease it. There are at most $2s$ such steps per pair. An empty footprint in a nonempty family cannot be hit.
* Stop when neither applies. Every remaining pair now has a collision whose entire residual footprint avoids any specified set of at most $L$ cells.

The batch adds at most $Jb(2sL+s^2)\le A(L+s^2)=W_h-W_{h-1}$ forced blanks. For each target choose a reply different from every stabilized colour over all worlds. Other pairs owe a collision. Defer all such obligations without fixing any positive cells.

After the transcript ends, pick any one source colour, keeping just its obligations. Realize them in **reverse batch order**. For each, avoid all blanks added after its batch (at most $W_{h-1}+D$), and the residual footprints of all previously chosen collisions (at most $2sT$). Its batch-end blanks were already respected. The avoidance guarantee applies since these forbidden sets have union of size at most $L$. Thus all selected paths coexist. Fill free cells with the source colour. At most $W_r+D+2sT\le N/2$ blank cells are needed. Each deferred target actually has two outputs, each stabilized reply is valid and the transcript extends to a single legal oracle function on syntactic targets by filling unused answers arbitrarily subject to the contract. Cache repetitions throughout. This construction works separately for **every** source colour with exactly the same replies. As in part 1 the proposed exclusion can be falsified.

[Reserve.lean](Reserve.lean) checks the hitting-set alternative, disjoint selection at a common allowance and the recurrence. The varying allowances, circuit semantics and induction through the transcript are written arguments. No random advice or uniform algorithm for the adversary is used.

## 1.4 Boundary controls

A target that emits colour 0 or 1 according to membership of one fixed address can switch between legal outputs. Treating its output as a function of the source colour alone is wrong. A second target copies the membership bit of a seed-selected address, with no blank output. Mixed tables can produce both colours. Trace incompatibility then fails, so the first proof does not cover this target. A third target emits two different colours from two seeds without probing anything. Its collision footprint is empty, precisely the case where repeating a hitting step would be invalid.

In the opaque model even finding a single nonblank source seed would suffice to defeat the bound, by reading it and excluding any other colour. This yields the same barrier to that task, with one extra direct probe. It is **not** a lower bound for deterministic isolation on fully specified formulas. Part 2 alone leaves arbitrary-depth reductions with conflicting targets open.

## 1.5 A lower bound on actual violations, with unlimited adaptivity

The batch argument has a stronger consequence. Even allowing one reply at a time, a successful black-box reduction of polynomial cost must on some legal input and valid choice of replies encounter **many separate batches, each containing a fresh, actually multicoloured circuit**. Counting merely the calls for which the reduction has no legality proof would give a weaker conclusion.

More precisely, suppose every run on a legal source with any admissible replies encounters at most $k$ batches containing a previously unqueried target having two different nonblank outputs on that very source. Each target counts only at its first submission. This includes the special case of at most $k$ conflicting targets over the whole run. No restriction on the number of failures of density. There is no need to identify the $k$ queries in advance. Keep $C=D+2sT+s^2$ and set $A=JT(2s+1)$. No such reduction succeeds if
$$ (A+1)^{Jk+1}C\le N/2. $$

**Proof.** Use $Jk+1$ stages, with the same backward allowances $W_h$ as in §1.3. Within a stage with $h$ stages left, set $L=W_{h-1}+D+2sT$ once. Process each entire batch by the procedure of §1.3 with this $L$, answering before the next batch. Continue in the same stage so long as every new target of the batch has been stabilized for every world. As soon as any world must reserve a collision at batch end, answer using the spare-colour rule and **end the stage immediately**. Singleton batches allow unrestricted adaptivity. This prevents later costly hitting steps at this stage's allowance from erasing that reserve. At most $T$ new targets were processed in the stage, so the bound $A(L+s^2)$ still applies. Previous stabilized answers hold under every further restriction.

If the controller ends before using all stages, the reverse realization works as before, giving a shared transcript for all colours. If the last stage ends with a reserve, stop on that prefix. Choose one reserved pair from the final batch of each stage. Among these $Jk+1$ pairs, some source colour owes collisions in at least $k+1$ distinct batches, on necessarily distinct targets. Realize all its reserves in reverse order. On this single dense source all those targets really do have conflicting colours. The prefix is consistent with an admissible exclusion oracle, which can be completed arbitrarily on unused circuits. Continuing the run cannot undo any of these violations. This contradicts the assumed bound. The same reasoning handles the controller halting on that last reply.

For fixed $J$ and polynomial resources in $n$, success therefore requires $\Omega(n/\log(n+2))$ batches containing fresh conflicting calls **on one run**. This combines the two asymptotic requirements. The direct bound in §1.3 can have better finite constants. Even an algorithm tolerating arbitrary replies on one or a constant number of actual colour conflicts cannot evade this obstruction. The polynomial-resource condition and opaque access remain essential to this conclusion.

[Stages.overloaded and stage](Stages.lean) check the finite counting argument and the entire per-stage expenditure inequality with $U=JT$. The choice of stopping points and the reverse realization are written proofs.
