# A hidden reset makes the cost of a single answer grow like Fibonacci

[Program](cost.py) · [Output](cost.log) · [Lower bounds at every cut](bounds.json) · [Permutation witnesses](machines.json) · [Native controller check](receipts/controller.json)

Consider the [governor's five-bit controller](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/thread-synthesis/README.md). Ask for the next receiver alone. Ordinary contact and cyclic rotation permit 32 different response trees. A 32-state reversible machine answers indefinitely. Now give the experimenter one additional command, clear the hidden orientation bit. The 32 response trees remain distinct. The charge parity K is still conserved. Yet every exact closed reversible implementation now needs unbounded space, even for this one binary question. A closed unitary implementation has exactly the same minimum dimension.

Clearing the bit is my proposed intervention. Its availability does not follow from the historical controller. The result prices faithful answers after that intervention. It says nothing about the feasibility of adding the intervention to the original circuit.

## The general finite theorem

Fix finite states X, total deterministic commands f and a readout o. Every x can be prepared. A single device has fixed preparations, a permutation per command and one fixed readout. At any chosen stopping point after any word of length at most h the answer must be exact. The device need not reproduce the internal state, obey additional group identities or work beyond h. There is no free clock, disposal, or incoming transcript. Alternatively allow arbitrary mixed preparations, fixed unitaries and one fixed terminal measurement.

Let P_r identify x and y when all words of length at most r, including the empty word, yield equal answers. Compute P_0 from o. Refine by the previous class and the previous classes of every successor. A command f, or the formal idle I, sends each class C of P_r into a unique class of P_{r−1}.

Begin with one unit per class of P_h. At each step r down to 1 assign each coarser class D the number

    c'(D) = max over f including I of Σ_{C with f(C) ⊆ D} c(C).

**The sum at P_0 is the exact minimum, both in classical states and in complex Hilbert dimension.** This is also proved in the [parallel synthesis](../Five-01a289a3/Derivations/Growth.md), including the independent product below. It extends the [earlier full-readout recurrence](../grand-synthesis-1218/Weave-dynamics.md) to changing requirements as the remaining time shrinks.

For necessity collect, at time t, all reachable preparations after at most t commands, grouped by the P_{h−t} class of the intended state. In the quantum case take the span of their supports in each group. Distinct groups are orthogonal. Some common suffix produces two different certain answers, so the pulled-back effect for one answer has eigenvalue one on the first support and zero on the second. This holds for every pair of supports across those two classes. One unitary preserves dimensions and orthogonality of all predecessor groups it sends to D. Their dimensions therefore add. The same space can serve different commands, hence the maximum. The idle term counts earlier preparations still present. Classical permutations are a special case.

For attainment start with one point per initial class. At each step coarsen the labels of all existing points by idle, then enlarge each pool to its required size. For each command keep every arrow previously assigned. Those arrows still land in the correct coarsened pool, since the same logical transition determines the shorter response tree. Assign all remaining old sources of that command to unused destinations in their required pools. The sum guarantees space. Different commands can independently reuse a destination. Newly created points need outgoing arrows only in the next round. Complete each partial injection to a permutation at the end and read the P_0 label. This proves sufficiency and gives a unitary witness by using the points as an orthonormal basis. A measurement between commands is unnecessary. Deterministic intermediate answers could also be read by a projective measurement on these basis states.

## The controller calculation

Write the state as (a,b,c,d,z), read a, rotate (b,c,d) cyclically by S, and let E set z to zero. With ⊕ denoting binary addition, ordinary contact A is

    b=0    (0, 1⊕a⊕d⊕z, a⊕c⊕z, 1⊕a, 1⊕z)
    b=1    (1, 1⊕a⊕c⊕z, 1⊕a, a⊕d⊕z, 1⊕z).

All three preserve K=a⊕b⊕c⊕d by substitution. A and S are permutations. E forgets z. All commands here are separately selectable, including a standalone rotation. The table counts physical states for the single terminal answer.

| Menu | Future classes | h=0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A |30|2|4|8|16|28|30|30|30|30|30|
| A,S |32|2|4|16|32|32|32|32|32|32|32|
| E |2|2|2|2|2|2|2|2|2|2|2|
| A,E |32|2|4|8|30|47|80|128|208|336|544|
| A,S,E |32|2|4|16|46|76|122|198|320|518|838|

For A,S,E the first four partitions have 2,4,16,32 classes. After three levels they are discrete. For h≥3 the first h−3 transfers therefore use the discrete partition. Weights u on z=0 and v on z=1 start at (1,1). E adds both into zero, A exchanges the halves and S preserves them. Consequently (u,v) becomes (u+v,u) for u≥v≥0.

The final three transfers give **30u+16v**. Here is a short finite certificate of the formula on the entire cone. Each coordinate after any transfers is a maximum of finitely many linear forms with nonnegative coefficients by distributing sums over maxima. On the two generators (1,0) and (1,1) the terminal pairs are (14,16) and (22,24). On their sum (2,1) the pair is (36,40), exactly additive. A form maximizing at the sum must therefore maximize on both generators. It stays maximal on their positive span. The last nine rows of the output contain all intermediate weights for these three evaluations. Thus for Fibonacci numbers F₁=F₂=1 the exact answer for h≥3 is

    30 F_{h−1} + 16 F_{h−2}.

The distinction that drives growth is invisible on the reset step. It becomes readable through later choices. Removing all subsequent access to z by allowing E alone leaves the price at two. Keeping access but removing E caps the price at 32. The combination imposes the growth. If only K is due, two states suffice for all three commands forever.

## Checks and limits

The program compares the backward demand calculation with explicit forward permutation constructions on 15,330 small menu, detector and horizon cases and all five rows through depth nine. It checks every reachable logical/physical pair at each cut. The native finite operation independently checks the stable controller partitions and analyzes the first six synthesized machines. The proof of optimality is mathematical. The native program does not optimize quantum devices. No physical law, noisy lower bound, priority claim or Lean verification is asserted.
## When two machines genuinely multiply

Give two problems the same deadline and require both answers. Permit every pair of commands, including independent idling on either side. Allow every pair of starts. Then **the exact minimal dimension of the joint machine is the product of the two separate minima**. This holds even if one shared quantum device is allowed.

At each remaining depth the joint classes are rectangles. Equality of both marginal trees gives equality on every paired word, and a distinguishing word in one factor can be run with idle in the other. At the first layer each rectangle has weight 1. If weights factor now, a predecessor sum over a rectangle factors into two sums. The maximum factors too because the two maximizing commands can be selected independently. Induction and summation prove the assertion. Thus two independently accessible copies of the controller need 46² = 2,116 dimensions at depth three. Two reports of the very same start under the same commands need 46, since one decoder can return its answer twice.

The intermediate cases are measurable. On two independent bits let each local command set the bit to a specified value. Allow a nonempty E of paired reset values. Both outputs are due at every stopping point. A destination in E takes the entire preceding population, and one outside E stays at one by idle. Hence N₀=4 and Nₜ₊₁=|E|Nₜ+4−|E|. Diagonal resets, three corners and all four corners can have identical individual command menus, the same four initial records, and respective depth-three costs 46, 121 and 256. In the last case the product bound is attained even without independent idle. The number 46 also occurs for the controller. Their next costs are 94 and 76, so equating mechanisms by that match would already fail one step later.

There is a general test between these extremes for full product starts and paired commands whose projections contain each local command. Joint response classes still factor because any one local experiment can be extended to a paired experiment. At a step with product weights, a particular destination attains its product upper bound exactly when at least one allowed pair (including simultaneous idle) maximizes both positive predecessor sums. This tests common attainability rather than correlation. It is a local test. A deficit at one cut need not survive later maxima.
