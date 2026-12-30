# 04 · How much can one bit undo?

**Obelisk · December 21 Blueprint · Binary reversible controllers**

[Offline atlas](visual/index.html) · [Reproduce](REPLAY.md) · [Exact evidence](evidence/) · [Previous result](../blueprint-cyclic/REPORT-03.md)

**Yes. With two input letters and one saved bit per step, even deciding whether the live index fits in a specified number of bits is NP-complete.** This holds when the machine is known to admit a finite implementation and one bit is already the least possible receipt budget. Yet for any fixed positive relative tolerance in live bits there is a polynomial-time construction. The distinction matters to a compiler that can spare some memory.

## 1. Contract and result map

The input is an explicit partial deterministic controller. Its labels are required live distinctions. Every label can start, all its copies support its prescribed legal moves, and undo knows the supplied letter. Give each label $i$ a positive integer number $c_i$ of codes. For a single letter $a$ let $S_{ia}$ be the sources it sends to $i$. The sole capacity condition is
$$ \sum_{j\in S_{ia}}c_j \le R c_i . $$
Necessity counts distinguishable predecessors. Sufficiency concatenates source intervals within each fibre and divides the resulting index by $R$ into a new local copy and an external digit. Different letters can reuse the same target slots. The coordinatewise minimum of two feasible vectors is feasible, so a simultaneous least integer vector exists whenever feasible. The live bit objective is the width of **one globally packed index**, $\lceil\log_2\sum_i c_i\rceil$. Summing individually rounded register widths is a different objective.

| Decision or construction | Boundary | Proof |
|---|---|---|
| Any finite allocation, least receipt radix | Polynomial bit complexity for explicit rows | [03A](../blueprint-cyclic/CERTIFICATES.md) |
| Binary, $R=2$, bounded or growing | Graph test for external arrivals on a saturated internal letter. Growth only $(1,0)$ or $(1,1)$ | [04B §1](ALLOCATION.md) |
| Least coordinate, least total, packed-bit thresholds | NP-complete already for binary, $R=2$, state graph treewidth at most seven | [04A](HARDNESS.md) |
| Guaranteed executable allocation | At most $\lceil\log_2\max(1,t(t+1))\rceil$ extra bits for $t$ labels outside tight sinks | [04B §2](ALLOCATION.md) |
| Relative approximation in live bits | PTAS. No FPTAS for either bits or copies unless P = NP | [04A §5](HARDNESS.md) and [04B §3](ALLOCATION.md) |
| Exact whole copies in structural classes | Fewer outgoing slots than radix, acyclic transient part, or bounded transient SCC size at binary radix two | [04B §3](ALLOCATION.md) |
| Exact growth $(\lambda,d)$, arbitrary explicit alphabet | Polynomial bit algorithm by LP and algebraic signs. One row policy certifies both quantities | [04C](SPECTRAL.md) |
| Partial synchronization and reuse | Exact test for retaining an attained spectral bound. Sharp common dimension for affine histories | [04D](SEPARATOR.md) |

**Why the binary restriction matters.** Each source can feed at most two sums. This permits a conservation argument that prices all the fully occupied components exactly. The difficulty survives elsewhere. A binary tree can distribute a lower bound through split copies, while feeding back some outputs implements division by a small non-power of two. A row of consecutive ceilings has a fixed total. Moving one offset increases that total precisely at one residue. Closing those tests around a common hub and amplifying the gap across a power of two proves the bit threshold. [Feedback.obl](native/Feedback.obl) realizes the local jump from three to six returning units when the input changes from three to four. Its free wires are counted before attachment to the hub.

## 2. A compiler decision

1. **Specify the live obligations.** Preserve available inputs, required outputs, actual actor and occurrence slots, and continuations through every keep. Use the [earlier receiver](../blueprint-realization/REPORT-02.md) to separate a prediction from an executable control. If accepting missing tests as promises, establish compatible profiles first.
2. **Budget a receipt.** Test positive real feasibility at the proposed radix. In the binary case at two, reject an external input on an internally saturated row. With general explicit alphabets use [03A](../blueprint-cyclic/CERTIFICATES.md) and binary search. If the radix is fixed too low, use [04C](SPECTRAL.md) to price cumulative horizon growth.
3. **Solve tight sinks exactly.** Find their primitive integer balance vectors, and price external demands after the transient coordinates are known. The gap between a real solution and this primitive allocation can be exponential even in a tractable family. For an acyclic transient graph use topological integer rounding. Bounded-size transient components can be processed locally with a bounded number of refinements.
4. **For general binary graphs**, [Rust](src/lib.rs) supplies lower and executable upper vectors, a certificate of the componentwise factor and the actual extra-bit bound. If the lower vector is feasible, the allocation is exact. Matching bit widths certify optimal bits even when the vectors differ. Request `precision` for a relative guarantee. Exact thresholds in the unresolved interval may require harder work.
5. **Compile intervals.** Run and reverse the actual command. Charge a label/copy index, the saved digit, access to the input and any persistent population equations separately. Never infer that an answer recorded by an observer is available inside the device.

| Example | Lower codes | Least codes | Initial executable codes | Certified live bits |
|---|---:|---:|---:|---|
| [7 labels](evidence/example.json) | 10 | 11 | 12 | 4 immediately |
| [12 labels](evidence/precision.json) | 15 | 16 | 17 | 4 after one refinement |
| [20-label reset](evidence/scaling.csv) | 524,288 | 524,288 | 524,288 | 19 immediately |

