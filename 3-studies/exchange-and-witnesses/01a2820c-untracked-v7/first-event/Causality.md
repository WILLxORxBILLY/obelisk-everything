# What could count as a first event?

These are written deductions. [Occurrence.lean](Occurrence.lean) checks the named logical steps. The operational assumptions here start outside the locked primitives.

## The two fields already determine a relation

On one meridian use the pair coordinates in [Pairs](../../../core/Obelisk/Pairs.lean). For $0<a,b\leq 1$, the site $(b,\theta,1-a)$ has radial and vertical projections $(a,\theta,1-a)$ and $(b,\theta,1-b)$. Write those marks simply as $a,b$. For $a<b$ the site is a strict exterior cell. Swapping gives its interior partner. Equality is exactly contact with the lateral interface. See `native` and `contact`. The drawings use A, B, C as local names for three positive depths. No apex is involved.

The two fields and the boundary already supply both $(a,b)$ and $(b,a)$. Thus any nonempty swap-closed collection of strictly separated pairs fails to factor as a product of two independent sets of marks. Recombine the first coordinate of $(a,b)$ with the second coordinate of $(b,a)$. A product would contain $(a,a)$, contrary to strictness. See `rectangle`.

There is also an intrinsic witness of return in the sense of **relational composition**. Write $R$ for any supplied strict lifts and $R^\top$ for the reverse lifts. The pairs $(a,a)$ in $R^\top\circ R$ are exactly the diagonal on the domain of $R$, by existentially binding the common mark. This is a statement about the range of a formula. The native site does not have to traverse that formula. It explains why treating composition as an executed instruction would make a return appear compulsory.

## No occurrence from the reduct

Keep every site, sign, swap, projection, composite and equality exactly as it is. Give the resulting structure two expansions. In the first the set of actual uses is empty. In the second it consists of one use at an admissible point. Both satisfy every law on the original structure, including laws asserting that each map is defined everywhere. Both satisfy the rule that every actual use is admissible. An invariant version uses the entire admissible set instead of a singleton. The empty expansion already rules out logical necessity. `frozen` formalizes the propositional case and `noDecoder` uses the repository recovery theorem to rule out decoding this difference from a common reading.

Even imposing **nonemptiness** cannot select a first occurrence. A one-element occurrence order has a first member. Copies of one and the same use indexed by the integers in their usual order have none. Both forget to the same sites. Even if discrete transitions are requested, the identity update preserves all the original data. One may specify an update law and never invoke it.

A diagonal site exists. A strict site exists. Neither existence assertion is a statement that a record has been made. This strengthens the operational distinction in [Otherness and actuality](../Otherness-Actuality/README.md) and [the return study](../setpoint-flow/Boundary.md) by identifying what one *positive* record can force.

## One visible record, with unrestricted silence

Fix the receiver's local context. Allow a first-field mark $a$ to vary while all independent preparation is held fixed. The receiver may emit any mark $b$ or be silent. Do not require two options, a choice function on every pair, universal success, a shared inventory, a step, a metric, or a clock.

Suppose that the visible pair $(a,b)$ has been obtained. The single alternative input needed is $b$. If the same output persists there, the two projections agree. If contact is forbidden there, that output cannot persist. The receiver changes its answer or goes silent. See `fork`. Under unrestricted inputs an input-independent deterministic response avoiding contact can only be silent, by applying this argument to its own proposed value. See `only_silence`.

This uses strictness as an explicit operational demand. The original boundary permits equality. If input $b$ is inaccessible, a fixed answer $b$ can stay strict. If equality is allowed, a fixed answer is sufficient. If the first input and the receiver's previous evidence can be selected together, a static prepared pair is sufficient. No intervention then follows from simply seeing a pair.

### Which actual evidence must be present?

Let $F(x)$ be the facts available under input $x$ with the same independent background. A positive certificate for issuing $b$ is a collection $D\subseteq F(a)$ such that, in every allowed context where all of $D$ hold, issuing $b$ is valid. If issuing $b$ is invalid at $b$, then

$$
D\cap(F(a)\setminus F(b))\ne\varnothing.
$$

Otherwise $D\subseteq F(b)$ and would certify the forbidden answer. See `certificate` for lists. The argument works for any set. Conversely, if the task only asks to justify one answer at $a$ and avoid that mark at $b$, a single available fact absent at $b$ suffices. Requiring strictness at every input still excludes only $b$ for this particular answer.

This says something about **every explanation of this very record**. A system in which any local proof of an answer can be replayed under the alternative first input must import evidence to issue that answer. In an asynchronous implementation based on positive receipts, an empty incoming transcript is reusable. Every productive strict branch then has an incoming dependence. If a timeout, knowledge of the absence of a message, or selection after observing both sides is allowed, absence can itself carry information. For example, send a pulse only at input B, and issue B on timeout at A. The contrast remains, but an actual positive pulse on the A branch is no longer necessary.

### A first crossing relative to the record

