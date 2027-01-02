# 4. The gap between recurrence and inevitability

The 14-command witness refutes a particular inference. Words can recur while the opportunity they need is repeatedly missed. There is an exact price for repairing this within a specified class of service obligations.

## 4.1. Contract

Use the three-name hub experiment of the main report. Every ordered pair of different names is available. Fix one function $h$ of the current **grade** of the common resident. On a command prefix that still agrees, compute the grade using the shared model. The activation hypothesis under test is the following.

> In an infinite run, for each context that occurs infinitely often immediately before commands, each of the six commands occurs infinitely often in that context.

We test this obligation with and without a ban on consecutive identical direction labels. It imposes neither a clock nor any particular activation order. It explicitly constrains infinite traces. Even a unique recurrence obligation does not make an unstarted execution begin. The precise number of *context values* is being minimized. The service mechanism, its scheduling memory, authenticated output, observation of the grade and absolute grade calibration are separate resources.

Write the launch grades as $A=a$, $S=x$ and put $y=a+x$. All three are charged. Every subsequent shared state has two distinct grades on this same triangle. On a matching prefix that touches both L and R simultaneously, the shared resident must still be at its full launch value. This follows from the excursion theorem and is stronger than grade equality.

## 4.2. Local law and its two sharp converses

**Repeats allowed.** Exposure is inevitable for this opening iff
$$h(x)\ne h(a)\quad\text{and}\quad h(x)\ne h(y).$$

If a context other than $h(x)$ recurs infinitely often, the obligation requires `LR` in that context, which exposes the split. If only $h(x)$ recurs, the two successive shared grades before and after every sufficiently late `AL` cannot both have that context under the displayed test. Yet `AL` must recur. This proves sufficiency.

Conversely suppose $x$ shares a context with $y$. The word `AL` four times returns the spoke to the original signed launch, visiting only those two grades. The analogous four `AR` turns do the same. Four `LA` and four `RA` turns each restore the hub at home, and `LR RL` are silent there. Repeat this whole block. If the collision is instead with $a$, first apply `LA` at home to set the hub grade to $y$. The same construction now uses $x,a$. The finite preparation has no effect on the infinite obligations. This is an explicit signed evasion in both cases.

**No immediate repeats.** Exposure is inevitable for this opening iff $h$ is nonconstant on the triangle. Infinite agreement requires infinitely many departures, since some context recurs and owes every command. Once away, only the same spoke and the hub can touch without exposure. Without repetition their five-step return is compelled by the agreement hypothesis. Every such interval visits all three grades, hence a context outside the launch class recurs if the colouring is nonconstant. This forces the missing cross. Conversely a monochromatic triangle admits the exact 14-cycle.

The existence of such an avoiding word depends only on the grade labels although the receipts here are signed. The independent [elimination test](context.py) builds the actual reachable safe graph with 44 vertices, or 57 when remembering the prior label to forbid repeats. It checks all 27 trit assignments in both variants on both banks. This finite test supplements the proof.

## 4.3. The global minima are 15 and 3

Use one fixed context map for **all** ordered hot launches, without an installed register holding the unknown starting grade.

**With repetitions, the exact condition is a proper colouring of the hot graph.** Every hot pair can occur as $x,a$. A colour class must therefore span a totally isotropic subspace for $B$. Its dimension is at most four. On such a subspace charge is linear, so at most eight elements have charge one. The 120 charged grades require at least 15 classes.

Choose a four-dimensional totally singular subspace $D$ and a basis $u_1,\ldots,u_4$. Such subspaces exist for the plus-type form on both banks. The compiler constructs them from the covering menus below. Use
$$f(v)=(B(u_1,v),\ldots,B(u_4,v)).$$
The kernel $D^\perp=D$ contains no charged vector. Two hot grades have charged difference, so their colours are distinct. There are at most 15 nonzero colours. All are necessary and each contains exactly eight charged grades. This gives **15 values in four bits**. In plus type of dimension $2m$, the same two bounds are $(2^{2m-1}-2^{m-1})/2^{m-1}=2^m-1$ and $2^m-1$ attained by the maximal singular projection.

**Without immediate repeats, the exact condition is that no hot triangle be monochromatic.** Two colours fail already on six abstract vertices. Choose five mutually hot independent actors $u_1,\ldots,u_5$ from the [generated eight](generated/partitions.json), and add $u_0=0$ as a mathematical vertex. Label edge $ij$ by the charged grade $u_i+u_j$. Each ordinary triangle has three hot labels summing to zero. In a binary edge colouring of the complete graph on six vertices, some vertex has three same-colour incident edges. Either one edge between those neighbours has that colour or all three have the other colour. This is the standard $R(3,3)=6$ argument. Rust also checks every one of the 32,768 binary assignments on both embedded examples. The zero vertex is never used as a live charged actor.

Three suffice. The projected hot triples have form $i,j,i+j$ with nonzero different four-bit labels. In the following partition of 1 through 15, no row contains the XOR of two different members of itself.

