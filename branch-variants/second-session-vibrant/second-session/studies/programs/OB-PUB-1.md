# OB-PUB-1: Lean files of 3-studies/otherness/invariant-crosscheck

All 53 files read in full (5,745 lines). No `.obl` program is on the list. Declarations: 0 `sorry`, 0 `axiom`, 0 `native_decide`. The one hit for the word `axiom` is a comment (port_choice/Choices.lean line 56). The files print dependency lists with `#print axioms`; those outputs were not checked. Nothing was run. Ids below are short for OB-PUB-1-nnn.

## invariant-crosscheck (root)
- **What the programs are:** one Lean file, Outside.lean, 4 theorems.
- **What is declared:** any type I, a Boolean table B, symmetric, silent diagonal.
- **What is built:** K(x,y) is yes when the rows of x and y differ and B(x,y) is no.
- **What is judged:** rows of B decode from rows of K iff every positive pair has a third row, unlike both ends, that tells them apart [001]. Same condition iff K(K(B)) = B [002]. With disagreement closure, iff there is no isolated triangle [003].
- **In Lean:** imports Recovery.
- **Result carried:** README.md, Outside Witness and Isolated Triangle theorems. Same statements.
- **Report says more:** Ten Profiles, Four Probe and Missing Comparisons are written proofs plus Python, not Lean. The README says so for Ten Profiles.
- **Not read:** check.py, Recovery.lean.

## bearer
- **What the programs are:** Bearer.lean (15 theorems), Rook.lean (2).
- **What is declared:** symmetric silent B. A bearer z has a row equal to the XOR of the rows of x and y. Rook: 9 cells.
- **What is judged:** a countermodel on finite ordered trees: every finite list of positions has a match, no position matches everywhere [004]. Unique common-neighbour profile plus the outside witness rules out bearers [005]. Under uniqueness, a triangle corner bears iff outsiders answer 000 [006]. The 3 by 3 grid, by `decide` [007].
- **In Lean:** Bearer imports Outside; Rook imports Bearer. Also `never` and `separated` (any rich symmetric table) and `escape` (a finite match can avoid any finite list of profiles).
- **Result carried:** bearer/README.md, six theorems. Same. `counter` does not itself state "distinct rows"; `separated` supplies it.
- **Not read:** Outside.lean and Recovery.lean copies.

## collective
- **What the programs are:** Closure, Core, Readout, Return (22 theorems).
- **What is declared:** symmetric silent B; for Core and Return, arbitrary one-way relations.
- **What is judged:** under closure, covering rows are equal [008]; a position is essential iff no other has its row [009]. A row is needed iff it misses a target that every higher row reaches [010]; unneeded rows can be dropped [011]. Closure iff zero added columns fail and any one added column recovers "original or rival" [012]. A reverse record is forced iff essential, or (all families) every source reaches y [013][014].
- **In Lean:** Closure imports Core, Outside; Core imports Return; Readout imports Collective; Return imports nothing.
- **Result carried:** collective/README.md (One Column). The program says more: an "iff closure", where the prose says "under the theorem". Core is reported in indispensable/README.md, Return in reciprocity/README.md; same content.
- **Not read:** Collective.lean (only the `Test`, `iffTest`, `forward` lines), Examples.lean.

## common
- **What the programs are:** Other.lean, 8 theorems.
- **What is declared:** symmetric D with no self-pair; a 4-point triangle with one tail; 3 points.
- **What is judged:** a positive pair forces an informative rule; three corners of a rectangle fool equivalences; connected D with an edge loses every exclusion under equivalences iff it has an odd closed walk [015]; on the tailed triangle a joint fact cannot be recovered from each end; swap-invariant answers on 3 points are constant [016].
- **In Lean:** imports Constraint, Relative.
- **Result carried:** common/README.md. Same.
- **Not read:** Constraint.lean, Relative.lean.

## complement
- **What the programs are:** Partner.lean, 10 theorems over an incidence net from Incidence.lean.
- **What is judged:** the third exclusion list equals the first [017]. The partner test holds iff one position's covers are exactly x's neighbours [018]. Partners are mutual, unique up to equal rows, and reverse the order. Without self-links no partner has x's row.
- **In Lean:** imports Incidence.
- **Result carried:** complement/README.md, Third Exclusion and Reciprocal Partner. Same.
- **Not read:** Establish.lean, Examples.lean, Incidence.lean.

## dec18_synthesis
- **What the programs are:** Algebra.lean (6 theorems), Probe.lean (5).
- **What is declared:** a division ring with the hypothesis "a²+b² is never −1" (no commuting assumed); any port model's graph.
- **What is judged:** that hypothesis kills a commuting three-square sum [019], a second scale, and two fixed quartic equations (625/144/600 and 28561/3600/20280, characteristic zero) [020]. If recovery fails, every centre has infinitely many touching vertices with at least 4 equal profiles [021]; finitely many at one centre gives a decoder [022]. A pairing condition gives a unique mirror.
- **In Lean:** Algebra imports only Mathlib; Probe imports Obelisk, Four.
- **Result carried:** dec18_synthesis/Proof.md. The program states less. The headline "Fixed Neighbor Theorem" (the full graph determines the operation for a projective line over a char-0 division ring) is not in Lean. The chart, the step from the port law to the exclusion, and the exhaustion of rivals are written. Proof.md and README say so.
- **Not read:** the nested copies of second_involution and universal_graph, example.py.

