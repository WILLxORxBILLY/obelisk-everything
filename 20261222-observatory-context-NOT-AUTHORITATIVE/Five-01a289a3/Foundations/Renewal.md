# The price of the next fault

**A worked reduction across all six sessions.** J065 supplies an error-correcting relational table. O059–O060 and P006 ask how a permitted family of probes changes cost. B013–B014 ask what one initial preparation must support under many futures. C029–C031 distinguish free commands from one internal schedule. P036 supplies the full-readout case of reversible lifting. X012 supplies the comparison with a growing, irreversible menu. This chapter adds a command model to the five-site example and solves it. The commands are a choice made here. The source does not assert that physical faults obey this choice.

## 1. Derive the source, including its gauge

Let $n$ named sites carry binary labels $c_i$. Store only $x_{ij}=c_i+c_j$ over $\mathbb F_2$. Flipping every label changes no entry. Conversely, equality of all differences fixes the labels up to that flip because a single reference reconstructs every relative label. Thus there are $2^{n-1}$ tables. A change to a set of $s$ labels changes exactly $s(n-s)$ edges, so the minimum distance is $n-1$.

Write $m=\binom n2$. For $n\ge5$ an intact table and any one erroneous edge give $m+1$ mutually exclusive histories per template. Distinct templates have disjoint such neighborhoods by the distance bound. The complete promised input therefore identifies a pair $(c,e)$ with $c$ understood modulo the flip and $e\in\{0,\ldots,m\}$, zero meaning intact. The coordinates are derived from the raw input on this promise. There is no free reference bit.

For edge $ij$ every third site votes $x_{ik}+x_{kj}$. The $n-2$ paths are edge-disjoint. At most $t$ votes fail with $t$ faults. Even with the queried edge withheld a strict majority works for $n\ge2t+3$. If $n-2\le2t$, flip label $i$ and partition the other $n-2$ disagreements into two groups of size at most $t$. Complementary corruptions give identical visible entries and opposite required answers. This proves sharpness for that prompt. Repair maps $(c,e)$ to $(c,0)$.

For five sites, a triangle audit asks the parity of its three edges. The intact part cancels. A positive reply means the triangle contains the faulty edge. On the all-negative branch three triangle tests cover at most nine edges, so detection needs four. ABC, ABD, ABE, CDE suffice. After two negatives at least five histories remain, too many to locate by two more answers. The five cyclic triples ABC, BCD, CDE, DEA, EAB give distinct syndromes to all eleven histories. The ten sides and diagonals have respectively two consecutive hits or one hit. Zero has none.

| Target with the repaired table retained | Unrestricted supplementary bits | Old triangle questions in the worst case |
|---|---:|---:|
| All future answers depending only on the intact table | 0 | 0 |
| Did a fault occur? | 1 | 4 |
| Which fault, including none? | 4 | 5 |

Unrestricted marks must be written before the merge. An audit restricted to the repaired table cannot recover even one erased fault bit. The enumeration in reduce.py counts 10 optimal fixed detection panels and 12 optimal fixed identification panels. It also generates all 176 inputs, repairs them from their edges and runs native finite recovery.

## 2. Change just the permitted continuations

Freeze one template. The question after any word is $h(e)=1_{e\ne0}$. Define the reset $R(e)=0$ and an involution $S_i=(0\ i)$, exchanging intact with fault $i$ and fixing other faults. This is a logical controlled fault on the promise space. Blindly toggling a physical edge would permit a second fault and leave that space. Implementing $S_i$ on the promise space is possible by decoding, swapping and recoding. This assumes the necessary gates.

Compare four cases. In each the machine is redesigned for deadline $T$, uses a fixed permutation or closed unitary per command, must accept every start, and must answer exactly at any chosen stopping time through $T$. Count the entire state set or complex dimension. There is no external memory of elapsed time. The general slot lemma in the accompanying reversible proof gives the same optimum in both classes. Its necessity uses orthogonality of all histories separated by a common suffix. Its construction keeps already used slots, takes a maximum across commands and extends partial injections. An ordinary irreversible forecaster pays just for its distinct futures.

### Only reset

All positive faults remain equivalent. There are two reports. At each step the reset brings every slot into the intact answer and the single old fault slot must remain usable. Starting from two slots gives $D_R(T)=T+2$. With the constant report “which intact template?” the cost per template falls to one. The physical input table is unchanged.

### Only swaps

After one more test, $S_i$ followed by the activity report identifies whether the old fault was $i$. Together with the empty word these tests distinguish all $m+1$ starts. The given permutations already attain that lower bound. Thus $D_S(0)=2$ and $D_S(T)=m+1$ for $T\ge1$.

### Reset and freely chosen swaps

The stable forecast is still exactly $m+1$. Yet the machine must now admit both erasure and reintroduction along every branch. For $T\ge1$ start with one slot per fully distinguishable fault label. At each stage with at least one future command still available after the stage, let $A_s$ be the intact multiplicity and $B_s$ the common multiplicity of each positive label. The symmetry is exact by induction.