| Class | Labels in decimal |
|---|---|
| 1 | 1, 8, 10, 13, 14 |
| 2 | 3, 4, 5, 9, 11 |
| 3 | 2, 6, 7, 12, 15 |

This partition has a compact native circuit. Write the four bits low first as $a,b,c,d$. Set
$$p=ac,\quad q=bd,\quad r=(a+b)(c+d).$$
The two output bits are
$$a+b+p+q+d,\qquad b+r+p+c.$$
All additions are XOR. This is the norm from the field with sixteen elements to the one with four, in coordinates $\omega^2=\omega+1$, $z^2=z+\omega$, applied to $(a+b\omega)+(c+d\omega)z$. The field description explains the short circuit. Neither field nor any new operator is needed in the language. [Colour.lean](lean/Colour.lean) checks the two outputs and absence of a monochromatic line directly.

**Three `change` products are optimal on the four-label-bit interface.** All 35 possible unordered triples $i,j,i+j$ are attained, checked from the native projections. One can also lift two different nonzero labels to charged $v,w$ and toggle $B(v,w)$ if necessary by adding to $v$ a member of $D$ orthogonal to $v$ but not to $w$. The two functionals on $D$ are independent. This addition preserves both charge and label.

An exact finite certificate in [context.py](context.py) assigns the 15 labels to unlabelled classes in increasing order, either inserting into an existing class containing no conflicting pair or starting the next unused class up to a limit of three. The first violation already contains a whole line, so every pruning is final. Every valid partition has a unique first-occurrence ordering. All 336 feasible partitions have sizes 5,5,5. Every nonconstant linear combination of two bits encoding the three distinct answers must have weight 5 or 10 on the 15 labels, hence weight 5, 6, 10 or 11 on the full cube. With at most two products one can annihilate the coefficient of the last product in a nonzero output combination. That combination is affine plus at most one product of affine forms. If its two factors have independent linear parts, change affine coordinates to those factors. The result is balanced when the remaining coordinates appear, and otherwise has weight four or twelve. For dependent parts it is affine. None of these weights is possible. Three is sharp for two-bit trit encoding from this four-bit record. We make no global product claim over different observation alphabets.

## 4.4. Where the comparison bits come from

The [cover experiment](cover/COVER.md) uses Core repair on actual probe readings and proves that six charged probes are necessary to hit every charged launch in dimension eight. The context compiler finds their two-dimensional common kernel and extends it to a four-dimensional totally singular space within their span. The four labels are obtained by XOR on the six comparisons. No new input column is introduced.

| Bank | Six held charged comparison actors | Four resulting basis vectors | Positive products to prepare the menu |
|---|---|---|---:|
| E | 1, 8, 32, 64, 128, 23 | 40, 72, 9, 151 | 3 |
| U | 14, 32, 64, 128, 23, 1 | 96, 174, 15, 55 | 3 |

This realizes the bit costs on supplied current values. For a shared trajectory, one can track the common model in a controller initialized with $A,S$ if legal activation and state maintenance are supplied. Direct sensing at every cut would require a real route to the intended current value and six calibrated scalar reads with matched versions. During an agreeing split there need not be any privileged port exposing the common-model grade. The test never treats those reads as free physical inputs.

On 1,120 hot triangles there are 960 same-colour edges for the three-class test, and no monochromatic triangle. The 960 edges give 1,920 directed pairs. Each such edge has two choices of launch endpoint and either of two other grades may initially be the hub. No opening is counted twice since the third grade is differently coloured. This gives **3,840 of 6,720 ordered openings** admitting an evasion when repeats are allowed. The three-class circuit covers all openings when repeats are disallowed. The 15-class circuit covers all openings under either rule.

## 4.5. Generalizing beyond this geometry

[Fair.lean](lean/Fair.lean) treats a finite state list and a finite list of pairs of edge predicates. A rule requires infinitely many occurrences of the second predicate if the first occurs infinitely often. On the subgraph of agreeing edges, infinite evasion is equivalent to a reachable nonempty strongly connected edge support in which every present trigger has a response. Equivalently there is a finite path to a nonempty closed walk satisfying all the implications. The walk can then be repeated. See [the hypotheses and proof map](lean/FAIR.md), including the finite maximal-history qualification.

For a finite explicit graph one can restrict to reachable vertices, decompose into strongly connected components, remove internal edges triggering a requirement with no internal response, and repeat. A component containing a cycle passing all requirements supplies a witness. The removed edges cannot belong to a fair recurrent support. Prefix reachability uses the original agreeing graph, since excluded recurrent edges can still occur finitely often. In the context experiments all outgoing edges of a failing context trigger its missing direction. The code therefore discards the entire affected class inside that component. With $N$ explicit vertices, $M$ edges and $r$ rules, a direct implementation with linear SCC passes takes at most $M+1$ deletion rounds with $O((r+1)(N+M))$ predicate and graph operations per round. The small checker uses repeated reachability scans instead, with a conservative $O((r+1)(N+M)^4)$ bound. A compactly specified controller can have exponentially many explicit states.

