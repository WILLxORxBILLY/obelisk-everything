# What can otherness set in motion?

**The Obeliskal Theory of Otherness · Propagation**  
[Interactive experiment](Reader.html) · [8K plate](Sweep-8K.png) · [Session synthesis](sessions/synopsis.md) · [Proof log](verify.log) · [Numerical checks](numeric.log)

The earlier [dynamics chapter](../Otherness-Dynamics/README.md) assumed that no proper nonzero subspace of differences stays closed under one update. This pass tests that assumption. **A deterministic rule that respects every comparison symmetry can rearrange the directions supplied to it. It cannot produce an independent direction.** Yet a symmetry-respecting *set* of possible changes can propagate every distinction. The distinction between giving one answer and admitting several is decisive.

## 1 · The result about memory

Let $V$ be a binary vector space with nondegenerate alternating comparison $B$. Thus $B(x,x)=0$, comparisons add in both entries and different states have different comparison rows. These assumptions describe the completed comparison model. Bare inequality of two names supplies less structure.

Every $E_q(x)=x+B(x,q)q$ preserves all comparisons. In this section use it solely to relabel the states. It need never be an executable move. A deterministic rule $H$ on a finite list of charges respects these relabelings if applying $E_q$ to each input applies $E_q$ to the answer. No linearity of $H$ is assumed.

**Confinement theorem.** For every such rule,

$$\boxed{H(x_1,\ldots,x_k)\in\operatorname{span}\{x_1,\ldots,x_k\}.}$$

Every $q$ orthogonal to all inputs fixes them under $E_q$, so it must also fix the output. Thus the output is orthogonal to their common perpendicular. This puts the output in their span. [Confinement.lean](Confinement.lean) proves the last inference by eliminating one constraint at a time, even for infinite ambient dimension. Reapply the result after each update. **No amount of history computed solely from the same finite initial data enlarges their span.** A separately supplied axis, an external input, a selected branch or a restriction of the symmetry group changes the hypotheses.

With only the current nonzero charge $x$, the only possibilities are zero and $x$. Any such rule retaining a nonzero charge must stay still. A full static record is compatible with the identity. Even one moving exchange $E_q$ in isolation fixes its own line. These facts defeat two attempted deductions of autonomous irreducibility.

### One remembered charge changes the answer

Take a previous charge $x$ and a present charge $y$ with $B(x,y)=1$. Assume a deterministic rule $G$ respects the relabelings on positively paired inputs. Its only possible values there are $0,x,y,x+y$. Suppose **one** such input pair has a nonzero answer distinct from both entries.

$$\boxed{G(x,y)=x+y\quad\text{whenever }B(x,y)=1.}$$

Why does one instance suffice? The relabelings carry any nonzero first argument to any other. With the first argument fixed at $x$, take two second arguments $y,v$ pairing to one with $x$. If $B(y,v)=1$, relabel by $E_{y+v}$ to send $y$ to $v$ while fixing $x$. Otherwise first use $E_x$ to send $y$ to $y+x$, which pairs positively with $v$. Thus all ordered positive pairs are equivalent. The XOR answer transports across the whole class.

The recurrence $x_{t+2}=x_t\oplus x_{t+1}$ follows, with successive states

$$x,\quad y,\quad x+y,\quad x,\quad y,\ldots$$

This time the three-cycle follows without assuming dynamical irreducibility. [Memory.lean](Memory.lean) proves the four possibilities, the single-witness theorem and the cycle. Without the witness, returning the previous entry, holding the present entry or returning zero also respect all the symmetries. In four states this plane exhausts the system. In sixteen states it leaves twelve states outside. The period-five law in the earlier chapter assumed a different experiment, a selected irreducible linear update on all four bits. Full relabeling symmetry cannot select that update from a lone state.

## 2 · What symmetry forces when more than one move is allowed

Write $R(x,y)$ for permission to go from $x$ to $y$. Assume only that every permitted pair remains permitted after simultaneous relabeling by any $E_q$, and that **some** permitted change connects distinct nonzero states. This is a symmetry of the entire relation. Individual moves may be exchanged by it.

**Two-step theorem.** From each nonzero $x$, the states reachable in zero, one or two moves span $V$. Consequently no proper nonzero subspace is closed under all moves. Each nonzero linear question can return one somewhere within this budget. The choices may depend on the question and the starting vector. The span can be full even when many individual points remain unreachable.

To prove it, transport the given change to $x\to y$. With $x$ fixed, every $q$ satisfying $B(x,q)=0$ and $B(y,q)=1$ supplies another allowed output $y+q$. The differences of available outputs therefore generate $x^\perp$. Indeed the displayed set is nonempty because $x,y$ are independent and its translations generate the full hyperplane. Now transport the change to a move starting at $y$. Its successors similarly span at least $y^\perp$. The two hyperplanes are distinct and together span the whole space.

The bound can be sharp. In two binary planes allow transitions only between different orthogonal nonzero charges. A charge $x$ and all its first successors give zero to $B(x,-)$. A second move via a charge in the other plane can reach a partner of $x$. The relation respects every comparison symmetry.

[Branch.lean](Branch.lean) proves the theorem. [Link.lean](Link.lean) applies it to reversible linear controls. The witness is essential. The identity relation has every symmetry and no change. A single isolated control can move a charge but lacks the full relation symmetry.

## 3 · The exact test for a restricted exchange menu

When physical or computational access is restricted, the full symmetry premise can be dropped. For a finite binary state space with the same pairing, let the allowed actions be the elementary $E_q$ for labels in a prescribed menu. Ignore zero. Join two controls when $B(p,q)=1$, equivalently when they do not commute.

The following statements are equivalent.

