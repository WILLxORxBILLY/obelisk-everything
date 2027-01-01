# 73 · A witness can certify a sign and still miss the event

[Pinned gate](https://github.com/WILLxORxBILLY/obelisk-everything/blob/236709c22440870b68d6deb5b2673135c3f27af8/new/joint-acquisition-frontier/ORIGINAL-EIGHT-TERMINAL-WITNESS-20270101.md) · [Boundary](REPORT-71.md) · [Composition](REPORT-72.md) · [Simulator](succession/gates.py) · [Native programs](succession/programs.py) · [Explorer](succession.html#return)

We use the [seven-action entry](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d49caaaf20aca1e1b27137e36eb16ce3cf09aec3/new/joint-acquisition-frontier/EIGHT-TO-GATE-20270101.md) and the exact terminal reference in the question. These constructions and their separated action lower bounds are prior results. The new question is what has to be true **at the connections** of each operation.

## Same requests, two observation contracts

Start with the actual ordered eight E or U roles. Keep the ordered parents of a positive encounter at 0 and 1. The authorized open attaches their product at M, grade 3. A positive test at the parent pair licenses the product; occupation of the incidence is additional. At the silent pairing with role 6 holding 64 the ordinary `turn` leaves 3 and `produce` gives zero. A separately permitted write by `other` into the very same M gives 67. The first nine roles' sole relation changes support from $\{0,1,M\}$ to $\{0,1,6,M\}$, and the obstruction of [67](REPORT-67.md) changes from zero to one. No independent singular operand was supplied.

| Bank | Subsequent positive installation, actor then recipient | Installed ordered grades ending in M |
|---|---|---|
| E | (8,5) (0,1) (5,1) (1,2) (2,6) | 1, 96, 100, 8, 16, 99, 36, 128, 67 |
| U | (8,5) (5,3) (3,6) (0,1) (5,1) | 14, 96, 11, 100, 16, 99, 36, 128, 67 |

Take $X$ at 7 and $A$ at 6. In the temporal menu retain the first signed sample of $X$. In the terminal menu open the second junction W through the positive encounter of $X,A$, retaining both parents, and hold the actual ordered product $W=XA$ of grade 164. For a test with observed signed return $X'=(-1)^\theta X$:

* Two time-separated signed samples of the same lineage give $\theta$ by XOR if their sign convention is stable.
* One terminal closed-product reading of $W^{-1}X'A$ gives $\theta$ if W and A are still the same signed relations in the relevant sense. The order matters.

Allow an independent late central target flip. Then $\theta$ is the formal inversion parity XOR this fault. For negative $\theta$ use an authorized central correction or six positive hits ABCABC in the stipulated menu. The gate test is over before those correction calls. If present, retire W against the **current corrected** product. Reverse the five positive writes, undo the silent addition and retire M against the current parents. For signed arithmetic the controls use ordered right multiplication and right multiplication by the inverse on undo, including at the silent step. These are expressible algebraic conventions. They do not follow from the unsigned write.

The [underlying witness calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f2a5a5c5caa77229c934483508b95004b6443fb/new/joint-acquisition-frontier/ORIGINAL-EIGHT-TERMINAL-WITNESS-20270101.md) already checks 90,112 witness histories. [This replay](evidence/sc-gates.txt) independently checks both menus on the same 44 requests, two banks, 256 starting representative assignments, two late target choices and two correction menus. All **180,224** formal executions restore the original ordered signed bank. Each program updates all 256 representative alternatives by bit slicing. No distribution on them is used. All four pinned 22-action grade traces are compared at each step against the original [input bytes](succession/inputs/eight.json).

## Local law and price

At each requested boundary use the following explicit decomposition. A leg is an independently interruptible working connection. Demand and egress are counted separately. Each body uses the actual incoming data and produces its response on the indicated handoff. The current-role connections of adjoining requests must pass the [seam criterion](REPORT-72.md). Thus the authority at the first cut is relative to the given original sockets. Subsequent authority follows by composition without new identity values.

| Requested body | Input legs besides request and egress | Total legs |
|---|---|---:|
| Open M or W | Both retained parents | 4 |
| Turn, inverse, exceptional silent addition, or negative response | Actor and current destination | 4 |
| Individual temporal sample | Current target | 3 |
| Terminal invariant read | W, returned X, current A | 5 |
| Retire either incidence | Both current parents and that child | 5 |
| Central correction | Current target | 3 |

The negative response consumes this demand even though its grade and signed word are stationary. Omitting the request, accepting an unrelated reply or advancing a sample count instead does not satisfy the directed tests. When a request is consumed the same grant cannot be reused. Re-arming requires a new authorization. It cannot be claimed merely because the same input pattern returned.

| Base menu | Structural actions | Refusals | Signed reads | Request windows | Directed tests | Payload inputs |
|---|---:|---:|---:|---:|---:|---:|
| Temporal, nine roles | 22 | 1 | 2 | 25 | 99 | 49 |
| Terminal, ten roles | 24 | 1 | 1 | 26 | 107 | 55 |

The counts of directed tests are sharp in the unrestricted partial-footprint, directed pairwise exclusion model of 71 with an independent fault at any call. They count uses of constraints. The circuit can be reused. Bidirectional pair checks instead cost 74 or 81 across these windows. Inputs count the vulnerable operand handoffs, with one designated connection per operand use in this model. A central correction adds one window, three directed constraints and one input. Six H hits add six windows, 24 constraints and 12 inputs. These are not interchangeable tariffs. They exclude time, free delivery, autonomous selection and extra diagnosis of a corrupted reference. A different decomposition, for example a single fused read/write socket, requires its own count.

For each of 704 signed request scripts we tested every proper mask at every armed request, including omission, a missing actor, lost current target, bypassed comparison leg and disconnected output. All 303,248 partial proposals were prevented from advancing the guard. Repeating the otherwise legal full transfer before a new authorization was rejected in every case. The negative controls without that guard still produce the same signed results in multiple worlds. A controller variable in this test is only the pending bit. The scripted offers come from the test harness. The simulation does not infer physical availability from a grade or carry a global version identifier.

## What eight rows really store

For these particular paths the original eight labels remain a basis at every cut. Store the ordered basis grades and an eight-bit incidence mask per open implicit payload. Express a role's mask in these basis coordinates. If an implicit target changes, XOR the actor's mask into it. If an explicit row $j$ changes by actor mask $a$ with $a_j=0$, leave the implicit grades unchanged by adding $a$ into each implicit mask with coefficient one at $j$. This is ordinary substitution in a basis. The code independently compares every expanded packed row against the directly updated nine- or ten-role calculation. W stays fixed while X moves. No extra grade was preinstalled. The implementation keeps sign fields separately. Its Python working memory exceeds this representation bound.

Eight independent grade rows are sharp in a spanning-subset encoding at rank eight. Nine usable roles are necessary for full rank with the five dependent axes. With nine the target is outside the unique dependence, and [70](REPORT-70.md) gives a character reversing just its sign at the installed cut. Every closed product on those nine is blind. A paid tenth role introduces the distinguishing relation. For a given basis, one arbitrary implicit nonzero grade has 255 possibilities and distinct comparison answers, costing eight bits. Two independent arbitrary choices cost sixteen bits. The latter is a general mask tariff, **not** a lower bound on the fixed grades 67 and 164 in this experiment.

At the terminal read there is a sharper signed storage distinction. The eight current basis signs can vary independently. In fact starting root reorientations correspond bijectively to grade characters on the initial basis, and the right products transport them as characters on the current basis. The signed M is determined by the fixed installation convention and those basis signs, since it is unchanged by the test and its support omits X. Without a witness the two observed-sign alternatives can have identical entire current nine-role signed bank. Choose opposite initial orientations on root 7 and an opposite late target flip. The current target then agrees and that root has not acted on the other eight. The initial sample or W differs. Thus **one further independent bit** is necessary and sufficient for the relative distinction given the current signed bank at that cut. In the terminal-only invariant menu it is embodied by the retained W relation. This data count does not buy the tenth usable incidence or the right to observe its sign. Retaining the reported result through a complete reset also needs a distinction outside the reset payload or recoverable side information.

## Does signed equality rescue stale presentations?

Use the exact freshness problem of [69](REPORT-69.md). The ten target presentations run from the start of the test through the last hit, including both sides of the refused request. Old versions remain eligible for replay, but an independently protected current comparison can check their tags. The test is before optional late perturbation and correction. Read-only sampling does not create another presentation. The following strengthening concerns the **collision criterion**, not granting a sign sensor to the controller.

For each legal word, compare all pairs of presentations for equality of the entire signed target, using the stable signed product. Some grade collisions disappear. Numbering presentations 0 through 9, exactly 16 words lose pair (0,9) and four lose (1,8). However, within **each** of the six sequences of levels used in 69, the union of colliding pairs over the words of that shape is unchanged. The result holds for both rosters for every starting orientation. Changing starting signs transports by a character, constant at repeated grades. [Reproducible certificate](succession/gates.py) computes both unions directly.

The lower bounds in 69 therefore apply even when replays must match the signed value as well. A controller restricted to a specified level transition and current color makes the same color change across the shape. Hence it must separate every pair in that shape's union. The earlier upper bounds continue to work.

| Interface | Minimum tags |
|---|---:|
| Strict sixteen with refusal bit | 2 |
| Broad 44, reversible symmetric level-based rule | 5 |
| Broad 44, only success/refusal available | 6 |

The five-color lower bound uses the symmetry and reversible permutation hypotheses of 69. It need not hold for a device allowed new sign-dependent decisions. No finite tags exclude old identical packets indefinitely with no revocation. With direct exclusive handoff there is no independent need for historical tags. A fresh right to issue and a protected response phase are distinct from a tag.

## What adversarial execution actually shows

[ShadowsE](succession/ShadowsE.obl) and [ShadowsU](succession/ShadowsU.obl) run the positive control ABCD [E] DCBA. Its original target and returned target coincide even as signed words. The native program evaluates zero, one or two stationary attempts, computes alternate equal operands and checks the same relative product. The integrity facts on the right of the Force judgments are audit ground truth. The pure program has no operator that can assert what physical transfer occurred.

| Alteration | Terminal sign relative to initial | Required response condition |
|---|---|---|
| Genuine execution | positive | Pass |
| Omit or duplicate the refusal | positive | Violates the request cut |
| Use an equal-signed actor or W | positive | Violates the actual operand path if a separate route was used |
| Return the retained entry X | positive | Bypasses a required continuing side |
| Two separate contacts | positive | Fails joint transfer even with both marginal counts correct |
| Reverse one actor use | negative | Literal discrepancy, subject to calibration |
| Reverse only W | negative | Wrong reference produces the same reported discrepancy |

A copy term illustrates equal values. Physical alternative wiring, stop and split are modeled in [cut.py](succession/cut.py) and [seam.py](succession/seam.py). The [native replay](evidence/sc-path.txt) additionally regenerates 352 two-alternative programs from eight declared inputs. It checks 19,888 signed terms and 17,952 computed profiles. Native continuations are compiled test cases for the measured alternatives. They are not an autonomous conditional actuator.

The last two rows explain why the [new joint fault price](https://github.com/WILLxORxBILLY/obelisk-everything/blob/63d61ad024ff21806a6f0e07f2515deccda819a0/new/joint-acquisition-frontier/REFERENCE-FAULT-PRICE-20270101.md) explicitly protects its reference or pays for redundancy. Under that study's arbitrary target and one non-target flip promise, the single trusted W theorem no longer applies. Equal-signed substitution is an even different defect. Perfect decoding of the relative sign still cannot establish a transfer on a bypassable route.
