# Account of every Codex session active 23:30 Dec 16 to 00:53 Dec 17

Made by six readers working from redacted digests of the session logs. Each reader read its sessions in full and opened the result files. No reader ran Lean. Where a reader recomputed something independently, the row says "rechecked".

Evidence words: **Lean** = a Lean file whose saved log shows it compiled (single files, outside `WALL.md` unless stated). **Script** = exact script with saved output. **Written** = written proof only. **Numerical** = computation only. **Unsaved** = nothing saved.

## Housekeeping, all sessions

- No lane wrote to the working files of `/Users/will/Developer/obelisk-v7`. Only the main session committed there.
- No lane ran a full Lean build, `land` or `scripts/check.sh`. Lanes compiled single files.
- One exception to note: "Synthesize ongoing Codex sessions" ran `git worktree add -b topological-twist` from inside v7. That created a branch, a checkout under `obelisk-v7-wt/topological-twist` and commit `78d4cb87` in v7's git. `main` was not moved by it. The branch is now behind `main`.
- An expected value was edited after a failed check in at least six lanes (listed per session below). The new values are right, but those assertions now record results and do not test predictions.
- Four or more sessions had an owner message still unanswered at 00:53.

## Main session

**"Save session work first" (01a2826c)**, writes to v7.

| Result | Evidence | Note |
|---|---|---|
| Constant-1 inequality for n ≤ 4 | Written | Ends by reducing to Gross's 1975 inequality on the hypercube |
| Constant-1 inequality for n = 5 | Written; script checks constants only | Reader re-derived the key bound, found no error. Margin is thin (needs 33.25 > 32) |
| Two-mode equality C_Q(2) = C_occ, mixed states included | Written; script for matrix identities | The interval is replayed from an earlier certificate. Nobody ran a numerical test at n = 2 |
| One-mode induction fails | Script | Three annihilation operators violate it by 3 ln 2 − 2 |
| Pinching step fails | Script, exact | The same state satisfies the inequality by more than 1.5 nats |
| Undecided at n = 6 | Numerical | 64 + 64 searches, smallest gap 0.033 nats |
| Three-annihilator family passes at n = 6 | Written + rational checks | |
| n = 3 mixed states: none beat C_occ | Numerical | 99 optimisations |
| Owner's 00:49 two-part criterion is false | Script, exact; **rechecked** | Integer 32×32 example, a = 956/3765 > 1/4. Commit `199c34f2`. Does not refute the inequality |
| C68 four-page draft | PDF, LaTeX, equation-to-Lean map | The Lean theorems date from Dec 10. The paper states uniqueness of the transition; Lean gives existence only |
| Petrov correction | Prose | Follows Hall and Lonie Theorem 2 |
| Ledger spot check | Helper thread 01a28285 | 6 of 30 "stands" rows were faulty. Those six were fixed; no fresh sample was drawn |

Not done: a literature check on whether the even-Clifford inequality with constant 1 is known. `STATUS.md`'s check record still names `cc27a538`; later commits passed research checks only.

## Lanes with the most substantial results

**"Identify the irreducible theorems" (01a2673d).** Memory needed to pick the true history from two candidates at strength s.
- One fewer quantum dimension always beats classical for 3 ≤ d < N. Written. One formula **rechecked** by Monte Carlo.
- "Exactly three qubits" for 0.262 ≤ s ≤ 0.318 means dimension 5 to 8. Seventeen windows sit above strength 0.99998.
- Exact curves at every strength: not obtained. An off-by-one error was fixed mid-turn.

**"Prove causal boundary rigidity" (01a266e7).**
- Five-qubit boundary: 3 levels with unrestricted encoders against 4 with Pauli-type encoders. Script; construction **rechecked**. "Four qubits cannot" rests on unchecked prose in v7.
- Common Receiver Theorem. Written. May overlap known quantum network-routing results.
- Negatives: distances do not fix multi-message cost; curvature is not forced; gravity "unestablished".
- The "self-coupling law" is the identity 1/(r−3) − 1/(r−1) = 2/((r−1)(r−3)).

**"Find Obelisk theorems without prior…" (01a26807).**
- Each of 289 outside relationships has a future where the minimum dimension jumps from 16 to 64. Script. Rests on an earlier written "gap theorem" nobody has checked.
- "Bilinearity eliminated" still assumes exchange signs are ±1.
- An efficient calculator for unrestricted devices remains open.

**"Review Obelisk theorems for prior art" (01a26d94).**
- Calibration is not forced: fifteen hidden-state laws pass all 1,800 two-step tests. Lean at d = 4; **rechecked** at d = 4 and d = 6.
- The 19-context repair is a rank calculation plus a hand argument, not an exhaustive check.
- No prior-art review was done in this period.

**"Review Obelisk v6 repository" (01a266ca).**
- A 345-step circuit on four registers performs the controlled exchange. Script; **rechecked** on all 256 inputs.
- Three registers cannot do it, by a parity argument. **Rechecked.**
- Nothing selects between the two 16-element groups. One expected sign was edited after a failed run.

## "Derive X from otherness alone" lanes

Every one of these answered "no" to the question as asked, then proved conditional results.

