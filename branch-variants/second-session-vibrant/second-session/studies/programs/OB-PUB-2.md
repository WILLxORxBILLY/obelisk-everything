# OB-PUB-2: Lean files of 3-studies/otherness/invariant-crosscheck

49 Lean files read in full. No .obl programs, so no language form, no `force` or `covers` words, no paid steps and no `expect` lines. The judgments are Lean theorems. Nothing was run; every status is the file's own.

Search of the 49 files: 0 `sorry`, 0 `axiom` declarations, 0 `native_decide`. The word "axiom" occurs once in a comment (port_pairs/Sharp.lean:12). `#print axioms` lines are present but their logs are not: the study folder holds only .lean (607) and .md (46) files.

Common terms. "Port law" = `Axiom H`, one sentence about a three-place operation. "Room" = any two distinct ports have a third. "Exchange" = the map S(a,b) for distinct a,b. The files import `Obelisk.Readings.PortAxiom`; I found no file of that name in the collection (earlier copies of the sentence exist under other names, not compared).

## invariant-crosscheck/port_pairs
- **What the programs are:** 6 files, 591 lines, 33 theorems: Models, Sharp, Contacts, Loss, Return, Rivals. Contacts, Loss, Return, Rivals build on Sharp.
- **Declared:** B(F,G) = F and G agree at exactly one input.
- **Built and judged:** bearer, rival group, panel of probes, side tag. [001-007]
- **In Lean:** Models (Mathlib only; ordered field): a finite return test, z-p-2t = z+q iff t=0. Sharp (port law, Room): B true iff exactly one exchange bears the disagreement; every matching rival group is that one; three ports give all of it. Contacts (three ports): two exchanges can agree at two moved inputs with B false; no bearer. Loss: the full B matrix leaves infinitely many fourth ports; a tag works iff the candidates inject into it. Return: the third exchange's value is not generated from a alone; a panel works iff it holds a port other than a; a rational model exists. Rivals: one hidden column is necessary and sufficient.
- **Report:** README.md. "Two exchanges agree on exactly one input if and only if exactly one exchange bears their entire disagreement profile." Same.
- **Beyond the report:** Models.lean's theorem is not stated there; the README only says the file reuses earlier arithmetic.
- **Not read:** Line, Concrete, Probe, Selection, Unbounded (not on list).

## invariant-crosscheck/port_choice
- **What the programs are:** Order, Signal (196 lines, 13 theorems).
- **Declared:** "order free" = distinct and commuting; "via" = some third exchange commutes with both.
- **In Lean:** Order (port law, Room): the whole operation is decoded from the table of commutation; the B matrix never settles S(a,b)c = r, one commutation bit does. [008, 009] Signal: B = (agree somewhere) and not (via); all three patterns occur; neither bit alone decodes B, both do; two different rules pass the listed checks. [010, 011]
- **Report:** README.md. "Two different rules survive even strong tests of symmetry, nontriviality and direct agreement." Same.
- **Beyond:** nothing found.
- **Not read:** Choices, Examples, Probe (definitions grepped only).

## invariant-crosscheck/encounter
- **What the programs are:** Boundary, Last, Probe (286 lines, 14 theorems).
- **Declared:** square(x,y,z,w) = (S(y,w)x, S(x,z)y, S(y,w)z, S(x,z)w).
- **In Lean:** Boundary (port law, Room, p≠q): the predecessors of (p,p,q,q) are the fixed quadruple and one constructed quadruple for each x outside p,q; a tag recovers the old exchange iff it is injective there. [012, 013] Last: that exchange is recoverable iff at least one equation is unfinished; an unfinished record gives back the whole input, for any input. [014] Probe: the fibre is infinite, no finite tag works, two active predecessors differ; a rational instance with p=1, q=-3. [015]
- **Report:** README.md. "A closed encounter can use all its controlling relationships and finish with none of the old controls recoverable." My three files prove this for the control at site A; other sites are in Residual and Symmetry.
- **Not read:** Encounter, Residual, Symmetry.

