# Account of every Codex session active 00:53 to 01:46, Dec 17

Continues `dec17-0053-all-sessions.md`. Made by seven readers working from redacted digests of the session logs. Each read its sessions in full and opened the result files. No reader ran Lean. "Rechecked" means a reader recomputed it independently.

Evidence words: **Lean** = single file whose saved log shows it compiled, outside `WALL.md`. **Script** = exact script with saved output. **Written** = written proof only. **Numerical** = computation only. **Unsaved** = nothing saved.

## Housekeeping

- **Two lanes wrote into the working files of `/Users/will/Developer/obelisk-v7`**, against the rule:
  - "Find provably hardest open problems" (01a26b9b): created `research/v7/six-mode-proof/` at 01:00 and `research/v7/linear-cubic/` at 01:44.
  - "Formalize rank-one extension step" (01a281f5): created `research/v7/return-action/` and edited `STATUS.md` at 01:19 to 01:22.
  - All three folders were committed later (`d689dbc8`, `d9180702`, `2ff2b43c`).
- Two new untracked files appeared in v7 at 01:50: `research/v7/return-action/WithoutRenaming.lean` and `without_renaming.py`.
- No full check has run since 23:48. `STATUS.md`'s check record still names `cc27a538`.
- The main session and "Synthesize ongoing Codex sessions" each ran a 127-job Lean core build at overlapping times.
- Expected values edited after a failed run: "Find irreducible proof axioms" (two), "Revise categorical overlap proof" (one formula), "Review Obelisk v6 repository" (the comparison test, mid-turn), "Formalize rank-one extension step" (the triangle test widened).
- Both the main session and the synthesis session showed "Medium" effort in screenshots at about 01:45.

## The entropy inequality (constant 1 on even fermionic elements)

| Case | Status | Source |
|---|---|---|
| Six modes | Written; refereed by this session and by Gemini | `six-mode-proof/` (side lane), `six-overlap/` (main, `78f7c1b0`) |
| Every n, inputs of degree 0, 2, 4 only | Written, six pages, self-audited; two sections rechecked by hand; numerical search at 7 and 8 generators found no violation | `linear-cubic/` (side lane) |
| Every n, largest eigenvalue at most twice the root-mean-square size | Written; three statements rechecked by hand; 800 random cases at n = 3, 4 | `all-even/` (main, `aa388b59`) |
| Every n, generator-products separable by two disjoint generator sets | Written; uses the published Ball–Carlen–Lieb inequality | `all-even/` |
| Every n, unrestricted | Open | |

- The title of `aa388b59` ("in all dimensions") is stronger than its README, which says "The unrestricted problem above six modes remains open here".
- The side lane's reduction: an inequality on odd elements, D(B) ≤ E(B) − τB², would give the full theorem for every n. It is proved through degree three only. Nothing saved tests it above that.
- Thin margin: the large-overlap section of `linear-cubic.tex` has 0.1250 against 0.1170, read by nobody else.
- The owner's 01:00 overlap conjecture was neither proved nor refuted; only a conditional statement exists.
- The main session's own "cubic" bound cannot prove the theorem alone (exact 52-mode example).
- Five modes: max d = 3 ln 2 − 2. Written only.
- "Independent proof of the joint quantum…" (01a26738): 36 three-mode mixed-state optimisations, none above the occupation value; a rank reduction (Written, rechecked; a standard extreme-point bound).

## Gemini (Antigravity), 00:53 to 01:46

