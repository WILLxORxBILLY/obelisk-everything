# Can the charge be its action?

[Interactive experiment](index.html) · [Lean proof](Probe.lean) · [Kernel log](check.log) · [Native audit](audit.log) · [Nine rules](contrast.log) · [Receipts](verify.log)

## Three things we can distinguish

Let F(a,x) be what charge a does to charge x. Its entire action is the function A(a) taking x to F(a,x). The movement record keeps only whether each x changes. The serial encounter H(a,b) applies b to a test input and then a. The surviving target of a acting on b is F(a,b).

* If distinct charges have different effects on some input, a charge is recoverable from its action. The [exact criterion](Probe.lean#L15) is Obelisk.recovery_iff_constant_on_fibres. In a separated comparison table where positive means movement, the changed-input set already suffices. If invisible duplicate labels are permitted, their identity cannot be recovered by this method.
* Once an ordered serial experiment is specified, its total action is function composition. The guarded [signed-word theorem](Probe.lean#L21) realizes that reading. A static pair supplies no order and no instruction to run a serial experiment.
* Requiring A(F(a,b)) to equal H(a,b) for every pair **is precisely associativity of F**. Associativity of composing functions says nothing of this kind about evaluating one function on another charge. In our completed action model H(a,b) cannot even be the action of *any* single charge for a positive pair.

The [previous proof](../translation/RESULT.md) concerned a total algebraic product, including multiplication on silent pairs. The present F acts directly on charges. In particular a silent action may leave a target unchanged. These are different operations on the same labels.

## Strongest reduction on 15 active charges

Take the comparison graph from the completed four-bit system. The 15 vertices can also be represented as the unordered pairs of six names. Two different pairs are adjacent if they intersect. A physical rule is a deterministic function on two active charges with one active output. Require that it respect relabelings of this graph. A second requirement says that some distinct actions commute and some distinct actions do not. Here commuting means agreeing in both orders on every possible target.

[The classification](Probe.lean#L513) and [selection theorem](Probe.lean#L541) force

    F(a,x) = x                 if B(a,x) = 0
    F(a,x) = a XOR x           if B(a,x) = 1

Thus a moves x exactly when their actions fail to commute. Neither identification occurs in those two hypotheses. There is no assumed associativity of F, preservation, shared output, no-absorption rule, or prescribed match between the graph and either observable.

To see the entire search, equal inputs must return their common value. On each of the other two kinds of input, the stabilizer of the pair fixes only the two inputs and their sum. In the six-name model, for disjoint pairs the sum is the remaining pair. For adjacent pairs it joins the two unshared ends. The choices are uniform within each kind, giving nine rules. The Lean proof uses 16 explicit comparison-preserving permutations, checks them and proves that every input reaches one of three representatives by these relabelings. They serve as mathematical changes of names only. The [independent calculation](natural.py) also checks all 720 relabelings and counts the fixed outputs.

| On silent distinct inputs ↓ / On positive inputs → | Actor | Target | Sum |
|---|---:|---:|---:|
| Actor | 105 | 105 | 105 |
| Target | 105 | 0 | **60** |
| Sum | 105 | 105 | 105 |

Entries count unordered pairs of distinct actors that fail to commute, out of 105. Requiring both kinds of behavior leaves one rule. Equivalently, if the graph itself is defined to be noncommutation and has the specified shape, its relabeling-invariant self-action is unique. The graph shape is supplied. Mere distinctness of the functions is insufficient. Always copying on positive contacts and fixing everything else gives 15 distinct functions and 105 noncommuting pairs.

## A smaller theorem with no binary geometry

For a symmetric irreflexive relation, suppose the same test detects movement and failure to commute. The [universal copying rule](Probe.lean#L292) passes exactly when every two distinct neighbors of each vertex are adjacent. Equivalently the graph is a disjoint union of cliques. If a and p are silent to each other but both see x, copying both ways would send x to different answers in the two orders. Silent actions must commute. This is a local obstruction to erasure, with no imposed global recovery.

[Even one inert output can be allowed](Probe.lean#L329). Assume at least one edge, and for every ordered edge a,x there is a different neighbor p of x silent to a. If no encounter ever yields a third value outside the two inputs and zero, every hit copies or erases. A copy a acting on x would force p acting on x to do neither, by commuting the two actions. That leaves only erasers, which all commute. This contradicts the edge. With one designated inactive value, a genuine third active output is forced. No vector space or symmetry of the rule is needed for this argument.

In the 16-profile model including zero, [the same test plus relabeling invariance](Probe.lean#L458) forces the usual exchange even allowing zero as an output. This is a different theorem from the active-only classification. The weaker assumption of mixed commutation alone has only been used here on the active-only carrier.

## Without relabeling invariance

On the 15 active charges assume motion and noncommutation both read B, and positive results are active. A probe silent to both inputs commutes past the acting charge and fixes its target. It therefore fixes the result. [Confinement follows](Probe.lean#L55) and the options on each positive contact reduce to copying or XOR.

[The finite enumeration](audit.py) is exhaustive by the following argument. Suppose edge ij copies on target ik. Each edge kℓ disjoint from ij is silent to ij and sees ik. It cannot also copy there. It must send ik to iℓ. Commuting it with ij forces ij to copy on iℓ as well. A single copy forces a block of four at that endpoint. Each actor has two such blocks. Two disjoint copying actors would have overlapping blocks, since the edge between the two chosen endpoints is a common target. Consequently the set of copying actors is pairwise intersecting. Such a family lies in one star or in a triangle and has size at most five.

There are 1, 15, 60, 80, 30 and 6 possible families of sizes zero through five. Each selected actor can copy on the first block, second block or both. Exact calculation checks all resulting 6,634 rules for the required commutations and noncommutations. At most 5 × 8 = 40 of the 120 directed contacts copy. Six rules attain this maximum. The other **at least 80** contacts generate. This count is a written argument plus exhaustive calculation. The local obstruction and propagation are independently Lean-checked. The bound does not include arbitrary rules that can erase to zero.

## What the whole action retains

[No single charge](Probe.lean#L151) can act like the two-action composite on a positive pair in the completed model under movement, silent commutation and active positive output. The proof constructs three probes y,b,b+y all moved by the composite. A single charge cannot move all three since the third bit must be the XOR of the first two. For the standard composite A(1) after A(2), probes 5,2,7 give 6,3,5. [Three movement tests suffice and any two fail](Probe.lean#L194), even if a second test is chosen after seeing the first, by following the composite's branch.

With the standard rule, the three ordered inputs (1,2), (2,3), (3,1) give the **identical function** on every probe. The three surviving targets are respectively 3,1,2. The full composite, even with arbitrary subsequent common function compositions, cannot distinguish them. Across all 120 ordered contacts there are exactly 40 functions. Each has three factorizations. 

[Three side labels are necessary and sufficient](Probe.lean#L246) for recovering the target from the full composite. The displacements x XOR H(x) lie in {0,a,b,a+b} and evaluating at a gives the surviving target as a displacement. Choose any representative factorization for each attained H, then tag which of the three nonzero displacements is needed. [Keeping the actor](Probe.lean#L278) suffices with no further data. The cost is three labels, or two fixed binary digits, distinct from the earlier sign bit for a different target. All decoder results are applications of Obelisk.recovery_iff_constant_on_fibres. These are bounds on readings, not claims that a physical system keeps side information.

## Reproduction

Run `bash replay.sh >replay.log`, `bash check.sh >check.log`, `python3 -B audit.py >audit.log`, `python3 -B natural.py >natural.log`, `python3 -B contrast.py >contrast.log` and `python3 -B verify.py >verify.log` in this directory. The kernel checks the rank certificate inside Probe.lean independently of rank.py. Lean 4.36.0 runs with one job and warnings as errors. The local launcher checks the native binary and every saved native request is replayed with its expected SHA-256 digest. This study makes no priority claim.