## invariant-crosscheck/exclusion
- **What the programs are:** Audit, Boundary (144 lines, 9 theorems), on a bare list of two-ended records.
- **In Lean:** Audit (optional evidence reading, no self-record): x forces y iff x=y; x rules out y iff a record joins them. Uses classical logic. [016] Boundary: a strict neighbourhood inclusion with a non-empty smaller side needs four points; a path attains it; one record gives no direction. [017, 018]
- **Report:** README.md, Interchange, Four Positions and Exact Consequence theorems. Same.
- **Not read:** Incidence.lean (holds the order, rigidity and preorder theorems).

## invariant-crosscheck/fixed_bound
- **What the programs are:** 10 files, 1350 lines, 71 theorems: Panel defines a "rail"; CoreGap, Exclude, Far, Barrier, Link, Depth, Probe, Same, Main build on it. Imports FixedTests, Opposite and second_involution (not on list).
- **Declared:** graph of exchanges, edge = distinct and commuting. profile(x,y) = which neighbours of x share a neighbour with y. Rail = ports u(0), u(1), ... with two rules. [028]
- **In Lean:** CoreGap: the two-test gap; a profile match of a touching y lies outside x's closed neighbourhood. [020, 021] Panel: sufficient yes and no rules. [029] Exclude, Link: integer certificates forbidding answers. [023, 025] Far: no exchange through the opposite port on the same rail matches, for all p,q. [024] Barrier: neighbourhood exclusion. [019] Depth: infinitely many positive and negative tests. [022] Same: 19 ratios certified with large integers under `decide`: every step 2..17, plus 3/2, 4/3, 5/4. [032, 033] Probe: four answer patterns (tests at 3024, 3402); finite records leave infinite classes; exact decodability. [030] Main: a touching pair forces a third port. [026, 027] One `set_option maxHeartbeats 1200000`.
- **Report:** README.md. "Whether *every* third match is impossible remains open." Same; no file claims the universal statement.
- **Differences:** `exact_price`, cited as the two-bit price, is a fact about pairs of booleans with no port content. [031] `Panel.no` is a second negative rule I did not see stated in the README. The README's rule "t²-c² = k²+s² gives no" appears as certificates, not as one theorem.
- **Not read:** FixedTests, Opposite (grepped only).

## invariant-crosscheck/grand_synthesis
- **What the programs are:** Cross, Tags (214 lines, 12 theorems).
- **In Lean:** Cross (anonymous graph with a port presentation): two neighbours p,q of x with x their only common neighbour decide whether two routes agree at x; one adjacent partner cannot. Keeping all positive cross-comparisons forces u = v. [034, 035] Tags (arbitrary reading types): six tag values are necessary and sufficient, and multiples of five need none. All **assume** the collision pattern. [036, 037]
- **Report:** README.md and Four.md. "Tags.lean checks ... **given** the conflict classification." The classification (33-case certificate) is written text and Python. Cross matches the Two-Neighbor Theorem.
- **Beyond:** the Flat Archive Witness Theorem has no Lean here.

## invariant-crosscheck/implementation
- **What the programs are:** Residue, Witness (540 lines, 31 theorems).
- **In Lean:** Residue (port law, Room, any address set): an in-place exchange is its own inverse; finite runs keep the generated set; three values never become two; simultaneous writes can lose a value only through a cycle of lost parents. [038, 039] Witness: eight gates on six registers replace all six values with values disjoint from the starting four; every distinct final triple is reached once; a simultaneous two-write collapse. [040, 041]
- **Report:** README.md. "every original value disappears from every location". Same.
- **Less than the report:** for the four-slot run ACB, ACD, CDA giving (e,e,c,f), `Witness.four` states only the identity and inequalities, not the run. [042]
- **Not read:** Transfer.lean.

## invariant-crosscheck/indispensable
- **What the programs are:** Tree, Bridge (159 lines, 13 theorems). No port law.
- **In Lean:** Tree (binary strings): two children reproduce a parent; no profile is indispensable; finite deletions keep every comparison represented. [043, 044] Bridge: a reverse can be omitted per record; under disagreement closure the singleton return law needs a copy of the original profile. [045]
- **Report:** README.md, Two Children and Profile Return theorems. Same.
- **Not read:** Core, Return, Closure.

