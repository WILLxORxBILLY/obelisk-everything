# OB-ROUT-3: Lean files of 3-studies/computation/odd-routing

73 files, 5418 lines, all read in full. All are Lean. There is no .obl program in the list or under this folder. So the 32 words (`force`, `covers`, `change` and so on) do not occur as language words. Judgments are Lean theorems. "Recovery" below is `Reads` or `Decode`, discharged through `Obelisk.recovery_iff_constant_on_fibres`. In all 73 files: 0 `sorry`, 0 `axiom`, 0 `native_decide`. Nothing was run. The ids are OB-ROUT-3-NNN, shortened to NNN.

The `ROUT` Drive note names none of these subfolder results in prose. Each report is the subfolder's README.md.

Most important gaps between program and report:
- local-return/Memory assumes that the seven outcomes leave the same board. It does not prove it.
- local-return/Clearing keeps two of its invariants under a step, not the third (`Bound`), in the files listed.
- exchange/Compact proves a weaker necessity theorem than exchange/Necessity (no production schedule in the record). The README says this.

## 3-studies/computation/odd-routing/dispensable
- **What the programs are:** 1 file, Silent.lean. Imports Irreducible (not in list).
- **What is declared:** register = a 16-state quaternion cell times a counter mod n+1. Three commands. Two six-letter blocks, ABCCAB and CABCAB.
- **What is built:** the counter goes up or down only on the blank/A edge. Histories are repeated blocks.
- **What is judged:** 9 theorems. Writing twice restores Q and the counter (001). Four writes return. The enlarged machine passes the persistence inequalities. Q is recovered by forgetting the counter. n+1 histories of length 6n, each letter 2n times, reach n+1 counter values (002).
- **In Lean:** no hypotheses beyond n. No `decide +kernel`.
- **Report:** README section 1: "Silent checks all m ≥ 1". Same statement.
- **Programs beyond report:** nothing.
- **Not read:** the other 10 Lean files (not in list).

## 3-studies/computation/odd-routing/exchange
- **What the programs are:** 17 files. Router → Trace0-3 → Walk → Half → Repeat → ReturnOrder. Vacancy and Compact sit on Basis. Rows sits on Router. Necessity imports provenance/Past. Probe, CompactProbe and ShortProbe only print axioms (006, 010, 016).
- **What is declared:** four sites (u,a,v,b) over 16 quaternion codes. Six requests D,F,C,d,f,c. Two convention bits k, r and an extension bit e. A fixed rule from six booleans to one write, 10 listed rows, default c (013). 14 rows actually met.
- **What is built:** segments of 6 or 8 boards (014).
- **What is judged:** 32 theorems. Probe D-then-C reads (k==r) XOR e; c-then-D reads k==r (004). Passive observation cannot recover e; c or d repairs it (005, 008). Segments are correct (017-020). The rule restores everything after two segments, never shows the wrong vacancy, and shows the right one (007, 011). The signal over time determines e (012). No memoryless rule on four vacancy flags separates r (021), and one probe does (022). Each of the six inputs is necessary on the 14 rows (015).
- **In Lean:** Trace0-3 by `decide +kernel` over active pairs. "Passive" means all futures without d and c (009).
- **Report:** README. Same as the program. The unique-policy search (576 policies and so on) is computational and not in Lean, as the README says.
- **Programs beyond report:** `noClock` is proved for k = true only, which covers the two witnesses.
- **Not read:** Cell, Move, Opening (not in list).

