# conversations-rest, chunk 1 of 1: what it holds that the thread lacks

Most of the weight is the 21 December overnight work in the recovered screen recordings (Beal and Blueprint sessions). Statuses are the sources' own; nothing was rebuilt. Screen-recovered text is reconstruction, not original message bytes.

## Items, most important first

1. Learn m hidden partner answers by F18 turns, then restore everything: actors fixed in advance need exactly 2m turns; actors chosen from earlier readings need exactly m+1. Deterministic choosers cannot beat m+1. Written proofs; four supporting results Lean-checked by its account.
   - ids: B-recovery-exports-001-034, O-02-034, O-beal-a-090 | date: 2026-12-21 (screen time) | kind: result | thread: lacks | section: 3.9 who chooses and when; 3.11
2. Same model: the m+1 advantage depends on an outside chooser. Inside one fixed linear F18 system it vanishes. If the observer may reach the original only through its visible comparisons, complete reset costs 4m turns, not 2m.
   - ids: B-recovery-exports-001-033, O-02-038 | date: 2026-12-21 (screen time) | kind: result | thread: lacks | section: 3.11 (who acts); section 7 gap 8
3. Exact F18 turn law: m pairs, t hidden answers kept, j turns allowed direct access. N = max(2m, 4m-t-j), plus one turn if t<m and j=2m-t-1, or if t=m and m-j is 1, 3 or 5. Written; general optimality not end to end in Lean.
   - ids: J-extra-002-013, O-beal-a-091, O-beal-a-085 | date: 2026-12-21, about 8:10 AM (ledger 2026-12-22) | kind: result | thread: lacks | section: 3.10 exact prices | replaced/corrected: The earlier clean form max(2m,4m-t-j) is corrected by the two exceptions
4. Why seven: with no direct access, meeting the 3m bound forces C^T C=0 with no zero row. For odd m at most 7 only m=7 works, its rows the seven points of the Fano plane. So m=1,3,5 cost 3m+1. The [7,3,4] code is classical.
   - ids: B-recovery-exports-001-029, J-extra-002-012, O-beal-a-092, O-beal-a-086 | date: 2026-12-21 (screen time) | kind: result | thread: lacks | section: 3.3 / 3.10; section 5 names
5. Exact shared cost: inputs in disjoint blocks of size m_i, Y_i the AND of block i, outputs AY (XOR combinations). Paid steps = sum of (m_i-1) over blocks whose column in A is nonzero, despite any sharing. Lean end to end inside the circuit model, by its account.
   - ids: B-recovery-exports-000-031, B-recovery-exports-000-030, O-beal-a-082 | date: 2026-12-21 (screen time) | kind: result | thread: lacks | section: 3.10 exact prices the record has
6. Entropy does not bound cost: take a half-space question and move one accepted point. Entropy stays 1 bit, only 2 of 2^n table entries change, yet the width-one cost jumps from 0 to n-2 paid steps. Lower bound Lean-checked; general construction written.
   - ids: B-recovery-exports-000-033, O-beal-a-080 | date: 2026-12-21 (screen time) | kind: counter-model | thread: holds partly | section: 3.10 (beside 'one bit threshold'); 3.8 'entropy is not width'
7. Same exact thresholds, different paths: selector guessing is 1/2+2^(s-k-1) at s paid steps, while a rare reversal stays at 1-2^(-k-1) until the last step. 'Even the complete exact memory-cost curve does not determine that process.' Written general bounds.
   - ids: O-beal-a-077, O-beal-a-078, O-beal-a-079 | date: 2026-12-21, 9:07 AM | kind: counter-model | thread: lacks | section: 3.10
8. Quarter turn from three demands on two successive bits: the pair fixes the next bit; all four pairs occur; each reaches each. Then exactly one rule, T(a,b)=(b,1 XOR a), a four-cycle. No angle or geometry. Lean-checked by its account. The first demand supplies determinism.
   - ids: O-01-022, O-01-023, ov-beal-011 | date: 2026-12-21, 9:58 AM | kind: result | thread: holds partly | section: 3.3 row 3 or 3.11; section 5 quarter turn
9. The comparison table does not fix the wiring. With port-incidence columns M, G=M^T M and K=ker M: a triangle and a star have identical G but different K. So pairwise comparison bits alone are not a Markov state once future meeting tests are allowed.
   - ids: O-13-025 | date: 2026-12-21 (file line 173, next to this record) | kind: counter-model | thread: lacks | section: 3.13 meeting; 3.3 pairing