## invariant-crosscheck/last_difference
- **What the programs are:** 10 files, 942 lines, 46 theorems: Rays, Tracks, Motion, Shared, Network, Samples, Seam, Coverage, Detector, Probe.
- **Declared:** every site replies S(x(L i), x(R i)) applied to x i. "Mutual" wiring: if i uses j then j uses i.
- **In Lean (port law, three distinct ports):** finite mutual networks: all replies p iff all values p. Arbitrary size: erasure of a non-constant state exists iff there is a two-sided infinite path. [049] Values along it never repeat. [051, 056] Local answer p iff neighbouring edge shifts are equal. [048, 055] Recovery needs two sites per chain for the state or shift, one for "did any differ". [046, 047, 053] Ring: at most N-2 sites answer p after a change. [054] Probe: rational example and a directed counterexample. [050] A known stride can be divided out. [052]
- **Report:** README.md. "It cannot forget that there was a difference." Same, under mutual wiring.
- **Not read:** Persistence (finite histories), Directed (rational directed case).

## invariant-crosscheck/necessary_comparison
- **What the programs are:** Lines, Local (305 lines, 22 theorems). Rational numbers with a point at infinity; neither imports the port law nor proves it for this H.
- **In Lean:** Lines: all word equalities within rows or columns are the same for every d; one crossed midpoint equality decides d=0; no exchange-preserving map carries the columns. [057, 059] Local: one vote isolates the correct value; a write-site equivalence. [060]
- **Report:** README.md. "no function of the whole executed comparison record can decide whether the reference motions agree."
- **Less than the report:** the circuit is Python; Lean has only the line profiles. The target `uniform` is defined as equality of the numbers (1+d·i)·k, not derived from exchange action. [058] The README and Checks.md say the link is written proof.
- **Not read:** Dependencies.lean.

## invariant-crosscheck/relative
- **What the programs are:** Self, Bridge (229 lines, 18 theorems). Self.lean is byte-identical to self-bearing/Self.lean and orientation/Self.lean.
- **In Lean:** Self (symmetric Boolean, silent diagonal): the marked set is recoverable from the crossing record iff equal records share a mark; a bearer or closure suffices; one bit is sharp on four points; a matching needs m labels. [061, 062] Bridge: three strangers admit only the trivial splits; a triple with a bearer collapses classes and gives recovery. [063]
- **Report:** relative/README.md (Three Strangers, Triangle Reversal); Self's results are stated in self-bearing/README.md. Same.
- **Not read:** Relative.lean and the other copies.

## invariant-crosscheck/reciprocity
- **What the programs are:** Example (61 lines, 5 theorems; two `set_option` lines).
- **In Lean:** a 5×5 table, used both ways, satisfies the triple-return law, all rows and columns distinct and proper, yet one record is one-way. Independent tables can fail the law. [064, 065]
- **Report:** README.md, table and "The profiles return exactly." Same. Its "Eight of the 32 starting subsets" is not a theorem here.
- **Not read:** Return.lean.

## invariant-crosscheck/regeneration
- **What the programs are:** Cuts, Minimum, Probe (434 lines, 30 theorems).
- **In Lean:** Cuts (arbitrary readings): a fact readable at every cut = a fact of the chain classes. [066] Minimum: six and three states on a six-phase cycle; a general all-positions theorem assuming single-coordinate collisions. [067, 068] Probe: suffix decisions give the eventual class; disagreements run back to a cycle; four-port repair (port law); two ports are closed. [069, 070]
- **Report:** README.md, table "Exact Cut Theorem".
- **Less than the report:** the "8 of 12" row has no Lean theorem, and the 12-slot witnesses are not built (only the hypothesis `mix`). Checks.md says so. That three ports are *sufficient* is also not in Lean.

## invariant-crosscheck/relative_scale
- **What the programs are:** Ratio, Recipes (252 lines, 24 theorems). No README or log at this level.
- **In Lean (port law, Room or three ports):** Ratio: a touching pair names one third exchange; turns compose and are faithful. [071] Recipes: a port term for every fraction p/q; term(p/q) = term(i/j) iff p·j = i·q; iterating multiplies; the choice of third port does not change which fractions are equal. [072, 073]
- **Report:** none found for these two files. anonymous/README.md says: "The earlier port-only drafts in the parent directory are outside this proof chain."
- **Beyond the reports:** positive rationals with multiplication, stated directly from the port law. I found no README that states it.
- **Not read:** Rival, Squares, Window (not on list).
