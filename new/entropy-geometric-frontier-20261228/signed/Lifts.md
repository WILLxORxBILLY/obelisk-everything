# The signed actuator and the price of undo

[Main study](README.md) · [Exact controls](lifts.py) · [Control log](lifts.log) · [Auxiliary laws](lifts.json)

## Forecast, command and undo at the same slot

[Integration 02](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dbb591059736ef0b4bbbfcfa6093f62923e438c3/new/integration/report-02/01-representation.md#L5-L20) restricts a belief to the span of future likelihoods. Its [closed realization test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dbb591059736ef0b4bbbfcfa6093f62923e438c3/new/integration/report-02/01-representation.md#L30-L43) assumes total words, all point preparations, fixed terminal questions and no intermediate release. [Blueprint 02](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4efcd5ce3e97d15ea0769f9d176a7630a1e3cf9/new/blueprint-realization/REPORT-02.md#L64-L72) separately refines by the actual command and successor at each supplied slot. These tests concern different interfaces. The following calculations specialize them to [the packet parser](../clocks/Return.md).

Every letter is available. A letter carries the name and actual input word. On a fresh slot install the word. Hold on a miss. On a hit temporarily answer the request, undo the temporary edit and clear the slot. Consider three contracts.

* Report the current slot, including the name, and the eventual hit or miss with the correct reply on hits. Then 295 point classes suffice, since the reply on a hit is the supplied target and the address evolves autonomously. The present label requires them all.
* Prescribe the actual command on a hit, hold for agreement or turn by $c_0$ for disagreement. The [star operation](../enact/README.md#which-operation-is-physically-allowed) keeps the other eight rank bits fixed and reverses the sign. A common request separates the two signs on each active name by command, and those bits suffice under composition. There are $1+286+8\cdot2=303$ live classes. This counts information needed to issue the command. If the physical bank separately retains the rest of the word, that storage remains chargeable.
* Require recovery of the entire held word at any stop. There are $1+286+8\cdot512=4383$ classes.

These are deterministic point tests under the supplied controls. The last two admit distinct initial classes which a common hit sends to the same fresh class. Even withholding the readouts until a chosen stop cannot give bounded closed reversible realization if the sign or word is itself terminally readable. The total-letter map on the corresponding predictive simplex misses a vertex. Alternatively a sufficiently high positive power of the letter returns a finite permutation to identity, whereas the two images stay merged. The first interface avoids this obstruction by its transpositions.

## Exact branching cost

Assume the [Blueprint receipt interface](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4efcd5ce3e97d15ea0769f9d176a7630a1e3cf9/new/blueprint-realization/LIFT.md#L3-L25). Undo knows the **full input letter**, the current internal code and one saved receipt with $R$ values. It cannot consult older receipts or lost commands. The inverse must restore the preceding code and reject unused combinations. All live classes can start. Let $n_i$ be the held-class count at name $i$, $n=\max n_i$. Finite live space for unlimited use exists exactly when
$$
R^2\ge n,\qquad
\text{least total codes}=\sum_i n_i+\left\lceil n/R\right\rceil
\quad\text{when feasible}.
$$

Let $C$ count fresh codes and $c_{i,x}$ the copies above each held class. On a letter installing class $(i,x)$ the fresh codes need $C\le R c_{i,x}$. The same letter closes all classes at that name, forcing $\sum_y c_{i,y}\le R C$. Combining gives $n_i\le R^2$. Also $C\ge\lceil n/R\rceil$ by positivity. Conversely take this least $C$ and one copy per held class. On installation save the old fresh index as receipt, possible since $C\le R$. On closure divide the old class index by $R$, using quotient as fresh index and remainder as receipt. A miss keeps the code with zero receipt. The successor slot and known letter distinguish all three operations. Undo checks the ranges and installed class, so the lower bounds are attained simultaneously.

Names alone need $R=1$. Sign control needs $R=2$. Whole words need at least 23 receipt values, attained with 4,405 codes. Restricting to one code per live class raises the latter minimum to 512 receipt values. Receipts can accumulate without bound. The independent cost of retaining input letters is excluded. [Report 18's wire](../clocks/README.md#31-one-letter-at-a-time-with-actual-packet-words) instead exchanges a guest rank and recovers that input from the output. Its full-domain 151,040-state bound has a different inverse interface.

For a deliberate closing test chosen solely from a held name, the next code and receipt together recover the old sign under the second or third contract. At an elapsed-time preparation their conditional information about that sign, given the name and test, is therefore exactly $H(X\mid R_{\rm name})$. The same argument at naturally occurring hits uses the law **conditional on closure and letter**. The worst-case receipt capacity does not use either measure.

## The best stationary binary action

Now leave the parser. Keep the name fixed. Ask for a binary output sign $Y$ that approximates the conditional reflection $JX=2m-X$, where $m=E[X\mid i]$, while preserving the input law at that name. This is a separate stationary operation. Allow holding or toggling $c_0$, observing the necessary ranks and retaining any stated auxiliary state. No ordered-product braid is asserted.

At one name let $p$ be the probability of an actual reversal. Since both means equal $m$,
$$
E[(Y-JX)^2\mid i]=4(1-m^2-p),\qquad p\le1-|m|.
$$
Indeed $E[(X+Y)^2]=4(1-p)$ and the two directional flows agree and cannot exceed the smaller sign mass. Even an unrestricted stationary binary action thus incurs error at least $4|m|(1-|m|)$. Every nonzero active bias on the uniform-name crossing sphere obstructs equality of pivot probability and defect under this contract.

The eight other rank bits identify a pair $z$ at this name. Let $a_z\ge b_z$ be its two word probabilities conditional on the name, including the mass of the pair. An operation confined to those pairs has exact ceiling
$$
p_{\max}=\sum_z2b_z
       =1-\sum_z(a_z-b_z).
$$
This equals $1-|m|$ iff the signed differences all have the same weak orientation. To attain the ceiling, pair each minority atom with a piece of equal mass from the majority and fix the remaining majority piece. This involution uses one extra copy exactly on each strictly biased pair with both signs present. That many extra states are necessary for deterministic reversible motion since each such majority must both move and stay. The construction supplies an auxiliary law **conditioned on the word**. It need not produce fresh independent choices on repeated calls.

For a concrete separation, split the 256 pairs into equal halves. Give each pair equal total mass. Use positive odds $3:1$ on one half and $1:3$ on the other. Compare with equal odds throughout. Both have zero name bias and the identical signed block, variance and conditional sign entropy. The ceiling drops from one to one half. Apply the split at a single active name of the counted packet to keep the entire signed chart. The raw conditional projection changes.

## One independent private register

Strengthen the test. Use a private register with at most $H$ positive atoms, independent of the whole packet. Require a permutation preserving that product measure and each pair. The register may change pointwise. No fresh ports or receipts enter this map. For one biased pair write $a>b>0$ and $\rho=b/a$. The sharp contribution to the move probability is
$$
2b\,\frac{1-\rho^{H-1}}{1-\rho^H}.
$$
No finite register of this kind attains $2b$. Balanced pairs already admit a swap without memory. Forced pairs cannot move.

For proof, a permutation preserving a finite probability law takes each atom to an equal-weight atom. A minority label of weight $v$ can move only to a majority label of weight $\rho v$. Match as many equal-mass opposite atoms as possible, independently at each mass. Swapping matched pairs and fixing the rest is optimal even among all permutations. Draw an arrow from each matched minority label to its associated majority label on the *same list* of auxiliary weights. Each label has indegree and outdegree at most one. The weights decrease strictly, so the list splits into geometric chains. The fraction of mass with an outgoing arrow on a chain of length $k$ is
$(1-\rho^{k-1})/(1-\rho^k)$, strictly increasing in $k$. One chain of length $H$ attains the bound. A uniform register of any size cannot move on such a biased pair.

The three-state correlated construction for a single biased pair and this finite independent obstruction both use reversible permutations. The [unused-sign theorem in Integration](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dbb591059736ef0b4bbbfcfa6093f62923e438c3/new/integration/report-02/04-refinement.md#L1-L15) concerns a different experiment involving quantum encodings and common commands. Its numerical information bound is not used here.

## Simultaneously optimizing across the packet

Now include the name probabilities in $a_z,b_z$ and index all pairs by $z$. Let $B$ be the total mass of balanced pairs. For each distinct ratio $0<\rho<1$ write $w_\rho=\sum_{z:b_z/a_z=\rho}2b_z$. The exact best whole-packet move probability with one common private law is
$$
B+\max_S
\frac{\sum_\rho w_\rho \sum_{v\in S:\ \rho v\in S}v}{\sum_{v\in S}v}.
$$
Here $S$ ranges over **sets** of at most $H$ positive numbers with maximum one, connected by edges joining $v$ and $\rho v$ for any listed ratio. This is a finite search. Start at one and adjoin any adjacent vertex, rescaling the maximum back to one, up to the size limit. Every connected set can be built along a spanning tree. All weights and controls in this optimization are chosen for the specified input, with no inference that the source supplies them.

Indeed if an auxiliary weight $v$ has multiplicity $d_v$, the matched count along its edge is exactly $\min(d_v,d_{\rho v})$. It counts layers $j$ containing both endpoints in $\{v:d_v\ge j\}$. Both numerator and total weight therefore add over these layers. The normalized value is a weighted average of set values, and each set splits in turn into connected components by the same argument. Keeping the best component cannot lower the value. Conversely normalize any candidate set and perform the swaps independently on each **disjoint** word pair. This proves sufficiency with the same auxiliary law for all of them.

With two labels the gain over $B$ is $\max_\rho w_\rho/(1+\rho)$ when biased pairs exist. At the [rational crossing](../clocks/README.md#110-all-these-crossings-can-occur-none-passes-the-hidden-plane-test) use uniform completions within each sign. All eight absolute biases are different. Two labels can therefore help only one active name. The optimum chooses the one with $m=-145/10519$ and has whole-packet move probability $1317004/774545527$. The correlated ceiling is $37456/1546293$, still below $U=145408332/5421818689$. The least squared error even with correlated copies is $168901328/16265456067$.

The [exact data](lifts.json) include optimal shared weights, per-name moves and the separate optima if private preparations may depend on the name. [The check](lifts.py) enumerates 1, 8, 120 and 2,276 new connected sets at sizes 1 through 4 and verifies each winning involution. It also tests individual ratios through size 12, all 720 permutations for each of 30 small product laws, and receipt radices 1 through 512. Run `python3 -I lifts.py | diff -u lifts.log -` here. Add `--git` with the pinned objects fetched to check the four cited source hashes, or `--build` to regenerate the JSON.

## Unavoidable random memory can reveal arbitrarily little

Keep the pair-preserving stationary permutation and allow a finite auxiliary $K$ prepared conditionally on the complete raw word $W$, counting only its positive joint support. Require the full ceiling $\sum_z2b_z$. Then the minimum conditional entropy in bits is exactly
$$
\min H(K\mid W)=\sum_{z:a_z>0} a_z h_2(b_z/a_z).
$$
Every pair must reach its own ceiling. A minority word moves with certainty and a majority word moves with probability $b_z/a_z$. The move bit is determined by $W,K$, giving the lower bound by conditioning. Storing exactly that bit and swapping the moving pieces is the correlated construction above.

In contrast, if any strictly biased free pair exists, **the infimum of $I(W;K)$ is zero and no finite auxiliary attains it**. Attainment would give an independent product law, already excluded. For the constructive limit take one such pair with ratio $\rho$ and $h\ge2$ labels. Give the minority the conditional distribution $\beta$ proportional to $(1,\rho,\ldots,\rho^{h-2},0)$ and the majority the distribution
$$
\alpha=(1-\rho,\rho\beta_1,\ldots,\rho\beta_{h-1}).
$$
Swap minority label $j<h$ with majority label $j+1$ and fix the rest. Their joint masses agree exactly. The common part of the two conditional distributions has mass $1-\alpha_h$ since only the endpoints differ, with
$\alpha_h=(1-\rho)\rho^{h-1}/(1-\rho^{h-1})$.

For a whole packet take one coordinate for each distinct strict ratio, conditionally independent given $W$. Prepare every coordinate with its majority law except the corresponding one on a minority word. Apply that coordinate's swaps on the pair and hold the others fixed. Balanced pairs swap without a coordinate. Every conditional law of $K$ contains a common subdistribution of mass $c=\prod_\rho(1-\alpha_h(\rho))$. Equivalently an independent flag of probability $c$ selects the normalized common part, with the remaining branch allowed to depend on the word. Revealing that flag only increases information, giving $I(W;K)\le(1-c)H(W)\to0$.

This limit charges increasing finite capacity and concerns a stationary joint law at one step. It grants neither a fresh independent source at every step nor a way to run repeated stochastic redraws from a fixed private state.