Take the causal ancestors of the observed answer inside the receiving field, including its output node. Compare the actual evaluation with the one at input $b$. Missing values count as a separate symbol. Let $D$ now denote those nodes whose values differ. It contains the output. Require that any differing receiver node either has a differing incoming dependence from outside or a differing earlier receiver ancestor. This follows for deterministic functions with identical private inputs and seeds when the list of causes is exhaustive.

If the receiver ancestry is well founded, $D$ has a minimal element. At each minimal element an external dependence must differ. See `first_difference` and `first_crossing`, using strict ancestry as the relation. In a finite proof tree the same argument is descent from the answer. With fixed receiver preparation and only two fields the differing input has to cross from the first field. The positive-certificate argument tells when such a dependence must be supplied on the actual branch. The difference argument alone includes negative signals.

This derives a minimal crossing **relative to this record**. Independent inbound wires can produce several incomparable minima. A chain of copies extending indefinitely toward predecessors need have no minimum. The causal order is extra structure. Its well-foundedness need only hold on the relevant differing ancestry. The argument never picks an initial time for the world.

## A sharp probability law

For $n\ge2$ possible inputs let $P_a$ be the law over the same $n$ marks and silence. These are intervention laws with fixed prior preparation. Include all runs, including failures. Define the mean visibility, mean contact and largest total variation distance by

$$
\eta = n^{-1}\sum_a(1-P_a(\bot)),\qquad
c = n^{-1}\sum_a P_a(a),\qquad
s=\max_{a,a'}\tfrac12\sum_y|P_a(y)-P_{a'}(y)|.
$$

For $b\ne a$, $P_a(b)\le P_b(b)+s$ by testing the singleton outcome $b$. Thus **every** row has visibility at most $nc+(n-1)s$. In particular

$$
s\ \ge\ \max(0,(\eta-nc)/(n-1)).
$$

The same reasoning applied to the complementary inequality gives $s\ge |\,\eta-nc\,|/(n-1)$ for exact $c$. For the one-sided budget $c\le c_{\max}$ use the positive part with $c_{\max}$. `sharp_cost` checks the row sum for a uniform upper bound on each diagonal. The mean-diagonal calculation above needs no such common bound.

For a second measure let $w$ be the smallest weight assigned to an arbitrary input-dependent channel in a fixed mixture with an input-independent channel. The largest possible common subdistribution has mass $\sum_y\min_a P_a(y)$. It works by subtracting the pointwise minima and normalizing the residual. Any common part is bounded by those minima, including the one at silence. Hence

$$
w=1-\sum_y\min_a P_a(y)\ \ge\ \max(0,\eta-nc).
$$

For strict responses every common part is supported on silence (`common_part`). In fact $w$ then equals the maximum row visibility. This is a decomposition bound, not a count of messages on individual trials.

Both lower bounds are attained together for $0\le c\le\eta/n$ by

$$P_a(\bot)=1-\eta,\qquad P_a(a)=c,\qquad P_a(b)=(\eta-c)/(n-1)\quad(b\ne a).$$

At $n=3,\eta=3/5,c=0$ one gets $s=3/10,w=3/5$. The best independent rival at the same visibility pays $c=1/5$. At two possible visible marks, full visibility and error at most $\epsilon$ on each anchor, $s\ge1-2\epsilon$. Any no-signalling mechanism at full visibility has worst error at least $1/2$ in that binary test. Only those two inputs and their common offer are needed. [Inspect the sharp examples](index.html#test).

For arbitrary alphabets the support proof and the probability proof must be kept separate. On a continuous interval an independent atomless answer has zero probability of exactly equaling any fixed anchor. An almost-sure exclusion per input does not exclude an identical value pointwise across all interventions. Finite resolution gives a finite test only when coincidence of resolved bins is actually scored.

## The exact size of static evidence

Suppose all ordered unequal pairs of $n$ marks must have positive possible witnesses. Each label $j$ permits the rectangle $U_j\times V_j$ of independently compatible marks. Soundness is $U_j\cap V_j=\varnothing$. With $k$ labels give input $a$ the set $S_a=\{j:a\in U_j\}$. To witness $(a,b)$ we need some $j\in S_a\setminus S_b$. The two directions for every pair make the $S_a$ incomparable.

Every permutation of $k$ labels has a chain of prefixes containing at most one of these sets. A set of size $d$ is a prefix in $d!(k-d)!$ permutations. Dividing by $k!$ gives $\sum_a 1/\binom{k}{|S_a|}\le1$. Conversely choose distinct middle-sized subsets, and let $V_j$ be the complement of $U_j$. The **minimum** number of labels is the least $k$ such that $\binom{k}{\lfloor k/2\rfloor}\ge n$. The same answer holds for a vocabulary of positive facts from which arbitrary conjunctions may certify all strict pairs. Every conjunction excluding $b$ must contain at least one fact excluding $b$.

If instead the *uniform probability table* on all ordered distinct pairs is required as a mixture of product distributions, its matrix is proportional to $J-I$. Its rank is $n$ since the constant direction has eigenvalue $n-1$ and its complement has eigenvalue $-1$. Each product has rank one. Conditioning on the first coordinate attains $n$ labels. At six marks the two costs are four and six. Both can be paid entirely at preparation. This is the precise distinction between necessary shared structure and evidence of an actual influence.