10. Demands do not fix the selector: two selectors both satisfy symmetry, reversibility and minimum cost, yet disagree on 246 of 648 relations. So 'take the first compatible answer' adds a rule.
   - ids: O-13-023, B-recovery-exports-000-037 | date: 2026-12-21 (screen time) | kind: counter-model | thread: lacks | section: 3.11 what is not forced
11. Determinism with open alternatives: keep the set U of compatible realizations and update U' = {u XOR s : u in U, s in S}. No randomness, scheduler or pick is needed. Choosing one realization still needs a distinguishing input or a derived selection law.
   - ids: O-13-024, mp-after-002, O-blueprint-069 | date: 2026-12-21 (screen time) | kind: formulation | thread: holds partly | section: 3.11 / 3.12 deterministic
12. Force for unboundedly high-order joint questions can be polynomial: two existence tests (C and Q; C and not Q), O(n^4 log(n+1)) index operations for the interval-exchange family. Also: two routes agree on every proper subset of observed positions and differ only on all of them.
   - ids: O-blueprint-067, ov-chain-019, mp-after-004 | date: 2026-12-21 (screen time) | kind: result | thread: lacks | section: 3.7 / 3.9; 3.10
13. One construction, four memory questions: possible outcomes 11 bits, odd multiplicities 10, both 14, exact probabilities unbounded. Parity memory for word length n is exactly n(n+1)/2 bits. Joint inspection of 1,2,3,4 positions needs 6,9,10,11 bits.
   - ids: O-blueprint-068, B-recovery-exports-001-015, mp-after-005 | date: 2026-12-21 (screen time) | kind: result | thread: holds partly | section: 3.9 exact laws for how much
14. Path dropped, one bit kept: in the unique-exchange construction, preparation, visible organization and one mobile bit rebuild all 24 hidden positions. Admitting three equally cheap choices per sector raises 1 bit to 24. Scripts and .obl checks reported.
   - ids: O-blueprint-071, mp-after-008, B-recovery-exports-000-039 | date: 2026-12-21 (screen time) | kind: result | thread: lacks | section: 3.9; section 7 gap 8 (one kept bit)
15. Local tests cannot certify identity: a connected double cover with 162 sites answers every site like the 81-site original, but paired sites are never told apart. So no expression of these local operations certifies individual addressability for unknown organizations.
   - ids: B-recovery-exports-000-042, mp-after-007 | date: 2026-12-21 (screen time) | kind: counter-model | thread: lacks | section: 3.13 sovereign expressions; 3.7 closure
16. Distinction becomes reusable capability: two sites agree on return responses to depth d exactly when every expression of depth at most d agrees; a disagreement constructs a separating expression usable later without the original conversation.
   - ids: B-recovery-exports-001-017, O-blueprint-070, B-recovery-exports-000-041 | date: 2026-12-21 (screen time) | kind: result | thread: holds partly | section: 3.9 'memory needs no store'; 3.12
17. Reversible turns give no true arrow: F18 turns are involutions, so a fixed list recurs. With a uniformly random actor: mean wait to lose a comparison 2, to regain it 2^(m+1). Selection is a supplied choice; why it must happen is left open.
   - ids: O-02-024, B-recovery-exports-001-035, B-recovery-exports-001-036 | date: 2026-12-21 (screen time) | kind: result | thread: holds partly | section: 3.11 (arrow, chance)
18. Stopping law for random turns: best fixed request count is 2m-1 up to m=8 and 2m from 9 to 64 (eventual rule written; crossover at 9 unproved). The stationary law equals a static extremal count. Three adjacent lengths improve error 2^-m to 4^-m.
   - ids: O-beal-b-021, O-01-044, O-beal-b-022 | date: 2026-12-21, 7:26 AM | kind: result | thread: lacks | section: 3.11 chance | replaced/corrected: Later the same morning: arbitrary orders, then coefficient 1/2 claimed at 7:43 AM
19. A shrinking decay exponent with no clock: the exact maximal distance has all positive terms 2^(-mj), so successive ratios rise strictly to 1/2 and the effective exponent falls to 1. The variable m is dimension, not time. Computer-assisted maximum proof.
   - ids: O-beal-b-061, O-beal-b-055, O-beal-b-063 | date: 2026-12-21 (screen time) | kind: result | thread: lacks | section: 3.11 time / 3.15