- Every numerical check it reported after 01:15 has a saved script and output (four pairs). Its literature query is not saved.
- **Wrong:** "‖X‖∞ ≤ 2 proved for all n". The README proves the inequality *under* that assumption.
- **Wrong, then corrected by it:** "holds down to c = 0.997".
- **Unsaved and unproved:** the 00:58 sweep giving sup a(C) = 0.2700, the same kind of claim that failed at 00:49.
- **Narrower than stated:** "the two-plane estimate breaks at n = 7 (1.387)". The script computes one of two cases and says the other is needed; by its own sign table the other is the relevant one at seven modes.
- **Gap:** the "one generator at a time" route in its 01:44 prompt. The step costs 2‖B‖² and the budget rises by 2‖B₊‖², leaving 2‖B₋‖² uncovered (reader's count). Gemini did not test it.
- Its n = 7 and n = 8 searches: nine runs each, all returned to the identity, seven of nine hit the iteration cap.

## Results with something new in them

| Session | Result | Evidence | Reader's note |
|---|---|---|---|
| Identify the irreducible theorems (01a2673d) | Exactly 131,072 quantum dimensions on an interval 3×10⁻¹¹ wide; exactly 32 classical bits on 1−1/37320 ≤ s ≤ 1−1/37836; collective purity | Written; Lean and scripts check arithmetic | The pure-state half is likely Levenshtein's bound. Lower endpoint passes by 6×10⁻⁵ |
| Find Obelisk theorems without prior… (01a26807) | Direct prices: 158 cases cost 16, 14 cost 32, 10 cost 64; 107 unresolved | Script; certificates rechecked | Every "exactly 16" rests on the unchecked written theorem in `Contract.md` |
| Review Obelisk theorems for prior art (01a26d94) | Hidden memory: 2 bits if pre-correlated, 2m bits from blank | Lean for one plane; lower bound Written | Lower bound untested by computation. No prior-art review done |
| Review Obelisk v6 repository (01a266ca) | A controller with a 4-value marker performs the exchange with no step counter; one route family of 840,736 is minimal | Script | Uniqueness depends on the comparison adopted mid-turn; two other definitions give two minimal rules. An earlier "one family" claim was corrected to 333 tied |
| Explain this and its Markov relation (01a26769, new) | Minimum cost π√7/4 for a record that preserves the source, 11.8% below 3π/4 | Unsaved; construction rechecked | The lower bound is the standard shortest-path formula on SU(2). √7 is not derived from otherness, as the session says |
| Review the provided context (01a26729) | Reversible-machine state count with recurrence L(t+1) = L(t) + L(t−D) | Written; brute force for the smallest case only | |
| Compare Obelisk Proofs to Prior Art (01a27121) | Planned readout needs C(d, ⌊d/2⌋) preparations; adaptive needs at most d + ⌊d²/4⌋; exactly 5 at d = 4 | Written; outputs not saved | The first count is Sperner's theorem |
| Prove sharp joint-record memory law (01a26737) | A D-dimensional closed quantum system shows a difference again within D²−D+1 steps | Written; numerics to D = 6; rechecked by hand | Minimal-polynomial argument |
| Prove causal boundary rigidity (01a266e7) | Number of pairings behind A and H is 1·5·9·…·(4k−3) | Script to 12 points | A gap was found at 01:46 in its own clock argument; unresolved |

## "Derive X from otherness" lanes

Every question of this form was again answered "no" as asked.

| Session | Nos this period | What was proved instead | Reader's note |
|---|---|---|---|
| Prove sharp joint-record memory law (01a26737) | No arrow of time in five answers | Archive, identity, novelty, prediction lemmas (Lean) | Pigeonhole, common-knowledge partitions, Morse–Hedlund, a liar-style truth table |
| Find the irreducible invariant (01a267af) | No symmetry breaking, no change, no addition from exchange | Exchange uniqueness; commute-or-braid (Lean) | Textbook facts about transvections. Its earlier eight-step preparation arises from none of 32 name-blind rules |
| Prove causal boundary rigidity (01a266e7) | Nothing forces change or time; the arrow is local and chosen | Persistence of H | Dihedral group; multiplicative order of 2 |
| Revise categorical overlap proof (01a26755) | No mandatory trace, no forced locality; field equation open | Conservation, rigidity lemmas (Lean) | Lean statements far weaker than their names. Curvature depends on a free parameter the answer omits |
| Scan all Codex sessions (01a26759) | Learning, both patterns, refinement: all not forced | Merge theorem, six-pairs bound | The merge theorem is Myhill–Nerode |
| Find the fewest types needed (01a267b6) | Stabilization not excluded; one of its own claims corrected (fails in dimension eight) | F³ = F; possibility and necessity (Lean) | Galois connection; maximal cliques |
| Research light, energy, and information (01a2677b) | No third, no symmetry breaking, no shared probe | Odd-motion, no-pairing (Lean) | Each "forced" step equals its hypothesis |
| Identify foundational obelisk theorems (01a267ee) | Five more "not forced" | Coupling and defect lemmas (Lean) | One-dimensional Ising chain, de Finetti |
| Compare wave function formulations (01a26d68) | Three "no" answers | Identification holds iff e = d iff N = 2^e (Lean) | Equivalent to the previous shifted-subspace condition; Seidel switching |
| Map consciousness ontology (01a26d65) | Five "no" answers; one earlier link corrected | sumLock, allOrigins (Lean) | Standard transvection facts; "inevitable" is stronger than the theorem |
| Write A Theorem (01a267c5) | No to three of six; turn 6 narrowed turn 5; turn 4 undercut turn 2 | Regrouping classification (Lean) | Quadratic form and its bilinear form; the 2-cocycle condition |
| Find irreducible proof axioms (01a267da) | No direction, memory or regrouping | Nine-object, fifteen-link table | Likely the classical smallest graph with cyclic symmetry of order three |
| Synthesize Obeliskal theory of otherness (01a26cea) | None | Merge classification: d+1, d+1, d, d+2 bits | Extraspecial 2-group; one identity is a definition |
| Synthesize ongoing Codex sessions (01a2823d) | The four-input response is not forced | C76 forced under "records affected only by later operations" (Lean) | The asymmetry is built into the protocol |
| Formalize rank-one extension step (01a281f5) | A minimum 16-state machine need not be the quaternion action | 12 of 1,296 machines pass the triangle condition; all are Q8 × C2 (Script, rechecked) | The selecting condition is supplied |

## Cheapest checks for the largest claims

1. Degree-0-2-4 theorem for every n: maximise D − E numerically at n = 7 over such inputs, and have a second reader re-derive section 4 of `linear-cubic.tex`.
2. The odd inequality that would give all n: test it numerically at degree five.
3. Gross 1972 and 1975: still unread; needed before any priority claim.
4. Direct prices: read "Necessity and the gap" in `relationship-quotient/Contract.md`.
5. Collective purity: look up Levenshtein's bound for d(d+1) vectors with overlap at most 1/d.
6. π√7/4: look up the shortest-path length on SU(2) with two allowed directions, and confirm the two arXiv numbers the session cites.

## Added 02:35: check of the return-action commits (`d9180702`, `36e2161b`)

Claim in `research/v7/return-action/WithoutRenaming.md`: with no renaming symmetry and no bound on the history group, a machine over the four visible states that changes on every repeat, changes on every triangle, and separates the two orders of every pair needs at least 16 states; at 16 states the condition "every triangle differs from every immediate return on every preparation" holds exactly when the three squares are equal, and exactly then the machine is the regular Q8 × C2 action, unique up to naming hidden states.

Referee's check: an independent exhaustive search (own code, no use of the session's reductions beyond naming fibres by transport from blank).