## second_involution
- **What the programs are:** 16 files, 93 theorems (the README's count matches).
- **What is declared:** any port model with room; its commutation graph; "answers" are the realizable agreement relations.
- **What is judged, by file:**
  - Lines: path of length 3 between contacts [029]; subdivision; connectivity. Probe: contacts are non-adjacent [034].
  - Action, Commute, Contact: reflection identity [023]; answers equal iff pulling is centre-independent both ways [025]; unique mirror iff mirrors agree on touching vertices [026].
  - Almost, Growth, Rival: finite differences force equality [024]; answer families finite iff equal [028]; unique mirror iff the pulled-back set is finite [037].
  - Sphere, Narrow, Four: unique mirror iff mirrors differ finitely on the second layer [038], or only on unique-path vertices [030]; failure means four distinct vertices outside every finite set [027].
  - Two, Radii: two test vertices per contact [041]; a three-vertex lock [035], so a wrong mirror also errs on an adjacent second-layer vertex [039].
  - Price: a tag works iff injective [032]; a finite tag helps iff none is needed [033].
  - Ratio, Narrow, Three: one pattern per port d pins the base star [036]; failure iff a pair map passes mirror equations and is wrong [031][040].
- **In Lean:** one import chain from Obelisk and Minimum.
- **Result carried:** second_involution/README.md. Same.
- **Programs show more:** Three.lean `search_iff` gives a second countermodel test: a pair map that passes the mirror equations and is wrong at a single pair (a,c). The README states the pattern version (`ratio_search`), not this one. It only links the file as "One end". `locks_contact` and the second-layer criterion (`sphere_criterion`) are not stated there either.
- **Open:** no file shows that a second mirror exists or cannot.

## universal_graph
- **What the programs are:** 11 of the folder's files, 78 theorems.
- **What is declared:** a "represented" graph: port model, room, at least two ports, enumeration.
- **What is built:** mirrors (graph involutions fixing exactly x and its neighbours), stars, legal families of vertex subsets [046][054].
- **What is judged:** balance [042] and infinite spread of any difference [043]; an escape neighbour, using Hales–Jewett [052]; stars are exactly ports [047]; recovery iff one mirror [050]; two answers force a third [051]; no one-bit repair [053]; same answer iff same turn table [049]; legal families are identified by co-membership [044]; row criterion for tags [045]; a countable witness [048].
- **In Lean:** imports run from Obelisk, BaseChoice and HalesJewett.
- **Result carried:** universal_graph/README.md. Same for the parts read.
- **Small gap:** README says one bit "suffices and is necessary" for one pair. `one_bit` proves sufficiency; necessity follows from `exact_question` but has no separate theorem.
- **Not read:** Criterion (definition lines only), Equations (definition lines only), Resolution, Restrict, Stabilizer, Submodel.

## port_graph
- **What the programs are:** 7 files, 29 theorems.
- **What is declared:** the commutation graph; the rational projective line.
- **What is built:** the two-mark triple test and the fan of an agreeing pair.
- **What is judged:** fans are exactly ports [059]; an isomorphism keeps agreement iff it lifts uniquely to ports [058]; a cofinite action is forced [055]; no rational descent chain [056], using J(Y) = (J(Z)−2)² [061]; every rival model keeps agreement [060]; extra information needed is zero [057].
- **In Lean:** imports Rational, Rigidity, Reconstruct, PriorOrder, Concrete (not on list).
- **Result carried:** port_graph/README.md, Rival Exclusion and Fibre. Same.
- **Not read:** Coordinates, Diagonal, Osculation, Rational, Reconstruct, Rigidity, Separation.

## port_choice
- **What the programs are:** Probe.lean (7 theorems), Choices.lean (7).
- **What is judged:** commuting with the exchange on a,b means sending a to b [066]; unique agreement = contact without a common commuting third [067] = indivisible agreement [071]. Two different rules, unique agreement and mere contact, both pass the stress tests [070].
- **In Lean:** Probe imports Obelisk, PriorContacts; Choices imports Probe, Concrete.
- **Result carried:** port_choice/README.md, "Verdict — refuted". Same.
- **Not read:** Examples, Order, Signal.

## port_pairs
- **What the programs are:** Probe.lean, Concrete.lean, Line.lean (36 theorems).
- **What is judged:** an exchange-invariant port comparison has constant rows [068], so it cannot pass restoration [069]. Harmonic partners are unique [073][074]; the rational table satisfies the port axiom [072]. Exchange pairs satisfy closure and restoration.
- **In Lean:** imports Obelisk.Readings.PortAxiom, the v6 SymplecticPopulation file, Models, Unbounded.
- **Result carried:** port_pairs/README.md, Port Obstruction and Rational Line. Same.
- **Not read:** Sharp.lean, which holds the headline theorem, and the other files.

## port_restore, port_three, restoration_necessity
- **What the programs are:** three Probe.lean files (10 theorems).
- **What is judged:** H(a,b,x)=x on two points satisfies the port axiom [062]. The two-point inequality relation fails restoration [065]. With three ports, "the exchange moves something" is not closed [064].
- **In Lean:** each imports Obelisk. port_restore repeats restoration_necessity and adds the port model.
- **Result carried:** no report in these folders. port_pairs/README.md refers to the port_three failure.
- **Caution:** `port_with_failed_restoration` [063] only places two unrelated facts side by side. The failing relation is not built from the port model, and that model has two ports. It does not show a port model whose own comparison fails restoration.