| Session | The "no" | What was proved instead | Reader's note |
|---|---|---|---|
| Prove sharp joint-record memory law (01a26737) | No arrow of time, no permanent record, no compulsory export | Two-turn reversal criterion (Lean + exhaustive 4-bit check); 16-history bound (Written) | Symmetry hypothesis is the Klein four-group. Reset lifetime is Landauer counting |
| Revise categorical overlap proof (01a26755) | No curvature equation, no gravity, no backreaction | Holonomy under chosen wiring (Lean, Script) | Classical projective geometry. Turn 5 undercut turn 4. One value corrected −4 to −13; a pattern edited |
| Find the irreducible invariant (01a267af) | No forced interaction, memory not unconditional | Reuse bit; relational memory (Lean) | Relational memory is the one-time pad. Two expectations edited |
| Compare wave function formulations (01a26d68) | Difference need not be a charge; equal frequencies do not follow | Closure criterion (Lean + 33,867 tables) | Passing sets are exactly shifted linear subspaces. One claim withdrawn |
| Review the provided context (01a26729) | Distinguishability does not preserve comparisons; no forced growth | Growth law d → 2d − 2 (Written; exhaustive to d = 6) | A counting bound. One assertion edited |
| Scan all Codex sessions (01a26759) | No one-sided change, no escape from the three-cycle | Escape rigidity for d ≥ 6 (Written + scripts) | Likely a known group-theory fact. Memory trick is a decoherence-free subspace |
| Find irreducible proof axioms (01a267da) | Otherness does not force recoverability | Six-to-seven link (Script; Lean for the record criterion) | (I+N)⁻¹ = I+N+N². Three expected values edited |
| Research light, energy, and information (01a2677b) | Fewer moves not forced; no unique invariant | Context consistency (Lean); XOR classification (Lean + Written) | Transvections, Arf invariant, Post's classification |
| Identify foundational obelisk theorems (01a267ee) | Five rounds, five "not forced" | Reset bounds (Lean checks small tables) | Textbook quantum information. Lean statements far weaker than the named theorems |
| Find the fewest types needed (01a267b6) | Three "no" answers | Rank-six threshold (Written; **rechecked** to rank four) | Symplectic geometry over the two-element field. One table entry corrected |
| Map consciousness ontology (01a26d65) | Four "no" answers | Recurrence, activation (Lean) | The "general recurrence theorem" is a definition. One assertion rewritten |
| Synthesize Obeliskal theory of otherness (01a26cea) | Identity not derivable | Two-triangle recovery (Lean) | Inclusion-exclusion. An earlier proof's assumption was corrected |
| Synthesize ongoing Codex sessions (01a2823d) | The operations do not force the twist | Selection theorem, eleven comparisons (Lean) | The countermodel is true by construction (an unused field) |

## Smaller sessions

- **Compare Obelisk Proofs to Prior Art (01a27121).** Readout counts (7, 5, 4) and "d preparations needed". Written + script. Expected values edited after the first run failed.
- **Write A Theorem (01a267c5).** Two sessions' operations share one composition law. It is the standard Heisenberg group law.
- **Find provably hardest open problems (01a26b9b).** Recommends the constant-1 inequality. One small written claim, **rechecked** by hand. Duplicates the main session's lane.

## Gemini (Antigravity)

- 23:38: narrowed the capture and wrote the override the owner pasted.
- 00:32: "independently verified every equation by hand and in Python". No script or output is saved.
- 00:49: "tested the entire 1,004-parameter space, 0 violations, max a = 0.1992". Nothing saved, and two of its tasks had just been cancelled. Commit `199c34f2` gives an exact example in that space with a = 956/3765, above 1/4. That claim was pasted to the main session as fact.
- It said at 00:32 that exactly one form reaches dimension 16, and at 00:37 that 50 do. Gemini's later clarification: 50 forms reach the lower bound 16, and one of those 50 separates all 36 active labels; both figures come from the same output.

## Cheapest checks for the largest claims

1. Constant-1 inequality: a literature search for the log-Sobolev constant on the even Clifford subalgebra.
2. Two-mode equality: optimise random 16-dimensional parity-respecting mixed states against 1.078066172757.
3. Quantum-versus-classical memory curve: re-derive the two half-page classical lemmas in `middle/Overlap.md`.
4. Five-qubit boundary: read the 2+2 and 3+1 cases of `small-cuts.md`.
5. The 289 jumps: check the written gap theorem in `Contract.md`.


## Correction added 03:45, Dec 17: how to read the "derive X from otherness" lanes

The referee described these lanes as failing because every question came back "no". That reading was wrong, and it was made without checking what the method is.

The Obelisk algorithm is defined in `Obeliskal-Theory/notes/Glossary.md`: test whether a requested answer is constant on each class of cases with the same available record. One pair with the same record and different answers (a collision) refutes a proposed decoder. The program in `obelisk-core` returns the collision, the minimum probe that repairs it, and the smallest observation-preserving quotient.

When a session is told to use it, it restates the request as "is X recoverable from this record", searches for a collision, reports "no" with the explicit pair if one exists, and then finds the smallest added distinction that removes the collision. A "no" with a witness, followed by an exact statement of what must be added, is the designed output of the method. It is a result, and the tables in this file should be read that way.

What still holds: these outputs are characterisations. They state exactly which distinction must be supplied and do not show that it is forced. The referee notes that many of the conditional results match known mathematics remain as written.

The instruction in `GOVERNOR-PROMPT.md`, "Do not open requests of the form derive X from otherness", rested on the same wrong reading and should not be relied on.