1. The controls span the space and their graph is connected.
2. No proper nonzero subspace is stable under all allowed controls.
3. There is **one fixed finite schedule**, chosen before the probe and state, which recovers the initial state for *every* nonzero linear probe. Read the chosen probe initially and after each action on a single evolving state. The decoder knows the probe and schedule.

For the first equivalence, if a stable space contains $x$ and $B(x,q)=1$, it contains $E_q x+x=q$. Connectivity propagates that inclusion throughout a spanning menu. Conversely, with spanning controls the stable subspaces are exactly the spans of unions of connected components. See the [proof](Controls.md), [classification](Controls.lean) and [comparison with the native operation](Native.lean).

For the second equivalence fix a nonzero probe. The differences on which it vanishes after every finite action sequence form a stable subspace. This space is proper, hence zero under condition 2. List every pair consisting of a nonzero initial difference and a nonzero probe. After any prefix the current difference is still nonzero by reversibility. Append a finite sequence making that probe detect that difference. Earlier witnesses remain in the record. The list is finite, so this produces a common schedule without resets. Conversely, a nonzero probe annihilating a proper nonzero stable space misses all its differences forever. [Schedule.lean](Schedule.lean) proves this equivalence for general injective linear controls and specializes it to the graph test. Its decoder uses the v6 Obelisk recovery theorem.

## 4 · The critical exponential measures information. The reading schedule measures time.

For a fixed probe $p$, add it to the control graph. Let $r_h$ be the dimension spanned by $p$ and controls within distance $h$. An exact record for every alternative continuation of depth at most $h$ needs $M_h=2^{r_h}$ symbols. On **one** trajectory the minimum worst-case number of elementary exchanges to distinguish at least $2^s$ traces is

$$\boxed{C_s=\sum_{h\ge0}(s-r_h)_+
=\sum_{h\ge0}(s-\log_2 M_h)_+.}$$

Here $s$ is attainable and the first reading costs zero moves. Each missing independent answer contributes once for every layer it still has to traverse. Adaptive choice cannot lower this worst-case cost. The [written proof](sessions/Reach.md) includes a construction and a lower bound. [Independent search](sessions/reach.log) checked all 491,520 four-bit menu/probe combinations and 24 two-bit cases. This general cost formula is not formalized in Lean.

In the four-name session example, every different pair among $A,B,C,D$ compares positively. The probe $A+B+C$ sees only one bit under $A,B,C$ forever. Adding $D$ gives ranks $1,2,4$ and record counts $2,4,16$. The maximum depth among alternative experiments is two. One trajectory takes $(4-1)+(4-2)=5$ exchanges. The schedule $D,A,D,B,D$ returns $d,s,s,a,a,b$ including the initial answer, where $s=a\oplus b\oplus c\oplus d$. The missing $c$ is recovered by XOR.

### Why intermediate readings matter

[Try the seven-position experiment](Reader.html). Seven bits constrained to even parity give 64 states. Adjacent swaps are the six native exchanges. They satisfy the connected spanning test. Yet **every product** of swaps, treated as one step and observed only between repetitions, misses some nonzero probe. A permutation with several cycles fixes a nonzero even vector. A seven-cycle splits the binary space into two invariant three-dimensional parts. The [algebra and enumeration](seven/Seven.md) cover all 5,040 possible products as permutations.

Five left-to-right sweeps, read after every swap, work for all 63 probes. This costs **exactly 30 swaps**, plus the initial reading. For each edge, there is a probe changing only at that edge. Six independent bits require that edge at least five times. Six edges give the lower bound. [Price.lean](Price.lean) and [Attain.lean](Attain.lean) prove necessity and recovery for the same experiment. [Seven.lean](Seven.lean) also checks a failure at sweep boundaries. The written proof for every odd prime $p$ gives $(p-1)(p-2)$ swaps under the analogous rules.

## 5 · What the pass covered

The cutoff was December 12, 2026 at 23:07:25.314 Chicago time. [Global inventory](history/log.txt) covered 630 local files, including 328 compressed and 30 archived files. All 623 registry IDs were accounted for. One ID is a [duplicate historical export](history/legacy.log). The v6 series outside this compilation family covers 287 threads and 5,632 public-message records. The [latest interval](sessions/synopsis.md) adds 357 records from 33 threads, including 20 interactive final answers. The [compilation bridge](sessions/bridge.tsv) keeps the current thread separate. The [formula index](formulas/formulas.tsv) contains 21,347 occurrences, 440 from the new interval. [Its coverage note](formulas/Coverage.md) records exclusions and repetitions. This is a source inventory and targeted mathematical review. Tool bodies, private reasoning, unrelated conversations and historical external attachments are outside the formula extraction.

Two recent cautions guided the deletion tests. [Independent realization](../minimum-recovery/presence/README.md) separates a derived question from an object that represents it. [Recursive probes](../forcing/recursive-probe/README.md) separates observational equality from a law for joining histories. Here a relabeling, an allowed control and the particular change that occurs play three different roles.

**Verification.** All 65 new named theorems passed the axiom audit and kernel replay. Run `bash verify.sh` with the built v6 checkout at `$HOME/Developer/obelisk-v6` or set `V6`. The script builds the dependencies and new modules with warnings treated as errors, prints axiom dependencies and replays the declarations in the Lean kernel. EXCLUDED lines record compiler-generated unsafe recursion helpers. The logical proofs are replayed. Run `bash checks.sh` for the finite checks. The `--history` option additionally needs original rollouts and earlier collections. The [logs](verify.log) separate the kernel results from the [numerical and source checks](numeric.log).

**What remains open.** Static otherness supplies no event, time interval or choice among allowed successors. A single witnessed departure plus symmetry determines local motion in the two-input model and collective propagation in the relation model. A physical explanation of the witness and the selection of a particular trajectory still requires an argument.
