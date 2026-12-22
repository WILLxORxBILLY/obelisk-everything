# What counts as returning the same thing?

A broken commitment can hide behind a correct theorem. Restoring a signed relation and restoring every signed label give different answers on exactly the same preparation, with exactly the same recipient. Here is a test that ties the last two steering turns to PLAN and the live recipient.

## Common return, even when a reset is permitted

Fix the already public branch. Let $a$ range over recipient actions and $w$ over recovery programs. Define $U_a$ as the set of programs legal after $a$ that satisfy all remaining duties on every row of that branch. Include any remaining deadline. A public transcript constraint must also be included. Where several actions must yield the same transcript, make the agreed transcript part of the candidate program and require its reproduction. This allows us to speak of one program without hiding additional observations.

**A receipt L suffices if and only if each used symbol has a common return.** In formulas,

$$
\forall r\in\operatorname{im}L,\quad \bigcap_{a:L(a)=r}U_a\ne\varnothing .
$$

Read the policy at each symbol to prove necessity. Choose one element of each intersection to prove sufficiency. If all single actions are recoverable, the least number of symbols is also the least number of programs whose success sets together cover the actions. A codebook provides such a cover. Conversely assign each action one covering program and transmit its index. If certain actions may not be publicly distinguished, first combine them and intersect their success sets. An empty intersection then proves the joint promise impossible.

Pairwise tests can all pass and still miss a failure. Take three actions and three programs, each program failing only on its namesake. Every pair of actions shares the third program. No program works on all three. The minimum is two symbols, even though a graph joining only incompatible pairs has no edges. The empty total intersection is the obstruction. [Lean proof of the criterion and counterexample](CommonReturn.lean)

## When the intersection becomes an equality test

Suppose the promised record is $Q(s)$, with $s$ the physical state. Let $P_a(x)$ be the state after action $a$ on original row $x$. Require each approved return $g$ to preserve **and reflect** equality of the record. That means

$$
Q(g(s))=Q(g(t))\quad\Longleftrightarrow\quad Q(s)=Q(t).
$$

These returns act injectively on the observable classes even when the underlying presentation changes. If one word restores both actions, applying the reverse implication row by row gives $Q\circ P_a=Q\circ P_b$. Conversely, with this equality the forward implication transfers a valid return from one to the other. This direction assumes common admissibility and existence of an individual return for each action. If costs or permissions depend on undisclosed actions, apply the intersection test again. Under the hypotheses the exact receipt is the ordered effect on the promised record. Taking Q to be the identity recovers [the live recipient](Duties.md). [Checked theorem and dependencies](lean/CommonReturn.log)

## A graph gives an exact price

Fix a finite undirected graph with $n$ vertices, $m$ edges and $c$ components. Edge signs are nonzero and their magnitudes fixed. Identify signs with bits. Let $x$ be the edge vector and $a$ a recipient's change, so the resulting vector is $x+a$. Grant the investigator every edge toggle as a return operation. The model supplies these changes. It makes no claim that a physical device provides them.

* **Literal return.** A single receipt word chooses one correction vector. The equation $x+a+g=x$ forces $g=a$. With all changes possible, the minimum is $2^m$ symbols or $m$ fixed bits.
* **Return up to vertex conventions.** Reversing local sign conventions adds $s_i+s_j$ to edge $ij$. Choose a spanning forest. Fix one root convention in each component and propagate to set all forest signs positive. Each remaining chord records its fundamental cycle parity. The chords can be chosen independently. This normal form is complete because agreement on every chord after normalization is equality. There are $m-n+c$ chords.

Thus to restore the relation transmit the cycle parities of the change and reverse just the corresponding chords. Distinct cycle effects cannot share one correction, even on a single initial row. The sharp cost is $m-n+c$ fixed bits. For a restricted action menu count the attained cycle patterns, provided representatives can be undone. On a tree the receipt can be empty for this purpose. Restoring named signs on that same tree can require every edge.

The triangle makes the gap concrete. There are eight initial sign vectors and eight possible effects. A single parity bit determines whether to toggle the designated first edge. The returned cycle is correct on all 64 pairs. Exact return requires all three effect bits. If the investigator may learn only the effect on the cycle, the literal promise is impossible. The two additional bits would identify distinctions the disclosure contract does not allow. [CycleReturn.obl](native/CycleReturn.obl) · [Sixteen judgments](cycle.json)