$$
 A_0=B_0=1,\qquad A_{s+1}=A_s+mB_s,\qquad B_{s+1}=A_s.
$$

Indeed reset sends everything to zero. To reach a specified positive label a swap can send zero there, or another command can leave that label fixed. The larger multiplicity is $A_s$. The maximum is taken independently at each destination, because a different permutation is being completed for each command.

At the last step only two answers need to survive. The largest demand for the clean answer is $A+mB$ by reset. The largest demand for the faulty answer is $A+(m-1)B$ by swapping one label. Merely keeping all old faulty slots requires $mB$, no larger. Therefore

$$
 \boxed{D_{R,S}(0)=2,\qquad D_{R,S}(T)=2A_{T-1}+(2m-1)B_{T-1}\quad(T\ge1).}
$$

The scalar recurrence $A_{s+2}=A_{s+1}+mA_s$ has roots $(1\pm\sqrt{1+4m})/2$. The positive root $\lambda$ dominates and its coefficient is positive since $A_0=1,A_1=1+m$. The exact storage growth is $T\log_2\lambda+O(1)$ bits. Even one addressable fault gives the golden ratio. It comes from competing predecessor requirements. It supplies no probability of an event and no duration for one tick.

### The same commands on a visible internal clock

Supply a phase $j=0,\ldots,m$. From $j<m$ apply $S_{j+1}$, from $j=m$ apply $R$, always advancing phase modulo $m+1$. Ask for phase and activity. All starting phases are permitted. This is one autonomous map. The phase is charged and reported. The change in tests makes the comparison explicit.

Before the first reset, the report singles out zero and successively the labels $j+1,\ldots,m$. Each newly queried label is the unique source that would be zero immediately after that swap, since earlier distinct swaps have left it alone. All remaining positive labels share one answer sequence. After reset the future is independent of the old fault. At phase zero there are $m+1$ classes and at phase $j>0$ there are $m-j+2$. Thus

$$
 n_*=(m+1)+\frac{(m+1)(m+2)}2-1.
$$

These classes stabilize by $m-1$ tests for $m\ge1$. At phase zero the last untested positive label is already a singleton after $m-1$ swaps. At every other phase at most $m-1$ swaps remain. The only missing images on the stable quotient are the $m$ faulty classes at phase zero, because every non-reset step is a bijection of the underlying fault space onto the next phase.

**Exact late cost.** For $T\ge m-1$ the starting demand is $n_*$. Each additional step sends all current slots to distinct slots by injectivity. None can land in the report “phase zero, faulty.” The original $m$ mutually orthogonal starts with that report must still exist there. This adds at least $m$ at every step, even when the remaining deadline is short. Conversely, reporting the full stable class suffices. For a single map, a missing image keeps one original slot forever, and each other label can use the sum over its predecessors. That sum never decreases and is at least one. Summing gives exactly $m$ new slots per step. Hence

$$
 \boxed{D_{\rm scheduled}(T)=n_*+mT\quad(T\ge m-1).}
$$

This proof gives a more general criterion. For one autonomous finite map, if all stable classes absent from its image can be separated from that image by the immediate report, partial readout costs the full stable amount from the stabilization deadline onward. The proof only uses the orthogonal subspace of the initial missing classes and the impossibility of entering its reports.

## 3. Numerical consequences

For $n=5$, $m=10$, $n_*=76$. Each entry counts a machine for **one** intact template.

| Deadline | Reset | Swaps | Free choice of both | Fixed schedule including phase |
|---:|---:|---:|---:|---:|
| 0 | 2 | 2 | 2 | 22 |
| 1 | 3 | 11 | 21 | 34 |
| 5 | 7 | 11 | 3,171 | 92 |
| 9 | 11 | 11 | 554,211 | 166 |
| 10 | 12 | 11 | 1,947,221 | 176 |
| 20 | 22 | 11 | 960,622,442,821 | 276 |

Demanding the intact template too multiplies every entry by sixteen. Immediate readout separates the templates and no transition mixes them, so both the lower bound and a disjoint construction add. Merely permitting sixteen initial templates with the template unobservable makes no such demand.

**Why the contrast with COPY survives.** In X012 the closure of the menu only grows. After passing to future classes, a strict move cannot return. Each strict incoming layer therefore adds one possible degree of polynomial growth by summation. Here a swap feeds a different predecessor back into a label that reset emptied. The two multiplicities recur together and the dominant root exceeds one. With the external choices removed, the composite one-map model pays only a fixed number of missing directions per step. Compression to a common list of current answers would have identified the last two freely controlled models, hiding the whole distinction.

The [calculation](reduce.py) compares the formulas with a separately implemented general recursion for $m=1,\ldots,10$ at fourteen horizons, constructs actual permutations through three steps and checks every reachable source/slot pair. The [native control receipt](receipts/control.json) independently computes the four stable quotient sizes. The [triangle](receipts/triangle.json) and [cut](receipts/cut.json) receipts check restricted recovery. The long-horizon counts are integer calculations on multiplicities. No large machine is instantiated. The asymptotic and scheduled equalities above are written proofs.