20. Cost of discarding choices: with an adaptive selector on n positive pairs, d selections erase d distinctions if readings and choices are dropped; exactly 2^d supplementary symbols restore them. In general the minimum supplement is the largest number of different chosen traces inside one record value.
   - ids: O-beal-b-026, O-beal-b-025 | date: 2026-12-21, 6:46 AM | kind: result | thread: holds partly | section: 3.7 exact repair; 3.11
21. Direction of a turn: for a crossing pair, the two directed turns give the same table exactly when neither end crosses any third thing. So the table alone fixes the next table only if every participant has at most one positive neighbour.
   - ids: O-blueprint-076, O-03-043 | date: 2026-12-20 | kind: formulation | thread: holds partly | section: 3.11 item 3 (record at file line 37, same block)
22. Failed conjecture: 'when the minimum-rank extension is not unique, one of them is reachable in that many turns' holds in all four-dimensional cases and fails in dimension six: both extensions have rank 4 and need 5 turns. .obl check reported.
   - ids: O-02-021, O-02-022 | date: 2026-12-21 (screen time) | kind: route that failed | thread: lacks | section: 3.3 row 3 / 3.10
23. Entropy and exact storage separate without bound: for fair activation on finite order ideals of width d, 2-2^(1-2^(d-1)) <= H <= d. Exact storage grows arbitrarily large while Shannon entropy can stay below 2 bits.
   - ids: O-atlas-064, ov-atlas-010 | date: 2026-12-20 | kind: result | thread: holds partly | section: 3.8 'entropy is not width'
24. Adding an irreversible operation raises the least memory: crossing alone needs 56 states at 3 sites, crossing plus sorting 60 (law 4^n-2^n+n+1, connected n at least 3), though sorting keeps both observed totals.
   - ids: ov-atlas-005, O-atlas-020, O-atlas-018 | date: 2026-12-21, 7:16 AM | kind: result | thread: holds partly | section: 3.9 'the list of later questions sets the count'
25. Language discipline: 'accepted obligation', a proposed progress mechanism, had been wrongly raised into grants, mandates and an authorization primitive. There is no permit, permission, authorize, allow or grant primitive.
   - ids: J-extra-002-032, J-extra-002-034, B-recovery-exports-000-044 | date: 2026-12-20 | kind: formulation | thread: holds partly | section: 3.11 accepted duty; 3.12
26. Reductions report's ordering: distinction, continuation, sufficiency, permissions, representation, acquisition, computation, execution, distribution, control, each with its own object; no general collapse to one number. Its theme: having an answer now differs from keeping the ability to answer later.
   - ids: B-recovery-exports-001-050, O-atlas-053, O-atlas-054, B-recovery-exports-001-049 | date: 2026-12-20 | kind: account of the whole | thread: holds partly | section: 3.9 portfolio paragraph; section 4
27. Early notes: the cone's interior is 'the artificial world', its exterior the natural world (differs from the imaginary interior and from the outside agents); 'the obelisk primitive is the 1x2x3 unit'; one lone cell can do no work until another is near.
   - ids: 16-conversations-other-00036, 16-conversations-other-00040, 16-conversations-other-00051 | date: 2026-10-11 to 10-18 (huge grain of salt) | kind: formulation | thread: lacks | section: 3.1 table | replaced/corrected: December mathematics

## Names that section 5 of the thread lacks

- Why Seven Appears / strict-f18 (seven-pair, Fano, 21 turns)
- Learning and Return (feedback m+1 against 2m)
- The Exact Shared Cost theorem
- One Event and the Cost of Recovery
- Entropy of a Rare Reversal (entropy plateau)
- Recovering the Control Sizes
- When Two Readings Suffice (quarter turn)
- How Much Memory Forces a Future?
- What Must Be Remembered
- What Selection Costs
- When Rank Misses a Turn
- All Reversible Completions
- Sharp Convergence / The First Correction / The Exact Finite Maximum
- Recovering Comparison from Counts
- Matching Both Signs
- When to Stop Turning
- critical direct-contact budget
- mobile bit
- connected double cover (individual addressability)
- three-owner interval exchange (parity memory)
- separating expression / return depth
- 1x2x3 unit

## Not read

Source zips: I read the cited Markdown of sprint30g/h/i/j, not the .tex copies, pixel mosaics or screen frames. Gap ledger CSV: only five rows. archive-matched-spans, drive-export notes and memories: read as stored records only. MASTER-v7/v8/v9 index and README files not read. No proof or program checked. Atlas quantum and Ising publication results (access order, LDPC rate, streaming law) were read but left out as outside the thread's chain.
