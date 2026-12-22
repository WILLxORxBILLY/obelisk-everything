# Obelisk after the 24-hour reduction

[Open the interactive graph and three-site experiment](Index.html) · [Theorem register](Families.md) · [Primary-source comparisons](Sources.md) · [New composition proof](Composition.md)

**The graph reduces to the distinctions that the allowed future questions can still detect.** That statement has a precise deterministic form. A second question remains whenever a device has to carry those distinctions. Which answers must coexist, and what operations can the device actually perform? The three-site experiment separates these questions with exact numbers.

I found no external result contradicting any of the 14 new v6 theorem statements under their stated hypotheses. I did find older proofs of several component results, two scope errors in the surrounding mathematical prose, and counterexamples to stronger interpretations. The book and original proof trees are unchanged. The corrections and new proofs live here.

## The reduction

Let x be a possible case, q an allowed question, and u any finite word of permitted actions including doing nothing. Assume deterministic answers and actions, and define

    F(x)(u,q) = answer to q after doing u to x.

**For unrestricted deterministic decoding, a record r suffices exactly when equal records imply equal F.** Necessity follows by using the same decoder. For sufficiency, each realized record has one well-defined answer function. Equality of F persists after every allowed action by prefixing that action to the continuation. Thus the classes of F themselves form an executable deterministic state space, and every sufficient record maps onto these classes. Any two cases with different F require different states. If there are N classes, the minimum is N states or ceil(log₂ N) fixed-length bits for finite positive N. This is the classical behavior quotient. It does not price a gate-restricted decoder, a reversible implementation or a physical quantum channel.

Now try to remove each added assumption. This gives the following reduced dependency graph. Rows are different questions. No row assumes the entire preceding row.

| What has to survive | Essential extra input | Sufficient description or exact test | What gets lost if we shrink it further |
|---|---|---|---|
| Answers now | The tested cases and questions | Joint answer classes | Two cases can look alike and require different outputs |
| All deterministic futures | Permitted continuations | Classes of F | A new probe can split an old class. On A,B,C with ordinary inequality, C and A XOR B agree. At a fourth name they disagree |
| Consecutive changes with hidden absolute answers | Complete transition table and an answer group | For strongly connected futures, M incoming row types times the size of the subgroup accumulated on closed walks | A reachable polarity can double the required states. With a transient start the general optimum is NP-hard. [Proof](Memory.md) |
| Binary comparisons of composites | Shared probes, symmetric zero-diagonal table D and XOR | Binary row span. Original distinct rows are already closed iff their count is 2^rank(D) | Completion forgets which labels were original. Anchoring can discard a full paired plane |
| Signed returns | Specified signed lattice and allowable tests | Determinant norm for counts, Smith factors for abstract group type, embedded subgroup for named membership | At count nine, two histories agree against every count probe but tripling annihilates nine classes versus three. [Proof](Exchange.md) |
| One exact delayed Pauli question on an arbitrary state | Actual tensor factors, installed question family, one encoder | Pairing rank 2R and radical dimension z give m floor(d/2^R) ≥ 2^z with m flags and d levels each | Commutation alone can hide central sectors. [Proof](Composition.md) |
| One exact assisted quarter-turn | Installed drive axes, arbitrary auxiliary couplings and fixed words | Twice the shortest XOR length minus one | Even the full generated span forgets which drives are cheap. [Proof](Gravity.md) |
| Approximate answers | Admissible noise, loss, information available to each reader | The actual feasible set of response strengths or errors | Equal exact costs do not imply equal approximate visibility. [Six-endpoint calculation](../Otherness-Foundations-2148/endpoint/Endpoint.md) |
| Physical trajectories | Detector, clock, geometry and response law | An additional, identifiable physical model | The same comparison data allow different focusing and separation laws. [Examples](../minimum-recovery/falsification/README.md) |

The two concrete reductions below explain why neither a single scalar nor a single unmarked algebra can replace this graph.

## The strongest composition result

At each of t sites choose X or Z. An installed binary mask says which sites participate. Every X/Z choice on those sites is available as a delayed question and, in a separate experiment, as a drive. All sites occur. Let h be the binary rank of the masks.