## 3-studies/computation/odd-routing/exclusion
- **What the programs are:** 5 files. Probe → Exclusion → Return → Rescue → Audit (024). SeparateLift.lean here is byte-identical to the vacancy copy.
- **What is declared:** a board of sites with visible value and hidden value. 41 contact rules, each at most 6 sites (028). Two competing retirements on n and t.
- **What is built:** two 27-write witness runs. A ten-write rescue word (030).
- **What is judged:** 34 theorems. Old fork writes commute (027). Extinction criterion (025). Menus force the runs; equality of p and q1 names the route (029). After a double retirement the visible board is frozen (026). Restorable iff exactly one retired (032). A decoder exists although no legal word restores (033). With a spare site w, restorable iff w is nonzero (031).
- **In Lean:** hypotheses are distinct active a, b and the prepared triangle board. `Classical.byContradiction` once.
- **Report:** README. Same.
- **Programs beyond report:** `localCost` is about a hand-written formula (`afterLocal`), not stated through `commit`. Its witness swaps the values A and C with the common site holding 2 (B in the top README's coding). The README words it as "assignments of A,B with e=C". This is a relabelling.
- **Not read:** Separate.lean (not in list).

## 3-studies/computation/odd-routing/vacancy
- **What the programs are:** 1 file, SeparateLift.lean, on Separate.lean.
- **What is declared:** any relabelling f of the colours that keeps zero, equality, XOR and F. A route bit b.
- **What is built:** three opening writes, then the chosen route.
- **What is judged:** 7 theorems. The computed menus force the run (034). All sites but p, q1, r1 return; those three end with fixed values (035).
- **In Lean:** covers arbitrary hidden values and any register law.
- **Report:** README: "17 of 20 sites return". Same.
- **Programs beyond report:** nothing.
- **Not read:** Audit, Join, Lift, Limits, Probe, Separate (not in list).

## 3-studies/computation/odd-routing/extension
- **What the programs are:** 9 files. Parity → Choice → {Circuit, General} → Sensors → Encounter → Mirror → Handoff → Probe (047).
- **What is declared:** a law f on 16 codes. Order r means f is the product in that order on active pairs (036). Properties Legal, Pure, Good come from the earlier study.
- **What is built:** a 7-site circuit; an 8-write test with two permission looks.
- **What is judged:** 48 theorems. Parity sign (046). One word [10,9,7] from 13 separates the orders (038). Regrouping iff native order (037). Circuit returns iff native (039). Eight-write test passes on all pairs (040). Retirability of one new site gives order everywhere (041). General laws: faithful iff native (042), with a counterexample without faithfulness (043). Substitution is an old division move iff orders disagree (044). Mirror relabelling hides absolute order from any wiring (045). Visible data cannot recover r, one probe can (048).
- **In Lean:** `general` needs Legal and the two regroupings, not Pure or Good.
- **Report:** README. Same.
- **Programs beyond report:** nothing important.
- **Not read:** Cell, Move, Opening (not in list).

## 3-studies/computation/odd-routing/local-return
- **What the programs are:** 12 files. Formation → Growth → Release → Handshake → Blind. Join → Repeat → Selection → Clearing → Memory → Reuse → Probe (059).
- **What is declared:** any finite set of sites on two sides; a plan giving each site at most one source pair; four stages 0-3 (055).
- **What is built:** snapshot updates, filling runs, staged release, supply-or-take choice (063).
- **What is judged:** 60 theorems. Clean traces keep every ready mask acyclic (052). Maximal filling is full iff reversible (053). Leaf release by three writes (060). Staged run finishes iff reversible (054, 056). Update injective on clean boards (057). Periodic return (061). Generable request sets are exactly the invertible ones, for requests with a source (064). No local veto family works (049). Three-site counterexample with a bad start (062). Seven outcomes need three bits (058).
- **In Lean:** finiteness is `Small`. 15 lines use classical reasoning.
- **Report:** README. Mostly the same.
- **Programs say less:** `recordPrice` takes `clean : ∀ i j, read i = read j` as a hypothesis. That the cleared board is identical for all seven rests on the Python checks. `complete` assumes `Adj`, `Bound`, `Guarded`, `Built` (050). `Adj` and `Guarded` are shown preserved (051). I found no theorem preserving `Bound`, no run type joining `Commit` to `Advance`, and no termination theorem for this version.
- **Not read:** Cell (not in list). The README's full supply-chain network is only checked in Python, as it says.

## 3-studies/computation/odd-routing/participation-bound
- **What the programs are:** 9 files. Native → Reuse → Bound → Attain → Single → Clean → Five. Direct and Probe print axioms (070, 073).
- **What is declared:** two input bits; a protected site; partner label 2, 1 or 3 for x, y, parity; four random draws.
- **What is built:** a 7-write circuit (taps) and its 29-write five-site version.
- **What is judged:** 48 theorems. Equal visible label gives equal outcomes for every adaptive program (072). Two probes give the XOR (074). Counting identity (067). Parity hidden gives 2·points ≤ 3N + leak (068), for single-site strategies too (075). Attained: 3 of 4 per bit (066). Even and odd preparations pair to the same emitted state (065). Clean output (069, 071).
- **In Lean:** `Bound` is pure counting over arbitrary rows; the hiding premise is assumed there.
- **Report:** README: "the sharp mean success probability is 3/4". Same.
- **Programs beyond report:** nothing.
- **Not read:** Cell, Move, Opening (not in list).

## 3-studies/computation/odd-routing/provenance
- **What the programs are:** 12 files. Contacts → {Producer, Echo} → Feedback → Past → Parts → FinishGate → ReleaseGate → JoinGate → RebuildGate → ReturnHome; Probe prints axioms (083).
- **What is declared:** four sites, three contacts in two directions, a nine-state production table.
- **What is built:** vacancy schedule d,f,F,c, eight pulses, c,F,f,d; a cleanup word and a rebuild word.
- **What is judged:** 31 theorems. Redistribution iff A equals U (076). All production histories look alike under four law pairs (084). One reverse probe repairs (078). Vacancy readout restores the board (077). Cleanup returns (u,0,v,0) (081, 079, 086). One bit reconstructs (080, 085) and is necessary (087). Whether a change ever happened is lost, one bit repairs (082).
- **In Lean:** finite facts by `decide +kernel`.
- **Report:** README. Same.
- **Programs beyond report:** the "residue" in `cleanPrice` includes the law bits k and r as well as u and v.
- **Not read:** Cell, Move, Opening (not in list).

## 3-studies/computation/odd-routing/retained-contact
- **What the programs are:** 7 files. Carry (on Relay) → Capacity. Activity (on Minimum) → Boolean → Cost → Feedback → Direct (096).
- **What is declared:** three left sites, two right; signal of two bits; 36 relation patterns.
- **What is built:** a 63-write two-stage program; six probe words (lengths 4,4,4,12,9,9).
- **What is judged:** 42 theorems. A live right field stays live (091). Forced activity allows a six-write transfer (092). Second stage writes the high bit while keeping the record (093, 094). Outside test (088). Six adaptive reads recover nine relations (089, 090). At least 36 values needed (095). Six fixed reads also suffice (097) and never write the record (098).
- **In Lean:** `decode6` is a full lookup table, checked by `sixTruth`.
- **Report:** README. Same. The lower bound of nine fixed reads with one source is computational, not in Lean, as the README says.
- **Programs beyond report:** nothing.
- **Not read:** Minimum, Profile, Relay, Probe (not in list). So the README's minimum-repair and three-read claims were not checked here.
