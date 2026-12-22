# Where the anchor argument repeated earlier work

**18 December 2026 • BOUNDARIES**

The last answer changed the example and overstated the advance. In particular, the explanation that independent motion had finally been eliminated was already in this thread. The two-pair calculation does supply a concrete reference and a controller cost. It does not advance the proof that an actual irreversible event must occur.

## Results to carry forward

| What had already been reached | Direct evidence |
|---|---|
| A port selected equivariantly can carry less than a pair. | [The Two-Name Theorem](../../../Report.md#L170) |
| An answer available to each side separately must be constant along chains of equal readings. Some examples have countably infinite repair cost. | [The Common Reference Theorem](../../Report.md#L12) and [cost proof](../../Report.md#L161) |
| A single coupled operation can remove access to every finite common landmark. No premise of independent movement was needed. The same study already had an active synchronized countermodel and a sharp one-bit phase repair. | [Simultaneous Exchange](../Report.md#L70), [countermodel](../Report.md#L139), [repair](../Report.md#L168) |
| A comparison can be generated, acted on, and undone in a closed network. | [Cyclic Return](/Users/will/Developer/obelisk-v6-wt/exchange-visibility/day-review/Review.md#L36), [Two-Lap](/Users/will/Developer/obelisk-v6-wt/exchange-visibility/continued-exchange/Results.md#L28) |
| A static relation can identify its own marks while admitting no actual uses. | [First Record](/Users/will/Developer/obelisk-v7/research/v7/first-record/Occurrence.md#L3), [quiet](/Users/will/Developer/obelisk-v7/research/v7/first-record/FirstRecord.lean#L95) |
| Endogenous choice, a change of every port and permanent use of context can coexist with exact recurrence. | [HISTORY, finite eight-state example](/Users/will/.codex/visualizations/2026/12/17/01a28206-9d02-7413-a046-40832989c066/capacity/Result.md) |
| The visible four-state table admits a commuting lift. | [Boundary lane](/Users/will/Developer/obelisk-frontier/lanes/boundary/FourStateLift.lean#L91) |
| The four-entry comparison on a selected odd triangle can equal the commutator exponent in a specified lift. Visible-only mixed writes cannot read an isolated central sign after merging. A supplied sign-sensitive source suffices, and a reusable sign-sensitive summary costs eight states. | [Unification](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/unified/README.md), [blindness](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/encounter/lane4-sign/Futures.lean#L58), [source criterion](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/unified/rigidity/Raw.lean#L79), [memory bound](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/unified/rigidity/Observer.lean#L41) |

The last two rows use different premises. The shared four-entry expression does not select a noncommuting lift. The separate eight-state examples are also distinct. The HISTORY cycle, the quaternion summary and the recurrent part of the table below have different definitions. Their cardinalities do not establish an identification.

## The Reversible Memory Dichotomy

This is a deduction across the [17-row calculation](/Users/will/Developer/obelisk-v6-wt/higher-frontier-dec18/otherness/Return.md) and the [reversible capacity recurrence](/Users/will/Developer/obelisk-v6-wt/transport-cost/README.md#L31). The new calculation uses one initial state and allows unitary realizations. It does not require all 17 clean preparations.

**Experiment.** Let $d$ be a deterministic readout on words in $A,B$. Define $F(u)(s)=d(us)$. Use the earlier conditional law
$$
D:\quad F(pAA)=F(pBB)=F(pABAB)\qquad\text{for every prefix }p.
$$
A return means $F(w)=F(\epsilon)$ for some nonempty $w$. The empty suffix is allowed. A device starts once in a fixed state, implements each command by its own fixed unitary, and answers $d$ without error whenever the trial stops at length at most $T$. All persistent degrees of freedom count. There is no auxiliary transcript, discarded environment, postselection, fresh memory or external step counter. The two commands and the option to stop and read are supplied. The minimum Hilbert dimension is $M_d(T)$. Classical permutation devices are included via basis permutations.

**Claim.** For every $d$ obeying $D$,

* If the initial future can recur, $M_d(T)\le 8$ for all $T$.
* Otherwise $M_d(T)\ge T-4$ for $T\ge5$, and $M_d(T)=\Theta(T)$. The constants are uniform in the alphabet. This is linear in dimension and logarithmic in qubits.
* If the readout is the full 17-row index, write $N_T=M_{\rm row}(T)$. Then $N_0,\ldots,N_7=1,3,6,10,15,21,28,34$ and
$$
N_{T+4}=N_T+24 \qquad(T\ge4).
$$

**Existing inputs.** [CommonOnly.normal](/Users/will/Developer/obelisk-v6-wt/higher-frontier-dec18/otherness/Common.lean#L114) implies every $d$ satisfying $D$ is a function of the row reached in the 17-row table. For $E=AAAA$, appending or prepending $E$ projects onto rows 9 to 16. The projection $P$ commutes with the steps. Both commands permute those eight rows. [CommonOnly.root and nine_iff](/Users/will/Developer/obelisk-v6-wt/higher-frontier-dec18/otherness/Common.lean#L154) and [positiveReturn](/Users/will/Developer/obelisk-v6-wt/higher-frontier-dec18/otherness/Common.lean#L195) say return is equivalent to equality of the readouts of each row and its projection. Hence when return holds the projected eight-row machine suffices, initialized at row 9. Eight need not be the minimum for a particular sensor.

**A short test for absence of return.** For each row $j\ne0$, join the endpoint reached from 0 to that reached from $j$ under each common suffix of length at most $h$. The transitive closure of equality of these endpoint readings forces equality of a row and its projection exactly when the two lie in the same connected component for each row. A missing connection is witnessed by the indicator of one component. This is the finite equality-of-fibres test, with no restriction on detector alphabet. The minimum sufficient $h$ for rows 1 through 16, in order, is

    5 5 5 5 5 5 4 4 4 5 5 5 4 5 5 5

[check.py](check.py) recomputes all these closures directly from the published table and compares the two step columns to the Lean source. Thus if there is no return, for each positive $k$ some suffix $s$ of length at most five distinguishes idle from $A^k$. Row 0 cannot be reached by any positive word. The suffix can depend on $k$.

**Quantum lower bound.** Let the initial state have support $V$ and the unitary of $A$ be $U$. Perfect discrimination of two deterministic answers forces orthogonal support spaces. Indeed the effect accepting the first answer acts by one on its support and by zero on the other. A common unitary suffix preserves inner products, so the preceding test implies $V\perp U^k V$ for $1\le k\le T-5$. Translating by $U^i$ gives mutual orthogonality of $V,UV,\dots,U^{T-5}V$. Their direct sum needs at least $T-4$ dimensions. This argument already works for a binary sensor whenever it fails the return test. It does not assert that every binary readout has failed that test.

**Sharp capacity for the complete table.** Write $c_t(y)$ for the required slots with visible row $y$, with $c_0(y)=[y=0]$. For each command $a$ let $f_a$ be its step map. Iterate
$$
c_{t+1}(y)=\max\left([y=0],\ \max_{a\in\{A,B\}}\sum_{f_a(x)=y} c_t(x)\right).
$$

For the lower bound, span all reached support spaces in each row for lengths at most $t$. Different rows have orthogonal spans by the exact readout. For a fixed command, predecessor spans therefore occupy their summed dimension after that unitary. The two commands can reuse destinations, explaining the maximum. The initial state needs a slot in row zero. Induction gives $\sum_y c_T(y)$ as a lower bound.

For achievability the counts are nondecreasing. Lay out the slots in each row by their first needed horizon. For each command separately take all slots needed through $T-1$ in that order, assigning each to the next unused slot of its prescribed destination. The recurrence guarantees that every prefix through $t$ maps into the corresponding prefix through $t+1$. Complete each partial injection to a permutation on the whole set. Starting from the one slot at row zero realizes all words through the horizon simultaneously. No time input is used. Reading the detector as a function of the row gives the general linear upper bound.

The first nine entries of $c_4$ are $1,1,1,1,1,1,1,1,2$. The last eight are $1,0,0,1,0,1,1,1$. Direct iteration gives $c_8=c_4+3\mathbf1_{\rm core}$. Each command sends exactly one core predecessor to each core row and none to any earlier row. Consequently adding $3\mathbf1_{\rm core}$ commutes with the recurrence. This proves the formula at all later horizons by induction. [Exact output](exact.log) includes the vectors and permutation checks.

**Boundary of the inference.** This is an implementation cost for a prescribed answer under prescribed continuations. An irreversible machine can store the current row in 17 states forever. A closed reversible machine that exposes that same row after every possible prefix incurs the cost above. Permitting an external sink or resetting the machine changes the problem. [The independence counterexamples](/Users/will/Developer/obelisk-v6-wt/higher-frontier-dec18/otherness/README.md#L27) already rule out obtaining the common-double law or absence of return from bare charge and otherness. The result says where a lost distinction must be carried if global evolution is reversible.

## Search and verification scope

I screened the local active and archived Codex rollout stores. The snapshot contained 743 files, including 329 compressed files and 30 archived files. All 733 indexed thread IDs were represented by filename. Ten first headers differed from the filename ID. One separate embedded export was checked separately for the relevant terms. Forks and continued rollouts can share messages. These are storage counts, not counts of independent studies.

The screen used user and assistant message records, excluding commentary from the answer search. I used a second focused search for the common-double equations, the 17-row table and reversible capacity. I inspected relevant primary files in the SignArrow worktree, other v6 studies, v7, the frontier lanes, the Palomar unification and HISTORY. I found the two parent arguments separately. I did not find the exact single-start dimension recurrence in the results I examined. This is not a literature priority claim or an audit of every proof.

The combination here is a written proof with an independent Python arithmetic check. I read the earlier Lean statements and did not rerun their builds or claim a new Lean certification. The script constructs actual permutations and checks reachable transitions for 15 horizons up to 1024. Those samples are checks. The recurrence proof handles arbitrary horizons. To reproduce from this directory run `python3 -B check.py`.
