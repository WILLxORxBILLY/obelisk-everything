# Witness, control, history and resource boundaries
## Exact archive recovery, December 23

**Custody.** 153 new byte-distinct files retrieved directly from the private repository `WILLxORxBILLY/obelisk-research-20261220` at `9eed5b7df6c1671d54a2aa519ee54ca25883cee5`, each checked against both the Git blob SHA-1 and declared source-map SHA-256. Another 41 map paths carry independently verified identical bytes; these are aliases, not separate Git reads. The 194 paths include 15 Lean files, 175 .obl programs, and four Markdown source documents. Direct originals total 1,531,830 bytes. The cumulative map now has 10,005 archived path references / 7,023 distinct declared hashes unmatched in examined custody. These are not necessarily missing from the underlying repository. The 121 native dialogue boundaries are unchanged.

### 1. A relation changes who can act (Witness)

Read `exact/sources/worktree/witness-29078/Read.md` and `Relay.lean`, plus `Carry.lean`, `Local.lean`, `FinalTrace.lean`, and the complete recovered source programs. The sender is selected by the *same local graph predicate* at each step: adjacency, a leaf at the receiver, exactly one shared neighbor of smaller degree than the sender. Enactment toggles the receiver's contacts to the sender's other neighbors. The reported seven steps are G→D, E→D, F→D, H→D, I→D, H→D, I→D. I independently checked every ordered pair against the encoded source graphs, verified every resulting graph exactly, and reproduced the return to state 3. The original seven vertices have equal induced graph at 0 and 3 yet H is now uniquely enabled. H was the unique qualifying witness at E's earlier action.

Independent C++ enumeration reproduces the original counts, using nondecreasing attachment masks and all internal edges, not a claimed isomorphism quotient:
| Added vertices | Enumerated graphs | G,E,F prefix | Immediate outside sender to D | Sender previously a witness |
|---:|---:|---:|---:|---:|
|1|128|3|0|0|
|2|16,512|49|0|0|
|3|2,862,080|1,352|23|7|

All seven earlier witnesses were at E's action. Thus three extra vertices are necessary *for this fixed old graph, chosen prefix and immediate takeover predicate*, not for every possible delayed takeover. No optimization over every possible physical system is claimed.

**Readout versus return.** Equal pair-return matrix $BB^T$ at minimum full column rank determines the deleted coordinates only up to an orthogonal binary transform. Width three forces permutations; at width four a nonpermutation exists. Joint triple parity recovers the multiplication structure and hence removes the ambiguity up to permutation under full rank. This is an antecedent of the later insistence that marginal equality or pair evidence does not recover all jointly forced observations. The source's width-four counterexample lists two column sets with different actual unique sends. The general triple reconstruction is a written argument in the archived report, not independently kernel-replayed here.

**No separate return-table ledger.** Encode the cut of H,I,J via odd-departure symmetric-difference toggles as specified. I verified all 256 eight-link assignments of D under the fixed exterior, with 256 distinct survivor graphs; exactly 64 satisfy H eligibility. Encoded EG,BG,BE read $(1\oplus h,i,j)$. This is an injective encoding on that family, not a general memory theorem or a universal absence of a retained carrier. The reduced code $x=EG,y=BC,z=DG$ follows
`(x xor y xor z xor xy, 1 xor x xor z xor xy, 1 xor y xor xy)`.
All seven code transitions independently checked. The sender sequence has period two on the attained cycle while the physical graph state has period four; the transient cannot be simulated indefinitely by a finite autonomous permutation with fixed readout. The report itself distinguishes retrospective host compilation from an autonomous compiler derived by interactions. This is exactly the boundary to preserve when connecting this source to the overnight Fork compression-defect and Beal return/clock claims: invisible latent distinctions can carry future effects, without proving they originate a new actuator.

### 2. Exact output versus choice among permitted outputs (Concord)

`concord-29159/README.md`, `Cover.lean`, `Exact.lean`, `Policy.obl`, `History.obl` and accompanying certificates give a specific finite example: static report needs 2 labels; current-world deterministic update with both externally supplied turns needs 4; history memory may use 3 overlapping sets, not a partition. Both 3 and 4 fit two bits. In the general declared full-permutation family these minima are 2,n,n+1. A common admissible decision is not the full permission vector and pointwise existence is not one uniform action on a fibre.

The cover theorem says a history machine with initialization $i$, update $\delta$ and output $g$ succeeds iff it has sets $C_m$ so $x\in C_{i(x)}$, $g(m)\in\bigcap_{x\in C_m} P(x)$ and $T_a(C_m)\subseteq C_{\delta(a,m)}$. Necessity uses reachable world-memory pairs; sufficiency is induction along words. This bridges the earlier exact F22 future-observation equivalence to a relational target: exact single answer admits a partition, shared legal choice can require a cover. Partial operations also require uniform enabledness if refusal is observable. External letters and output-independent evolution are explicit assumptions.