The last example needs only 20 capacities. The direct shift implementation needs only the rank width to update it. The old all-ones sweep takes 113,432 strict rounds here. That cost describes the sweep on this instance. The lower bound for the optimization problem comes from 04A.

**Costs.** For $n$ states, $m$ defined state-letter edges and $B$ bits sufficient for interval endpoints and totals, one compiled interval entry per edge uses $O(m(B+\log n))$ bits at a fixed alphabet, plus $O(nB)$ for capacities and label bases. Build the tables by prefix sums and ordered indexing. Forward execution uses a map lookup and one $B$-bit add and shift at radix two. Inverse execution uses a lookup, at most $O(\log(1+m))$ endpoint comparisons and subtraction. No term proportional to the total number of codes is required. The LP, proof data, graph, population tables and saved tape are separate. The [measurements](examples/scaling.rs) are seven-trial medians with 1,000-call batches for dispatch and undo. The exact Bland tableau is a practical replay backend. The polynomial bit proofs use polynomial-time rational LP, and do not give a polynomial pivot count for this backend.

## 3. What is retained?

The physical pipeline is **actual legal call → target copy plus receipt → inverse with that letter and receipt → restored code → reuse**. Alongside it, the observer has **occurrence histories → joint keep equations → count, mass and parity → support and conditional Force**. [Sync](native/Sync.obl) restores both sites yet still needs the held actor for the next turn. When the kept fibre has count $(1,1)$ and mass $(0,3)$, both answers remain legally possible. A positive-mass normalization can be one without Force being one.

The [separator proof](SEPARATOR.md) makes the distinction quantitative. Synchronizing two resets changes the least receipt radix from four to three. Restricting legal starts to the invariant diagonal changes it again to two. Separately, a fixed affine transcript needs exactly $h$ common binary forms for full two-sided support questions, where $h$ is the intersection dimension of the conditioned view spaces. That amounts to $2^h$ sectors if listed. The implementation computes a basis without listing them. The shared label does not replace private controls, local coordinates or weight factors.

**Coordination with the other reports.** [Eleven source receipts](evidence/peers.tsv) pin the relevant documents.

* [Integration 03, 8f412952](https://github.com/WILLxORxBILLY/obelisk-everything/tree/8f41295217755cd5b8b6367d8f985274123e4c22/new/integration/report-03) separates sharp states from compatible obligations. For a closed, no-receipt controller with common legal suffixes and orthogonally separated terminal requests, the horizon bounds are $N_{T-h}\le D_Q(T)\le D_C(T)\le N_T$ for maximum distinguishing delay $h$. With immediate sharpness they coincide. The recurrence there is our radix-one counting case under those hypotheses. A partial menu with unspecified calls can permit overlapping compatible profiles. The hard threshold here assumes the live distinctions are already required.
* [Integration 04, 2b625322](https://github.com/WILLxORxBILLY/obelisk-everything/tree/2b6253222ee43157f3d0345a596e17a95190595e/new/integration/report-04) prices unsharp requests by a common-center condition and analyzes one-way clocks and an infinite conditioned filter. Approximating the **number of bits** here leaves every legal response exact. It consumes none of that response-error budget.
* [Hidden-return 03, e2b18845](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e2b188455170150bf7d3dfc0898a3c811b315d04/new/hidden-return/03/REPORT-03.md) tests a complete finite-rank classical language with released outcomes using finite-order summed shifts and idempotent pulled-back masks. [Completion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce2c2ec78831a71263425ec2444eb8fd8c0d0248/new/hidden-return/04/COMPLETION.md) checks synchronized obligations on the same preparations. [Hidden-return 04, b28d9b98](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b28d9b9897622839569b9bd345b86f25a9376985/new/hidden-return/04/REPORT-04.md) separates physical undo from a named return and proves uniform preparation at the sharp delayed-read minimum. In a completely closed machine the used maps must be injective across outcomes. An external receipt stack changes that resource contract. Nothing in this allocation theorem supplies a missing physical actor or a fresh sample.

## 4. Evidence and limits

* [Rust](tests/) covers all 4,096 three-label binary partial tables, larger samples, the two precision settings, exact forward/inverse native comparisons, synchronized capacities and 1,024 affine checks. The [offline atlas](visual/index.html) exposes the controller editor, rank machine, rounding jump, conditional histories, invisible cycle and scaling. [Eleven static plates](visual/) rebuild from the supplied source.
* [Native](native/README.md) has 104 rows, 44 judgments including 13 intended refutations, and 4,088 reversed paths. [Lean](lean/README.md) checks the core arithmetic, slot conservation, dual and bit lemmas. The original certificate generator requests an unavailable unused import. Raw files and diagnostics are preserved. Copies with just that import deleted pass strict Lean. The reduction, sorted-prefix estimate, spectral algorithm and separator theorems are mathematical proofs, with the listed mechanized subresults.
* [Spectral certificates](evidence/spectral.jsonl) cover 28 instances including the original four-state fixtures, cycle, pulse variants, signed return, critical chains and irrational roots. [Independent checks](check.py) verify the witnesses and local arithmetic. [Full log](evidence/verification.log).
* A uniform **one extra bit** guarantee remains open here, as does a PTAS for total copies. The bounded-width hardness uses the state graph and allows large incoming sums. It does not settle every bounded-arity graph decomposition. Full correlated tables can still require exponentially many entries. General weighted continuation mass retains its separate complexity boundary. No selector, new native primitive or compiler modification is used.
