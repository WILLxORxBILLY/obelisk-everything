# Exact exchange between a stored record and future crossings

[Main study](../README.md) · [Forward crossing identity](../../participation/slot/Return.lean) · [Integer bounds in Lean](Cost.lean) · [Direct tests](check.py)

**A single ordered list of distances determines four optima.** It gives the minimum cost of full readback, the largest number of cases answerable with a hard deadline, the best arithmetic mean cost with a record of arbitrary alphabet size, and the exact improvement attainable by choosing an equivalent presentation before the experiment. No hypothesis of a uniform event law enters the exact readback or deadline result.

The [final reconstruction theorem](#one-fixed-sweep-recovers-an-unknown-geometry) reverses the question. From only minimum record sizes under a single prescribed crossing schedule, recover the comparison and dependence geometry of an unknown labeled word.

## What can be read

A known word of $n\ge1$ actors acts on a common but unknown target, with the rightmost turn acting first. Keep the initial firing vector $X$ as the question to be recovered. At a nonempty set of positions $S$, its entries are visible initially. Each adjacent forward [F19 crossing](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) costs one command and gives the same view on the new word at that same target. On adjacent firing bits the change is

$$
(r,s)\longmapsto(s,r+b s)
$$

in binary arithmetic. Here $b$ is the known comparison between the two current actors. All other bits stay fixed. The [earlier proof](../../participation/README.md#one-window-can-require-the-entire-history) uses only the invariance of comparison under [F18 turns](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md). All indicated crossing choices are permitted. There is no hidden-dependent command legality or other side signal.

Condition on whatever linear readings are already known. The attainable pattern set is an affine binary space of dimension $d$, since turning by a fixed actor is linear on the target, and we assume the original target fills a vector space or an affine subspace. More generally start on any affine pattern set. Write $C$ for its space of differences. If an encoder also supplies one record $R(X)$ of at most $M$ possible values, $R$ can be arbitrary, including nonlinear. The encoder knows $X$ when preparing this record. Its later cost is the alphabet bound. Choose its design and an adaptive deterministic reader together. Allow unlimited scratch storage during readback.

A useful given reading is **the net movement** $(I+G)x$ for a word with action $G$. This leaves $d=\operatorname{rank}(\text{firing map})-\operatorname{rank}(I+G)$ independent bits, since movement is the sum of firing actors. In a nondegenerate profile space the first rank is the dimension of their span. Indeed comparing in suffix order differs from comparing the initial target directly by an invertible triangular combination. Each movement fibre has the same difference space $C$. All results below apply within each one. This uses movement alone. Giving away the entire transformed target would invert the word and answer everything immediately.

## Build the list once

Set $\delta_i=\min_{j\in S}|i-j|$. Let $r_h$ be the rank on $C$ of the original coordinates with $\delta_i\le h$, with $r_{-1}=0$. In order of increasing distance keep a coordinate precisely when it adds one independent row. The $d$ distances retained are

$$
c_1\le \cdots \le c_d,
\qquad
\#\{i:c_i\le h\}=r_h.
$$

Thus ties do not matter. Equivalently these are the distances in a minimum-weight basis of the coordinate matroid. The [window theorem](../../participation/README.md#one-window-can-require-the-entire-history) also identifies $2^{r_h}$ as the number of distinct rows of answers to future requests of length at most $h$ before any extra record is supplied. Each such row is precisely the projection to the original coordinates in that radius, up to reversible recoding.

Put $L(q)=\sum_{i=1}^q c_i$ for $0\le q\le d$ and $t(B)=\max\{q:L(q)\le B\}$. Cap $M$ at $2^d$, and write

$$
m=\lfloor\log_2 M\rfloor,\qquad \theta=M2^{-m}-1,\qquad q=d-m.
$$

The exact answers are as follows.

* **Guaranteed readback** of all $2^d$ cases has minimum worst cost $L(q)$.
* **Deadline $B$** allows a correct answer on at most $\min(2^d,M2^{t(B)})$ cases, even permitting mistakes. This cardinality is attainable for each deadline.
* **Arithmetic mean exact cost** over all attainable patterns has minimum $L(q)-\theta c_q$, taking the correction as zero for $q=0$. One design attains both this and the worst cost. For $M=1$ every branch of any exact protocol needs at least $L(d)$, and one fixed trajectory attains it everywhere.
* If $M=2^m$, storing the $m$ farthest retained coordinates and reading the rest in order gives the optimal guaranteed cost. Stopping at any earlier deadline and guessing the still free coordinates gives the optimal correct count too. A fractional alphabet increase can improve mean cost before it changes the guaranteed cost.

For example, with four independent positions and a single window on the left, the list is $0,1,2,3$. Three available record symbols reduce the worst cost from six to three. The optimal arithmetic mean becomes two. A binary record also gives a worst cost of three but has best mean three.

## Why no adaptive reader can do better

**Cut simulation.** For each $h\ge1$ grant the initial entries at distance below $h$. Log one bit at each crossing between distances $h-1$ and $h$, namely the new value on the inner side. From that log, the initial inner entries and the supplied record we can simulate every inner change and every visible answer. Indeed crossings entirely outside have no effect inside, inside crossings have known updates, and both the word and the next command are determined by the simulated history. This works on one evolving word. Such cuts count disjoint commands since adjacent distances differ by at most one.

**Deadline.** Fix a branch and let $p$ be the rank on $C$ of its collected binary observations with the commands on that branch held fixed, including initial observations. The linear rows of the inner initial entries and the $l_h$ logged bits span them, by the same simulation with commands fixed. Thus

$$
l_h\ge(p-r_{h-1})_+,\qquad
\text{branch cost}\ge\sum_{h\ge1}(p-r_{h-1})_+=L(p).
$$

The sum counts each of the first $p$ distances once per layer. This inequality uses the original affine set, even if conditioning on $R$ gives a nonlinear subset.

Within each value of $R$, serialize observation batches as bits. Suppress all nodes where only one continuation is attainable. Each remaining branch point contributes a row independent of earlier observed rows on $C$. Otherwise the earlier answers would already determine this bit. Thus each binary tree has depth at most $t(B)$ and at most $2^{t(B)}$ leaves. Each leaf names at most one correctly recovered case. This gives the upper bound. It also proves the worst cost lower bound since $M2^{t(B)}\ge2^d$ requires $t(B)\ge q$. With no extra record, exact identification forces rank $d$ even on an individual branch. A lower-rank branch would admit a nonzero invisible difference that follows exactly the same trajectory.

**Mean.** For fixed $h$, condition on record and initial inner bits. The boundary logs form a prefix code for the cases inside each group. No log can be a proper prefix of another, since exactly the same simulation would already have stopped. Exactness excludes repeated logs. Use at most $M2^{r_{h-1}}$ binary trees with a total of $N=2^d$ leaves. For any integer $k\ge0$, a binary tree with $a$ leaves and total external path length $W$ satisfies

$$
W+2^k\ge(k+1)a .
$$

At a leaf this is $2^k\ge k+1$. For $k>0$ apply the inequality with $k-1$ to both children. For $k=0$ every non-root leaf has depth at least one. Missing branches contribute no leaves. The [Lean proof](Cost.lean) establishes this inequality for forests as well as the deadline leaf bound.

When $k=d-r_{h-1}-m>0$, summing over the forest gives

$$
\frac{1}{N}\sum_X l_h(X)\ge k+1-\frac{M2^{r_{h-1}}2^k}{N}=k-\theta .
$$

Else use zero. Summing over the cuts gives $L(q)-\theta c_q$. No stochastic hypothesis is used in this finite arithmetic average.

## One construction attains the bounds

Read the retained coordinates in increasing distance. To extract the next, move its bit toward a nearest window along a shortest path. Earlier paths touched no positions beyond their starting radius, and all other positions they touched were strictly nearer. In particular the desired original position is untouched. Every original bit in a strictly nearer layer can already be computed, including discarded dependent entries. Current intervening values follow from the known commands. Moving left transports the desired bit unchanged. Moving right XORs a known mask. The sensor thus supplies the bit in exactly its listed number of commands. One trajectory reads any prefix of the list at the stated cost.

For the deadline bound, read the first $t(B)$ retained bits. The encoder can name up to $M$ possible remaining strings with the record. Reuse the same names for each observed prefix. For unnamed strings the decoder can be wrong. The retained coordinates form a basis, so all strings are attainable. This attains the upper count.

For exact readback, first name the farthest $m$ retained bits. If $q>0$, split the record at $M-2^m$ of these names by also naming bit $q$. Each refined group then needs $L(q-1)$ commands instead of $L(q)$. Exactly fraction $\theta$ of the cases belongs to such groups because the retained coordinates are independent on the full affine set. This proves simultaneous attainment of both exact cost bounds. For a nonuniform law the arithmetic mean need not represent the execution mean.

## What is invariant under rewriting?

**A fixed presentation has a location cost.** Take $B(a,b)=1$. The two words

$$
(a,a,b,b),\qquad (a,a+b,a,b)
$$

differ by one forward crossing. Both act as the identity. Put $u=B(a,x),v=B(b,x)$. The firing patterns are $(u,u,v,v)$ and $(u,v,u+v,v)$. A leftmost window gives distance lists $0,2$ and $0,1$. Both leave two independent bits after the movement is known. Their access costs differ.

**Free choice inside the same crossing orbit removes exactly that location penalty.** Suppose before facing the unknown target one may choose any equivalent F19 presentation, at no command cost, and the task is to read the whole pattern. No new input-dependent command is permitted. The bit transformations for any such change are known and invertible, so recovering either complete pattern gives the other. Let $c_i^*$ be the $i$-th smallest of the $n$ raw distances, with multiplicity. Then the optimum profile is exactly

$$
(c_1^*,\ldots,c_d^*).
$$

It attains **all** the previous optima after replacing $c_i$ by $c_i^*$, since every other basis has coordinatewise distances at least as large. No assertion that all presentations of one total action communicate by crossings is needed.

To prove attainability, mark any $d$ independent original firing entries. A selected right entry moves one step left unchanged under a forward crossing. A selected left entry moves right unchanged under an inverse crossing. The inverse is itself a forward crossing on a silent pair, and two forward crossings on an active pair. Thus we may interchange selected and unselected positions while retaining the selected values themselves. Sort these two kinds of positions so that the selected bits occupy the $d$ nearest positions. The resulting profile meets the lower bound simultaneously at every radius. In particular, with $s$ visible positions placed anywhere, the dimension of hidden firing variation is the only remaining parameter besides $n,S$ in these optimally presented costs. A record already given, such as movement, is held fixed throughout this basis transport.

**Also choose the windows.** For $1\le s\le n$ the best possible raw distances are

$$
c_i^*=\left\lfloor\frac{i+s-1}{2s}\right\rfloor,\qquad 1\le i\le n .
$$

At radius $h$ at most $s(2h+1)$ positions can be covered. Write $n=(2r+1)s+z$ with $0\le z<2s$. Partition the path into $s$ consecutive intervals of sizes $2r+1+e_j$ with $0\le e_j\le2$ summing the extras to $z$. Put one window in the middle of each interval. Up to radius $r$ the balls are disjoint and untruncated. At radius $r+1$ all positions are covered, proving the formula.

These optimizations charge only post-selection readback. If the original presentation is installed and repositioning costs commands, use the fixed-presentation theorem. If the task includes preserving historical names or a particular **partial** old firing list, an invertible change of the complete list alone does not settle the revised question.

## An exact entropy identity for any given law

Allow even a non-affine attainable set here. Supply **any** law on it and any deterministic record $R$. Fix an exact adaptive protocol. Write $Y_h$ for the initial entries with distance below $h$ and $A$ for the number of crossings that join positions at the same distance. For each $h$, consider the forest of boundary logs conditioned on $R,Y_h$. For an internal node $v$ let $p_v$ be the conditional probability of its next logged bit being one, and $\pi_v$ the unconditional chance of reaching this node, including the conditioning group. Ignore nodes of probability zero. In bits,

$$
\mathbb E[\text{commands}]
=
\sum_{h\ge1} H(X\mid R,Y_h)
+ \mathbb E A
+ \sum_{h,v} \pi_v \big(1-h_2(p_v)\big).
$$

Indeed each boundary log is injective conditional on its group. Its entropy is the sum of binary split entropies weighted by reach probability, by the tree chain rule. Its mean length is the sum of the same reach probabilities. The boundary lengths plus $A$ count every crossing once. Consequently equality with the first sum requires exactly the absence of same-level commands of positive probability and balance at every reached boundary decision. The binary deficit in the last sum is $1-g(|1-2p_v|)$ in the [December 21 notation](../../Geometry.md).

For an affine space with uniform case law, independent basis bits and no extra record, the first sum is $L(d)$ and the constructive protocol attains it. Conversely, exact worst-case readback by the specified trajectory has the same cost under every input law on that support. One cannot recover a frequency assignment from the exact cost alone.

## One fixed sweep recovers an unknown geometry

Now drop the assumption that the observer knows the actors. Keep the word length, full target domain and nondegenerate ambient comparison. Permit a single prescribed sequence of adjacent forward crossings and the following measurements of **minimum record sizes** across attainable cases. At each step keep the joint bit from the left position before and the right position after, on the same target. At the end allow record sizes for subsets of the positions. These sizes are numbers of attainable answer rows, as in F15. They require support information across cases. One sample on one target would not suffice.

**The sweep.** Move the first actor rightward to the end by forward crossings. Leave its final position fixed. Move the new first actor rightward to the penultimate position. Repeat on the remaining prefix. The schedule is independent of the actor names, all comparison outcomes and the target. There are exactly $\binom n2$ crossings.

**Unmasking theorem.** For any input $x$, even with repeated or linearly dependent actors, the firing bits in the final word read from right to left are exactly

$$
B(u_1,x),\ \dots,\ B(u_n,x).
$$

To see this, at the start of pass $i$ the moving prefix has original labels $u_i,\ldots,u_n$ transformed by the same isometry. Initially that isometry is the identity. Each crossing moves the first actor right unchanged and turns its neighbor by that actor. Thus the leftover prefix is transformed by one further common isometry. In particular each crossing between original indices $i<j$ uses exactly the original comparison $B(u_i,u_j)$.

Let $\lambda$ denote the original firing list. Unprocessed entries keep their firing bits unchanged when shifted left. The bit parked by pass $i$ is therefore

$$
\lambda_i+\sum_{j>i}B(u_i,u_j)\lambda_j=B(u_i,x),
$$

by expanding the original suffix changes. This is an actual execution of the triangular change of coordinates by local crossings. It neither inverts a global matrix nor constructs a new family of actor labels outside the given orbit.

**Reconstruction from sizes alone.** At a crossing let $r,s$ be the entering firing bits and $b$ the comparison. The two-bit record specified above is $(r,r+bs)$. If $b=0$ the record has size at most two. If $b=1$ the current pair is independent, and the input suffix is invertible. On the full domain their direct comparisons therefore attain every pair. The triangular change to $(r,s)$ preserves this property. Hence the record has size four. Testing for four at each step gives every entry of the original comparison matrix in its original order.

The final size for any subset $J$ is $2^{\dim\langle u_i:i\in J\rangle}$ by the unmasking theorem and nondegeneracy. Read these ranks greedily to select a basis of $r$ positions with $n$ tests. For each other actor replace each basis position in turn by that actor. A full-rank replacement means precisely that the corresponding coefficient was one, since the field is binary. At most $r(n-r)$ more tests therefore give the coordinates of every actor, including the zero actor. Along with the comparisons on the basis this reconstructs the entire labeled span up to an isometry. In particular it recovers the actual relation space even when the pairing *restricted to the span* is degenerate. It does not reconstruct extra unused ambient directions.

**Sharpness.** If the actor list is independent, every alternating matrix on $n$ positions is possible with private duals. Final subset sizes alone are then always $2^{|J|}$. Every intermediate two-bit size is two or four, since the list stays independent. There are $2^{\binom n2}$ labeled matrices, so with this interface even adaptive testing needs at least $\binom n2$ such binary distinctions in the worst case. Conversely the intermediate tests cannot generally replace the final ranks. For example, in a silent list $(a,a)$ versus $(a,b)$ with independent silent nonzero $a,b$, the single crossing record has size two in both cases, but the final two-coordinate sizes differ. Without full target support a comparison could be missed, as on the singleton target zero.

[Direct reconstruction](sweep.py) recomputes all firings after each adjacent rewrite on all 16 targets in dimension four. It supplies the decoder only the joint capacities and the requested final subset capacities. It compares its results with the actual comparisons and the linear coordinates of every actor for all 69,904 ordered words of lengths one through four, including repetitions and zeros. Run `python3 -I sweep.py | diff -u sweep.log -` to compare with the [recorded checks](sweep.log).

## Verification

[Sweep.lean](Sweep.lean) proves that every pass of the fixed schedule preserves the triangular coefficients needed for the next pass, and that the resulting list in parking order inverts the suffix firing recurrence. It models a pass by the successive local XOR updates plus application of the moving actor to each crossed neighbor. The link from these recurrences to the actual F18 target and the record-size reconstruction are written arguments. [Cost.lean](Cost.lean) proves the integer binary-tree and forest inequalities for arbitrary trees. The simulation, layer rank bound, balanced encoder, placement and entropy arguments are written proofs. With the prepared Mathlib checkout and Lean 4.36.0 use the following from this directory.

~~~bash
set -eo pipefail
bash replay.sh | diff -u lean.log -
python3 -I check.py | diff -u check.log -
python3 -I sweep.py | diff -u sweep.log -
~~~

[Compiler output](lean.log) and [Python output](check.log) each matched a second run. [check.py](check.py) tests all labeled alternating comparison matrices on one through three positions and a triangle plus one isolated actor in four. It realizes the actors as independent basis vectors with private duals, allowing arbitrary pairing among the actors. Unknown targets are sums of these duals. The resulting triangular map to firing patterns is bijective. Testing all target subspaces therefore tests all linear pattern subspaces for each graph. All nonempty views and record alphabet sizes through the case count are tested.

The dynamic program recomputes firings from actual F18 turns after each F19 rewrite. It examines all adaptive decisions, including arbitrary record partitions within each initial visible group. The encoder can reuse names across such groups since it knows the initial pattern. The search uses the full independent readback cost as an exact protocol upper bound. In a group of $a$ cases with that bound $b$, no total-optimal branch needs more than $\lfloor ab/2\rfloor$ commands, because a command can always be omitted after identification and every earlier one costs at least two cases. The code tests the free placement algorithm separately, preserving each selected value during each move. The final placement check enumerates all window subsets through twelve positions.
