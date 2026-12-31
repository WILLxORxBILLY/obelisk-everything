# The coarsest future record and the cheapest safe refinement

[Report 19](REPORT.md) · [Lean](Future.lean) · [Dependencies](Future.log) · [Report 18 on supplied reader interfaces](../normal/CONTEXT.md)

## 1. Declare what the machine owes

Take a finite carrier $X$ closed under the declared deterministic transitions. It must include phase, versions, memory and installed route state whenever those affect what is owed. Put the old public name $b(x)$ and all immediately owed distinctions into $o(x)$, so equality of $o$ implies equality of $b$. At each command $a$ give the reply $r_a(x)$ and the next state $N_a(x)$. Include visible refusal, timing, instructions, issuance choices, trace and status when applicable. A refusal has its **actual** successor, e.g. retryable state or terminal sink. If no legal attempt exists it is not a new query capable of exposing an error bit.

Use an alphabet of actual callable interfaces. A fixed issuer can be built into the service and allowed to emit the next instruction as part of the reply. Pairwise agreement is tested on all words of that declared alphabet. A common adaptive controller reading only the returned record and replies then stays synchronized by induction. A separately controlled hidden issuer may leak new information. The theorem supplies neither that issuer nor the admissible input routes. Using a larger menu than the authorized context can strictly increase the answer. Distinguish the state on which a service runs from the information allowed for a public response.

**Public reuse** of a record $f$ means that only its current label and the next declared command are needed to produce the owed observation, reply and next label. In particular it cannot secretly reread the private inverse data. For a private service asked to produce only limited public outputs, apply the criterion separately at the boundary that is actually being reused. Trace replays and exact historical undo can have finer requirements than extensional replies.

## 2. Exact synthesis theorem

Let $P_n$ identify starts giving the same transcripts for every word of length at most $n$. A transcript includes $o$ at the start and the reply and new $o$ after every letter. Let $P$ be $P_D$ with $D=|X|-|o(X)|$. A record is called **safe** for an additive residual $d:X\to G$ if

$$
\sum_{x:f(x)=z}d(x)=0\quad\text{for every label }z.
$$

One may take a vector of arbitrarily many residuals. Write $P(x)$ for a class label. Then a safe, publicly reusable record $(b(x),c(x))$ with $c$ taking at most $m$ values exists **if and only if**

1. $P$ itself is safe;
2. for every old name $u$, at most $m$ distinct classes of $P$ lie over $u$.

This is `synthesis`. A fixed-width supplement of $k$ bits is exactly the case $m=2^k$. Width counts every value that must be retained for the specified interface. It does not price the acquisition, the transition table or a decoder.

**Proof and finite algorithm.** Initial labels are $o$. In a round append to each old label the table of $(r_a(x),P_n(N_a(x)))$ for each command. The one-step transcript identity (`cons_iff`) gives exactly $P_{n+1}$. Equality in one round yields a closed quotient (`stable`). Each strict round increases the number of labels (`strict`, `growth`). Thus `bounded` gives closure at $D$ and `short` gives a distinguishing word of length at most $D$ for every distinguishable pair. The bound is sharp. With $n+1$ states numbered 0 to $n$, one initial label, one command decrementing toward 0 and replying whether the current state is zero, $n-1$ and $n$ first differ on call $n$ for $n\ge1$. Add $k-1$ differently named isolated states to get any $k$ initial labels. Retain a first splitting command and its shorter successor witness to reconstruct a distinguishing word.

Every reusable quotient refines $P$ (`sound`). The reverse is possible because $P$ updates itself. Label the classes over each old name in least-representative order. Compute each table row at its first representative. The row is independent of the representative, and any failure of independence refutes that proposed record (`implementation_iff`). Safety passes to coarsenings by summing complete fine cells (`survives`). Thus a failing $P$ has **no** safer reusable refinement. A passing $P$ attains the two bounds by labelling, with no search over nonlinear encodings. When the table is explicit, one round can compare all pairs of signatures in $O(|X|^2(1+|A|))$ entry comparisons for finite command set $A$. The proof's classical representatives and embeddings can be replaced by scans of the supplied finite enumerations. No complexity claim follows for succinct or hidden tables.

A particular externally prescribed $f$ must **also** close under update. Refining $P$ alone is insufficient. In `extra_fails` all observations and replies are constant, 0 stays put and 1 advances to 2. The extra flag $[x=2]$ refines all future transcripts but cannot predict its next value. This explains the difference between sufficiency for a list and sufficiency for its continuing record.