- Fibre sizes 1, 2, 3: no machine passes. The minimum is 16 states. Confirmed.
- Fibre size 4: 6,210 machines pass the repeat, triangle and pair-order tests (6,174 also pass the four-step returns).
- Exactly 6 of them have equal squares, and the same 6 are the ones where triangles differ from repeats. All 6 are regular with group Q8 × C2. Confirmed, including uniqueness (the session reports 6 tables in one orbit).
- Rivals at 16 operations: 36 machines with the group the session names (three distinct squares, centre of order four), and a further 36 with a single involution, which the write-up does not mention. Larger rivals have groups of order 32, 64, 256 and 1,024. In every rival some triangle equals a repeat.

What it does not change: the selecting condition is still supplied. The file's own "Operational limit" section says no rule gives the observer a reader for the extra coordinate. The Lean file checks the rival's finite facts only; the classification is a written proof plus enumeration.


## Correction added 03:45, Dec 17: how to read the "derive X from otherness" lanes

The referee described these lanes as failing because every question came back "no". That reading was wrong, and it was made without checking what the method is.

The Obelisk algorithm is defined in `Obeliskal-Theory/notes/Glossary.md`: test whether a requested answer is constant on each class of cases with the same available record. One pair with the same record and different answers (a collision) refutes a proposed decoder. The program in `obelisk-core` returns the collision, the minimum probe that repairs it, and the smallest observation-preserving quotient.

When a session is told to use it, it restates the request as "is X recoverable from this record", searches for a collision, reports "no" with the explicit pair if one exists, and then finds the smallest added distinction that removes the collision. A "no" with a witness, followed by an exact statement of what must be added, is the designed output of the method. It is a result, and the tables in this file should be read that way.

What still holds: these outputs are characterisations. They state exactly which distinction must be supplied and do not show that it is forced. The referee notes that many of the conditional results match known mathematics remain as written.

The instruction in `GOVERNOR-PROMPT.md`, "Do not open requests of the form derive X from otherness", rested on the same wrong reading and should not be relied on.