The original report's 29-answer `Chain.md` and 15-connection `Tracks.md` preserve the P vs NP thread's actual named preceding entries and corrections. Of particular importance: the scalar problem cannot inherit a vector/resource lower bound without proving every admissible circuit incurs that obligation. The $m+n$ bipartite graph cost is a stated model-specific written argument supported by conditional Lean sublemmas; the odd-table translation observer and ordered coefficient-prefix results constrain observers, not every decision circuit. No universal P≠NP result or efficient selector has been established.

**Compiler audit:** `Orientation.cert.lean` historically widened budget zero to budget one in its rejection statement. `Exact.lean` separately supplies `zeroBudgetImpossible`, `oneBudgetSuffices`, and `emittedClaimFalse`. This is not a compiler fix. Preserve claims, actual expected budget, and returned certificate separately; the original report explicitly states no emitter edit. The emitted certificate is evidence of a failure, not a proof of the false statement.

### 3. Infinite future classes versus internally chosen motion

The newly recovered `seed-return-29159/Oscillator.lean` gives an autonomous unary countdown on $(n,k)$: emit B at $k=0$, else A; at zero advance to $(n+1,n+1)$, else decrement. Every $(n,n)$ is reachable, first B at offset n and earlier symbols A. Distinct diagonal states therefore have different future words. Independent check of 100 triangular checkpoints and all 4,950 distinct first-B-offset pairs. This is a supplied transition law and unbounded state, not a proof that an arbitrary finite machine or physical system creates the law. The exact proof source contains `diagonal_reachable`, `first_B`, `before_first_B`, `diagonal_distinguishable`.

This recovers a clean dependency for later Beal persistence and Fork future-equivalence results. The four-state 0011 result concerns a minimum predictable periodic schedule under its persistence/coverage assumptions. The oscillator shows why an unrestricted sequence of future offsets may instead force infinitely many classes. These are different task alphabets and constraints; neither implies universal dynamics. The historical nightly compression defect distinguishes a present record from a retained distinction needed after composition. Contact witness, history cover, and oscillator each instantiate that distinction with *different* mathematical contracts.

### 4. Receiver verification and exact boundaries

The strict folder contains the 73 declared strict program paths (some share identical bytes). An independent Python literal Boolean-vector parser checks the exact `other` (XOR), `change` (AND), and attained-fibre `force` semantics, with no execution of imported code. Across 175 recovered .obl paths it verified 525 force judgments (53,496 selected rows, including duplicates across alias paths). The strict group independently matches the original reported **33,492 output bit comparisons**, in 168 force judgments. Eighteen force judgments and 168 other judgments use unsupported syntax/operations and are **not** counted as replayed. The replay JSON provides per-path scope. C++ census, graph and oscillator independently replayed. No native interpreter or Lean binary was invoked. Original reports' kernel-status claims remain historical unless replayed with their original toolchain/imports. The new source ZIP is ordinary archived evidence, not a transcript export.

Reproduce with Python 3.12 standard library and C++17 compiler in a fresh directory containing the exact files:
```sh
python3 -I independent_replay.py
g++ -std=c++17 -O3 census_replay.cpp -o census_replay
./census_replay
```
Exact output in REPLAY.log and CENSUS-REPLAY.log. The source receipts and cumulative crosswalk explicitly distinguish recovered blobs from aliases. No inference is made about unreadable overnight turns or worktree survival.

### 5. Pre-incident Observatory acceptance comparisons
The [Dec 20 acceptance test](https://chatgpt.com/space/page_d239392d46c881919143f256ca204a1d) requested a fresh destination restore of a temporary item, uncommitted file, copied certificate, compressed continuation and manual note with visible gaps. [Dec 19 capture boundaries](https://chatgpt.com/space/page_cd7cec2328288191b12bcf66ebef6177) described history readers without continuous capture of native Codex roots in that version. This is no diagnosis of the Mini.
- Independent receiver evidence checks: bounded pass (previous 99 documents and 13,495 source blocks, [guide](https://chatgpt.com/library?file_id=libfile_fde3_f-e8c29a18e8048191a66d11622759a338_f0ff8a969f6481918a8dff3c036eba42&account_id=personal)).
- Deduplicated text but distinct occurrences: verified on that corpus.
- Visible gap accounting: 121 unresolved recording boundaries, not a complete native roster.
- Compressed/forked session and uncommitted source restore: not tested until authorized native access.
- Continuous current-build ingestion: unknown.

Original user mandate is verbatim recovery; this report is a source-based synthesis, not a replacement for it.