## Can a receiver actually obtain the cycle record?

There is a gap between the existence of a minimal record and the existence of a sensor for it. The pulse in [the scientific synthesis](Research2.md) closes this gap for an isolated triangle. Here is the general statement for finite simple graphs.

Assume fixed labeled edges with known positive magnitudes, unknown nonzero signs and a symmetric matrix $B$ with zero diagonal. Assume a calibrated linear evolution with generator $B-λI$, and access to matched impulse and return ports. For a measured subsystem write

$$
F_B(t)=e^{λt}\operatorname{Tr}\exp((B-λI)t)
     =\sum_{k\ge0}\frac{t^k}{k!}\operatorname{Tr} B^k .
$$

The trace of $B^k$ sums signed products over closed walks with marked start and orientation. Changing sign convention at one vertex cancels twice on each visit. With all-positive magnitudes as a reference, every closed walk contributes at least as much in that reference as in any signing. If some cycle is negative, that particular walk contributes strictly more in the reference. Thus for any positive time the trace distinguishes the class with every cycle positive from every other class. A single instrument can certify this special case while failing to identify the alternatives.

**Sufficiency with isolated cycles.** Suppose in addition that the investigator can isolate each fundamental cycle, disabling other edges without changing the retained magnitudes or calibration. For a simple cycle of length $\ell$ the first sign-sensitive closed walks are its two orientations with $\ell$ choices of start. Shorter walks reduce by backtracking. The positive-minus-negative signal begins with

$$
F_+(t)-F_-(t)=\frac{4\ell}{\ell!}\left(\prod_{e\in C}|B_e|\right)t^\ell+O(t^{\ell+1}).
$$

Every further difference is nonnegative by the closed-walk argument. At any known positive time the two possibilities can be separated by a midpoint threshold in the noiseless model. Thus $m-n+c$ binary cycle decisions suffice for an unknown signing up to local convention. They are necessary for unrestricted signings if each decision supplies one bit, even adaptively, since the decision tree needs $2^{m-n+c}$ leaves. To obtain a **change** receipt compare with the corresponding pre-action class, which must be known or acquired separately. One such decision can require several physical launches. For an unknown orientation or an uncalibrated intervention this proof supplies no free access.

## The first failure of aggregate pulse readout on a complete simple graph

Take the complete four-site graph with unit edge magnitudes. Use the three edges from vertex 0 as a spanning tree. Fix them positive. Let the remaining edge bits be $a,b,c$, recording negative signs on the triangles 012, 013 and 023. The fourth triangle has bit $a+b+c$ modulo two. The entire signed relation has eight classes up to local convention. The aggregate trace has only three possibilities.

|Class of triangle signs|Distinct labeled cycle records|Trace powers 1, 2, 3, 4|
|---|---:|---|
|All positive|1|0, 12, 24, 84|
|Two negative|6|0, 12, 0, 52|
|All negative|1|0, 12, −24, 84|

The middle six are related by permutations of the vertices. They are distinct when addresses matter. Permutation similarity preserves the trace at every time. Alternatively the first four power sums determine the entire characteristic polynomial of a four-dimensional matrix by Newton's identities. For orders below four there is no cycle or only the one triangle. Three isolated triangle readings recover all eight records. Asking for arbitrarily many more times on the original aggregate instrument can never resolve the middle six.

There is a second exact cost here. If the aggregate class is already available, six additional **symbols** suffice in the worst class by numbering its members. With binary labels this still takes three bits, the same worst-case fixed width as starting from no reading. The aggregate carries useful information on some inputs but saves no worst-case bit. Under a uniform signing it identifies the class on 16 of 64 rows. A receiver allowed variable length after observing the aggregate could spend zero on these rows and three on the rest. The worst-case and average promises disagree.

[Four.obl](native/Four.obl) computes the three independent cycle signs, the fourth sign and the coarse classification with the existing operations. It refutes recovery of the full vector from the coarse result and checks each missing-coordinate obstruction. [Independent integer calculation](four.py) enumerates all 64 signings and 16 convention changes per signing and checks each isolated third moment. [Moments and native receipt](four.json). The interpreter establishes the finite comparison. The closed-walk argument supplies the extension to all times. Instrument calibration and isolation remain experimental hypotheses.