For a reversible reachable graph, if every **exact** legal edge of every recurrent state must recur, one reachable separating edge suffices. Otherwise a fair infinite avoiding path cannot remain in a strict subset, since any recurrent vertex can return to the launch and reach that separating edge. The Lean theorem gives the precise converse with the outgoing-edge premise. These are standard finite-state recurrence methods applied to the native geometry. No unconditional fairness principle has been assumed.

## 4.6. A sharp controller for an intervention that is actually issued

Consider deterministic service with **no adjacent identical commands** on the shared machine. It sees only the current ordered pair of grades and a finite control state. The three grades of the installed hot plane may be charted at setup. The duty is to issue every command infinitely often at each recurrent **mobile grade**. This is stronger than the three-colour requirement and suffices for either colouring. The controller may run on the agreed model, comparing actual replies with it until they disagree. No access to an unaddressed split resident is used.

**Optimum.** Three control states suffice and are necessary. At that minimum the recurrent period is exactly 18. If the split is launched afresh with the current signed pair, at any point of the shared orbit, the best possible worst-case time to a differing touched reply is **four commands**, including the exposing command.

**Memory.** On any infinite shared service the joint state is eventually periodic. For each recurrent mobile grade, only two hub grades are possible. Each of the six labels requires a distinct state on the orbit, so at least three control states are necessary. At equality, each recurrent grade has all six ordered-pair and control combinations, each issuing a different label. In particular each grade has two departures (`AL` or `AR`), two movements of the hub (`LA` or `RA`) and two silent commands.

**Period.** One recurrent mobile grade is impossible because a departure changes it. Suppose there are just two. Before and after each departure the hub must be the third grade. For each mobile grade, two of its three states with this hub are already used by departures. The other hub must be visited, by moving there and moving back. These are the only two hub movements per mobile grade. The two silent labels must run at the other hub, as the remaining third-grade hub state is used to leave it. Thus between two arrivals at a given mobile grade its two visits consist of one immediate departure and one visit with four commands before departure. Around the four cyclic departures there are two immediate transitions, one at each mobile grade. They must be consecutive on this four-cycle since arrivals alternate grades. These three consecutive departures must alternate identical-side labels `AL AR AL` or `AR AL AR` to respect the repeat ban. The first and third then issue the same label at the same mobile grade, a contradiction. All three grades recur, hence 18 states.

**Delay.** Only a departure from the launch mobile value can open a difference. One subsequent contact is necessary to see it. Among 18 positions just six are departures, so some starting cut has at least two other commands before its first departure. No service in this class can achieve worst-case delay below four. This bound concerns **an unknown cut on a serving orbit**. A deliberately aligned single test can still take just two.

**Construction.** [service.py](service.py) uses the measured three-grade action table. A first construction takes an Euler circuit through the six ordered pairs, with a loop and the two possible grade changes at each pair. This candidate needs five commands from some cuts. To meet four, the six departure gaps must all be three. The compiler searches two blocks with one departure each, a reverse-direction motion involving the opposite name and a loop, keeping full coverage, closure and three states per pair. It obtains

~~~text
(AL RA LR) × 3    (AR RL LA) × 3
~~~

Each departure is followed by a touch of the opposite name. Therefore the fresh split is exposed on command two, three or four, depending on cut. Both halves visit all three mobile grades. For the first block the two effective moves send the shared frame $(u,v,uv)$ to $(v,uv,u)$, a cyclic permutation. The silent move does nothing. The second block has the same product. Thus even the signed common state returns. This proves attainment on every hot plane. Rust independently checks all 18 rotations on 26,880 signed launches, with 161,280 cases at each delay, and reverses the actual shared execution.

**Pricing the controller.** Assign the three visits at each ordered pair local indices 0, 1 and 2. Each current pair and index has a unique successor pair and index. These 18 combinations run around a single cycle, so the augmented update has an unlabelled inverse there. Local memory needs two bits, with one unused pattern. A separate copy of the agreed grade pair, if needed, takes three packed bits on a commissioned triangle. A direct read of the two grades uses four comparisons to two held calibrated actors on this plane. A raw request takes three bits. The chosen chart, stable actors and routing of the named request are supplied. Tracking the shared counterfactual from an observed initial frame avoids assuming a live shared port when the installation is split. On mismatch the recorded result and any required undo evidence are separate obligations. The serving-cycle inverse makes no promise about a failed physical branch.

[ServiceE](native/ServiceE.obl) and [ServiceU](native/ServiceU.obl) prepare grade 3 by one positive product and execute the 18 actual grade turns on the common operand versions, including six silent attempts. The selector synthesis uses four grade bits and two control bits. Five original `derive` trees recover the three command bits and two next-index bits. They contain 149 textual `change` nodes in total per bank, before any sharing. A grade-only `covers` claim fails. Core separately executes the transition and the output classifier, with first-occurrence class labels decoded by the generated five-bit label table. See [generated rows and trees](generated/service.json) and [raw Core output](evidence/service-core.json). These are compiler work and two alternative descriptions of the controller. The native cycle is unrolled. Choosing the next instruction from the computed bits, delivering it and maintaining the installation remain execution responsibilities. A reversible prescription to do the right thing still cannot compel its invocation.