* **Exact storage** takes h coherent qubits and t−h classical bits at minimum coherent size. There are always 2^t total levels. The quantum part is determined by the mask span.
* **Exact assisted control** takes between 3 and 4h−1 pulses in the worst case over nonidentity targets in the generated span. Both endpoints are attainable even with identical span. The price is determined by which mask lists can both XOR to the target and cover its required sites.
* **Smallest installation for three pulses** takes 1, 3, 4, 7, 11, 15 masks at ranks 1 through 6, respectively. For sufficiently large h the minimum over designs is 2^floor(h/2)+2^ceil(h/2)−1. This uses the equality case of [Ellis and Sudakov, Theorem 4](https://people.math.ethz.ch/~sudakovb/disjoint-unions.pdf#page=2). A prescribed mask span can require more.

For three sites, the single-site masks 100, 010, 001 and the joint masks 111, 110, 101, 011 both generate all 63 nonidentity Pauli labels and both require three coherent qubits. The first installs six axes. Its hardest target YYY has XOR length six and costs **11 pulses**. The second installs twenty axes. Every target has length at most two and its worst cost is **3 pulses**. This compares different installed resources. A pulse couples any installed axis to an auxiliary involution at unit cost. No timing or energy claim about hardware is implied.

The [full result](Composition.md) also handles arbitrary local Pauli comparison tables, including the entire range of hidden sector counts. Its two-factor rank calculation has a precise [graph-theory predecessor](https://arxiv.org/pdf/1801.01149v1#page=5). The proof combines that structure with query restrictions, sector packing and the assisted pulse result. These are mathematical deductions under stated assumptions. No historical priority is claimed.

## Exactly what changes

| Claim tested | Verdict and repair |
|---|---|
| Full translated-pair calibration by itself forces entanglement and Pauli detectors | **False as the proof paragraph opens.** Share a uniform classical p and p+d and read characters. The table is exact and all detectors commute. Restore both minimum local dimensions, as the theorem index already does. [Source and proof](Memory.md) |
| A finite XOR expression might need more than 2w−1 assisted pulses or fail to be executable | **False within the allowed assisted model.** Attach X to the first axis and I or Z thereafter so every joint step anticommutes with the running generator. A single auxiliary qubit suffices. The unassisted example survives. [Source and proof](Gravity.md) |
| A global four-color missing-name law coexists with a marked half reply | **Incompatible under the port law.** The new [Lean proof](exchange_colour.lean) excludes even one such reply. Local frames remain possible. In harmonic field charts ℚ(√−7) also separates exchange from orderability. [Derivation](Exchange.md) |
| Counts determine all future returns | **False.** The signed records 3s and 2a+2b+s agree on all count probes. With reference a the return groups are ℤ/3 × ℤ/3 and ℤ/9. Nine is minimal for this comparison of additive group types. [Exact check](exchange_smith.txt) |
| Every signed Pauli lift is an unrestricted optimum | **Earlier internal refutation confirmed.** The three-cell, 26-triple menu costs five qubits for the signed lift and four with split offset support. Keep the support convention. [Evidence](Memory.md) |
| A balanced split always has largest finite code length | **Earlier correction confirmed.** Name-erased length ten gives 126 balanced records versus 210 one step away, requiring seven versus eight bits. The limiting Shannon maximum stands. [Check](boundary.log) |
| The two-pair ball extends to every new pair measurement with the same calibration | **Earlier counterexample confirmed.** The forced affine reading gives −1/6 on a unit vector. Restrict the state or measurement family. [Check](boundary.log) |
| The one-edge sign argument continues past a = cos ψ | **False for every cos ψ < a < 1.** Below and at the boundary the 14 guarded results survive. Above it a two-segment counterexample breaks the local implication. A global extremizer need not use that pair of segments. [Proof and classification](Bisector.md) |
| The exact ninth-cell fit is an empirical law | **Failed on the reported test.** Zero of nine identifiable primary cells were predicted exactly. This is a retrospective session result. I checked the contrast algebra, without independently reproducing the data collection. [Report](../Otherness-Foundations-2148/sessions/synopsis.md#the-user-created-biology-fork) |

The [prior-art comparison](Sources.md) identifies older results for dependence, relational factorization, critical covers, the NAND wiring, phase retrieval, the four-name Lorentz matrix, full tidal measurements, deterministic futures, signed graphs, Heisenberg distance, graph rank and measurement compatibility. The five-velocity result for full tidal forms, the 19 angular readings plus volume, and the five-circle detector have different input data. They should remain three distinct entries.

## Scope and reproducibility

I used the half-open interval **December 11, 2026 at 22:07:37.002 through December 12 at 22:07:37.002 Chicago time**, ending immediately before the request. This audit and later work by concurrently running sessions are outside that interval. Some source paths were live while reviewed. Later available copies used to check a statement are supporting evidence, not additional in-window results.

* [All six repository histories](commits.tsv) were checked across local refs. The only in-window Git changes found were four related v6 commits. The local checkout was b52ee004. The remote-tracking view bccd86d3 adds 14 locked entries, bringing the register from 10,990 to 11,004. The GitHub PR search returned no additional in-window matches. [Worktrees](worktrees.tsv) lists 70 registrations, 55 present and [15 missing paths](scan-errors.tsv). Commit refs remained searchable.
* [Session scan](answers.tsv) located 964 delivered-answer records across 211 threads with Obelisk working directories, including inherited copies and delegated work, representing 639 distinct text hashes. [Crosswalk](root-crosswalk.tsv) maps all 156 non-delegated finals across 21 threads to 37 research families and one context group, including repeated syntheses. There is no one-answer-one-theorem assumption. Delegated reports serve as leads and evidence. I did not assign separate priority verdicts to every delegated answer, draft, chat outside these roots, compressed historical log or tool trace.
* [Disk and archive manifest](sources.tsv) covers the research workspace, adjacent Obelisk directories, available worktrees and visualization folders tied to these answers. It includes 103 ZIPs with [5,681 direct members](archives.tsv). Across 6,921 selected source occurrences there were 1,961 different file hashes. The [text scan](declarations.tsv) found 8,005 Lean declaration lines and 780 candidate prose headings in distinct files. It includes imported older work, intermediate versions and generated lemmas. It excludes nested archive traversal and declarations only visible in nontext renderings. Those numbers are **not distinct new theorem counts**. ZIP dates and file timestamps establish file availability imperfectly. Git, delivery time and manuscript references are separately recorded.
* The [family index](Families.md) is the unit of review. The archive includes the audit, scripts and logs. Links to original workspace packages and visualization folders still require those local files. External search and proof scrutiny concentrated on consequential implications, alleged firsts, competing bounds and countermodels. This is neither a full rebuild of thousands of Lean declarations nor an individual publication search for each helper. The dependency map summarizes proved relationships and necessary assumptions, not an automatically extracted Lean call graph.

Run from this folder with assertions enabled. The first three checks only use the standard Python library. Some earlier replay programs require the local packages, SymPy or NumPy. Forcing imports use the existing compiled Lean dependencies.

    python3 -B compose.py
    python3 -B masks.py
    python3 -B boundary_checks.py
    python3 -B exchange_smith.py
    python3 -B gravity_check.py
    python3 -B memory_check.py
    python3 -B replay.py
    bash exchange_check.sh

[Rank and channel tests](compose.log) cover 33,867 symmetric zero-diagonal binary tables through six names, 202,013 anchor choices, 63,028 local quotient choices across 3,548 table/menu cases, and 266,304 moments for the classical counterexample. [Mask tests](masks.log) compare shortest paths for every covering menu through four sites and use exhaustive branching for the stated small minima. [Thirteen isolated replays](replay.log) include the exact six-endpoint bounds, 65,536 independent determinants, seven-priority certificates, NAND comparison, four-corner and gauge controls. Further outputs cover [exchange](exchange_replay.txt), [memory](memory_replays.txt), [gravity and devices](gravity_replays.txt), [the new Lean result](exchange_check.txt) and [the reader](reader.log).

[Inventory](inventory.py) and [session pointers](sessions.py) describe how the snapshot was taken. Re-running a scan on moving files may change the manifest. To inspect a delivered answer locally, use e.g. `python3 -B inspect_answers.py 1600 889` for the first 1,600 characters of answer 889. The exported audit keeps locators and hashes in place of raw transcripts.