## 3. What geometric preservation requires

For a specified finite mass $\mu$ and sign $s\in\{-1,1\}$ define $M_u=\sum_{b(x)=u}\mu_x$ and $L_u=\sum_{b(x)=u}\mu_x s_x$. Use

$$
 d(x)=\mu_x (M_{b(x)} s_x-L_{b(x)}).
$$

Within each occupied old name, the new labels have the **same conditional sign means** exactly when each label sums to zero on $d$. Zero-weight cells add no metric constraint. They may still have legal service obligations. For the old sign entropy and squared-loss defect averaged over the names, equality under refinement forces precisely this condition by strict concavity or the sum-of-squares identity in [Entropy 36, Geometry](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/Geometry.md). In particular on a balanced old cell it suffices to use the signed counts themselves. The equivalence with the December crossing requires the historical fixed names, weights and target in that proof. Merely preserving axial entropy or a bare spectral number on unrelated populations is a different requirement.

To impose several cuts, pull each required signed residual back to the same starts along the actual trajectory, computing the designated baseline means on those starts. Include any conditioning baseline as a separate coordinate in the residual vector, by multiplying the residual by the indicator of that baseline cell. Prefix and branch responsibilities must be explicit. If the initial record is retained, all subsequent public replies and labels are functions of it for the declared commands. Each applicable residual must therefore sum to zero on every initial class. This covers simultaneous demands without a resampling assumption. It does not reconstruct an erased phase or justify choosing a future command at no cost.

**No prior supplied.** There is a sharp obstruction to demanding safety uniformly. Within a mixed old name take equal mass on any two opposite-sign points. Each label is balanced for this test iff the points share a label (`pair_test`). Two same-sign points can be linked through any point of opposite sign (`robust_iff`). Consequently safety for *every* such experiment forces constant disclosure on every mixed old name, which also suffices to preserve conditional means for all weights. On pure names every refinement keeps that sign. When every name is mixed, `uniform_obstruction` proves the equivalence even to preserving all old-zero integer residuals. If strictly positive phase weights are required, mix the two-point law with an arbitrarily small full-support balanced law on that name. Signed sums varying linearly preserve the obstruction. The 17 exceptions depend on the actual counts in [Entropy 36, Descent](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/Descent.md).

**Composing two releases.** Reusable records are closed under joining (`join`). Safety requires zero residual on each nonempty intersection, which can fail at the first step. In `join_leaks` the four equal-count starts have signs $+,-,-,+$ in binary order. Release the high and low bits separately in an idle service. Each bit updates itself and preserves balance. Together the bits recover the sign. Four starts are minimal for this single-name example with positive masses, since a nonconstant balanced release requires two occupied cells with both signs in each.

## 4. Exact additional private capacity

Fix a public implementation. Let $v(x)$ contain exactly its retained public data and any private side information **still present** at the recovery cut. Let $t(x)$ be the demanded original input, a phase identifier, or a particular history. `capacity` states that an extra $m$-symbol code enabling determination of $t$ exists exactly when

$$
 \max_u \#\{t(x):v(x)=u\}\le m .
$$

Necessity picks one input for each distinct target in the cell. Sufficiency ranks those targets **inside that cell**. In bits use the least $k$ with $m=2^k$ large enough. This is exact for the chosen public record. If one can change that record to a finer safe quotient, the private optimum may shrink. To optimize both budgets jointly on an explicit finite table, enumerate partitions refining $P$, discard those that fail one-step update, the additive cell tests or public capacity, then test this maximum for each. This finite algorithm needs no probabilistic code. The cardinality result alone neither runs the physical inverse nor forces a historical judgment to become an operation.

## 5. Proof boundary

Lean proves the deterministic service, additive, two-point, finite capacity and counterexample statements indicated above. The signature-table implementation, sharpness family, application to weighted entropy and interpretation of native access are written arguments. Compare [Origin 54–57](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4c59eeca77d84e0f1a6e1f3b55a60127e6a66467/new/relational-origin/MARKED.md), where a resident's actual availability and distinguishability by permitted scalar terms are separate. Origin 56 computes the closure of terms from operands. The present quotient starts from declared callable interfaces and closes **state distinctions** under future use. Neither step compels an operation to occur.

With the Report 19 Lean and mathlib environment, replay using `lean -j2 -DwarningAsError=true Future.lean | diff -u Future.log -`.
