# Exact cost of keeping a form available

[Local classification](Classification.md) · [Full-readout construction](growth.py) · [Partial checks](partial.py) · [Underlying finite memory theorem](../weave-01a28a52/Theorem.md)

Take a finite connected component of N charges with at least one edge. Start in any signed charge. An external command names a signed actor and chooses which input place it occupies. Multiply on that side when legal. Otherwise leave the register alone. Each command permutes the unsigned charges, since x ↦ x+B(x,a)a is an involution. All commanded actors, both forms, both sides, and all initial preparations are available. These are proposed experimental controls.

The readout gives the current charge and, on a designated subset D, also its form. At any stopping time through h commands the answer must be exact. One device, one permutation or unitary per command, one readout, no external clock or disposal. We count classical states or complex Hilbert dimension for this task. We do not require it to realize additional identities among command words as operators.

## The formula

Draw an arrow x → y on each positive edge in each direction for which **some** command takes x to y and transmits the distinction between its forms. In the two transmitting and one-sided families every direction is available because the command can choose sides. In the preferred-form family this requires at least one enabled order between x and x+y. Let d(x) be directed distance to D, infinite if unreachable.

At step t a charge x is live if d(x) ≤ h−t. Now consider walks of length h ending at x in the **undirected** positive graph, with stays allowed. Score one for starting live. Score one more for every step along an edge arriving live. Stays score zero. Let s(x) be the largest score. This walk measures accumulation of necessary space. The walk can use resets as well as transmitting edges.

The exact minimum is the sum over x of the following contributions.

| Family | Contribution at x | Full readout total |
|---|---:|---:|
| Both transmit | 1 if s=0, otherwise 2 | 2N |
| Preferred form | 1+s | N(h+2) |
| First or second only | 2^s | N·2^(h+1) |

A charge-only readout has D empty and always costs N. With full readout every step may arrive live, so s=h+1. With one-sided transmission and the register **always** in the transmitting place, the full price drops to 2N. Fixing it always in the erased place retains the exponential price. Thus ignoring one input can cost more than ignoring both. A constant output always returns to one preferred form. An external overwrite can aim all histories at either of two distinguishable forms, depending on the command.

## Proof

Different charges are distinguished immediately. At a fixed charge the two forms are distinguishable within the remaining horizon exactly when the charge is live. A distinguishing word cannot merge its two trajectories before observation. Conversely the commands witnessing successive arrows work on either possible current form.

For completeness, at each time t group reachable memory states after at most t steps by the intended charge and, if live, form. In a quantum device use the span of their supports. Groups are mutually orthogonal because some allowed common suffix and final measurement separate them with certainty. The pulled-back effect has eigenvalues one and zero on the respective supports. A fixed command preserves dimensions and orthogonality. Thus each next group must accommodate the sum of predecessor sizes for that command, maximized over commands and idle. Start with one per group at t=0.

These bounds are attained simultaneously. Keep each old point in its idle successor pool, enlarge pools to the required sizes, and keep all previously assigned arrows. They still have the required destinations as groups coarsen. For each command independently map the remaining old sources injectively into free positions of the required pools. Complete the partial injections to permutations after the last step. Basis permutations attain the same quantum dimension. This is the [earlier recurrence](../weave-01a28a52/Theorem.md) specialized here.

Write M for total pool size at a charge. For an invisible destination the recurrence takes the maximum predecessor total over its neighbors and itself, because each command has exactly one predecessor charge. At a live destination consider the three families.

* Both transmit. Every predecessor used is live, with one point per form by induction. Each command is bijective there, so both pools have size one.
* Preferred form. A command arriving at form one must transmit from a live one, or be idle on it. That pool stays at one. A command can send both forms of any neighbor to zero by supplying the preferred external form. This includes merged predecessors. Thus the total is the maximum of the old local total and one plus the largest neighboring total.
* One-sided. Each neighbor can be reset into either destination form by choosing the external form in the transmitting position. Hence both pools have equal size, each the maximum of its idle predecessor size and the largest neighboring total. The total is the maximum of the old local total and twice the largest neighboring total.

At time zero the total is one plus the live indicator. These recurrences are exactly the three increasing functions of the maximum walk score in the table. For the first family a live charge was also live one step earlier, so the cap at two causes no issue. This proves both bounds.

## A closed form and a sharp separation

When every edge transmits in both directions, d is ordinary graph distance. The earliest possible final stretch of the walk with no more live visits has length at least ceil(d(x)/2). Indeed after the last live visit with k steps left, its distance to D was at most k and the walk can add at most k. Conversely at k=ceil(d(x)/2) take a shortest path point k steps back from the endpoint, then finish along that path. Fill the earlier steps by walking backwards from that point, always taking an edge. Each step backwards increases the allowed distance by one. Thus

    s(x) = max(0, h+1−ceil(d(x)/2)).

For a single observed charge on a three-charge line at h=3, the scores are 4,3,3. The both-input cost is 6, the fully enabled preferred-form cost 13 and the one-sided cost 32. Disable every order in the preferred-form law. Then only the observed charge is ever live, and scoring visits there must be separated by departures. The scores are 2,2,2 and the cost is 9. Full readout gives 15 for both preferred-form laws. Restricting what is visible separates two laws that full-readout **cost** identifies. Full observations still distinguish their actions.

## Only two positive long-run slopes in the preferred-form case

Fix a nonempty D and a finite connected graph. Let A consist of the charges of finite directed distance to D. If A contains an edge, alternate on that edge until a bounded number of steps remain, then go to the desired endpoint. Reserve at least the larger directed distance of its endpoints and enough steps to travel to the destination, spending any excess on stays. Each alternating step scores. Thus every s(x) is h+O(1). If A is independent, two scoring arrivals cannot be consecutive. Alternate between any charge of D and one of its neighbors, reserving bounded travel time. This attains h/2+O(1). Hence the total cost divided by h tends to N or N/2 respectively. With D empty it tends to zero.

In particular, observe just one charge p. A **single** arrow from any other charge into p doubles the asymptotic slope compared with no such arrow. The comparison holds even when just one directed order is enabled in the entire population, which is allowed by the classification. This is an operational test of the approach to an observed participant, independent of the total number of productive encounters elsewhere.

## A different price for the same operations

Fix a legal multiplication tree on t independent form bits, with prescribed charges at all leaves. Place its final bit alongside an arbitrary calculation g(y) on disjoint inputs and report their XOR. Count two-input ANDs with affine Boolean operations free. In the transmitting and one-sided families the tree reduces to an affine form. The price stays C(g), by adding or removing that form. In the preferred-form family any disabled gate kills the product, so again the price stays C(g). If all gates are enabled, the output is the product of all t locally named bits, up to affine renamings. The price is exactly **C(g)+t−1** by the [fresh conjunction lemma](../multi-cut-complexity/REPORT.md).

For the lower bound, anchor all t bits at one. While at least two remain, the first AND involving one of them directly must exist by nonlinearity. Its operand is xᵢ XOR L with earlier gates independent of the remaining x variables. Substitute xᵢ by L XOR the operand's anchored value. This makes the gate affine and deletes it, retaining the anchor at a fixed y and preserving the conjunction there. After t−1 deletions set the surviving original input to zero. The conjunction vanishes for every y, leaving g. This proves the lower bound and ordinary multiplication attains it. Repeated leaves break the independence assumption. This is a price for one compiled answer. A one-sided law can cost no ANDs and still require exponentially growing closed memory under repeated external overwrites.
