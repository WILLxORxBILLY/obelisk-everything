## What it is

Version 7 (v7) is the Obelisk proof library at its freeze, plus the package made to publish from it. The frozen library is on the Mac, not in the collection [005]. Here: the shipping repository (nine papers, four small Lean packages called "Palomar", a tool that hunts for empty theorems, 21 referee reports), four v7 documents (THEORY, OPEN, STATUS, the registry WALL), the guide CANON.md, and the later "wave 8 dossier". "Wave 8" is the last batch before the freeze. Ids: L02-v7-release-NNN.

## When

- 10 Dec: "emergent cone" derivation [055]. 15 Dec: v6 documents [024]. 16 Dec: v7 THEORY.md [022].
- 16 to 17 Dec: freeze, tag `v7.0-wave8-freeze`; manifest dated 17 Dec [001, 003]. Referee reports run to 06:50 [048].
- CANON.md is undated; it cites a ledger named dec17 [013].
- 18 Dec: more reports [054]. 21 to 22 Dec: wave 8 dossier [049].

## What it says

**1. What v7 added to v6.**
First three: kernel-checked by the source's account.
- The registry grew from 12,204 to 16,068 theorems [032, 033].
- The port axiom: one sentence about ports only, proved equal in strength to the exchange law. The sentence is supplied [014, 018, 034].
- The binary-and-sign compiler: a word is two rows of bits and a sign; one rule multiplies words [015].
- 110 corollaries [023]. Only C107 to C110 are new: the v6 text already ran to C106 under a stale count of 96 [024].
- CANON.md: an index of proofs and programs; four questions for every result; a concrete example before registering; three definitions for the index [010, 011, 012, 013].

**2. The complete index (C108 to C110): the price of forgetting.** It says how much is lost when a large set of readings is cut down to a small one. Three definitions give one value: (a) the least factor by which the forgetting map must be scaled up to cover every input [025]; (b) 2 to the number of forgotten yes-or-no directions [026]; (c) the number of ways one consistent choice of signs on the small set extends to the large one [027]. It is 1 exactly when nothing is forgotten. C110: an index above 1 flags a twist (anomaly) [030]. Kernel-checked by account, in v6 on 15 Dec [031]; v7 added the write-up and an entropy bound [035]. Known mathematics, read as a wiring cost [028].

**3. The nine papers:**
- parity-wyner: shared information of noisy parity. Lean but for one count [009].
- hyperbolic-quadric: a sharp line count. Lean reported; open past one range (D-core-024-023).
- binary-lcs-dimension-gap: size 64^k against 128^k. Only the lower bound registered (D-core-025-024); ceiling 256 "not established" [047].
- even-clifford-harper: sharp norm bounds. Lean; one rate by computer certificate (D-core-024-047).
- hc4-walsh: a cycle function needs 9 to 15 AND gates. Lean [007].
- monitored-quantum-memory: horizon 2d+1. Upper bound Lean, rest written (D-core-024-017).
- stabilizer-pair-shell-ceiling: ceiling 16.83%. Lean; much else written (D-core-025-038).
- c76-borromean: a twist no smaller group sees. Core Lean; sign flip by program (D-core-023-045).
- holonomy-cut: gate bounds for quaternion signs. Five errors on 17 Dec [046].

**4. Four Palomar packages, 19 statements:** parity-wyner (7), hc4-nine (4), rectangular-harper (4), two-port-visibility (4). Reported to pass build, comparator and fresh replay [004]; not outside review [006].

**5. Checks of 17 Dec.** No false theorem in three papers; eight must-fix items [042, 043]. No false registered statement; the prose says more in ten places [048]. "The cone statement is open with ten failed routes" [037]: OPEN.md lists them and one gap [040, 041].

**6. Wave 8 dossier, an editing pass.** A theorem became a conjecture [049]; a proposition a remark (D-core-026-023); one paper was split [050]; a section cut (D-core-026-019); two papers deferred [051, 052]. By its account 443 formal blocks stayed identical, 28 were opened [053].

## What it takes as given, and what it gets from that

Given: the v6 core and its recovery theorem. Added: the port sentence [018]; 77 theorems with a cited hypothesis, 4 with a conjecture, 5 with a numerical certificate [032]. Got: the exchange law, the sign rule, the index values, the papers' bounds.

## Links

Shown in a source unless marked.
- Builds on the v6 core: same documents, grown [024, 033]; and on the Codex studies of 11 to 13 Dec, gathered in [060].
- Builds on the emergent cone derivation: it starts from a harmonic quadruple, as System P in THEORY.md does [057]. My inference. It calls itself conditional [056].
- Builds on the test: referee note (D-core-024-001).
- Built on by the overnight sessions of 17 to 18 Dec ("cleared for v2") [054] and by the wave 8 dossier [053].
- Built on by the language work, which searched CANON.md term by term [059].
- Built on by outside-problem studies: the "Complete-Index Rule" [058]; the four questions, named "4-Step Obelisk Algorithm" on 21 Dec (F-outside-047-001).
- Limit on C110: in a published formula a dimension-type index cannot see the anomaly [038].

## What it says the algorithm or the method is

- Referee note, 17 Dec: "the Obelisk algorithm" is one test: is the answer the same for all cases with the same record. "The method": find a collision, then the smallest added distinction (D-core-024-001 to 006). It says what must be supplied, not that it is forced [020].
- CANON.md: "algorithm" is in the title only [010].
- "The engine": a native program, obelisk-core, outside v7, separate from Lean [016, 017].
- "Force logic": nothing.

## Open, corrected or taken back

- 17 Dec: the referee withdrew its reading that "no" answers were failures (D-core-024-004); parity-wyner claimed uniqueness, Lean had existence [039], matched by 06:50; M4 corrected in the shipped paper [044, 045].
- 21 Dec: Theorem 2.27 demoted [049]; holonomy-cut still deferred [052].
- Open: the cone statement from size 11 [040]; whether nine gates suffice [007].

## What the account lacks or has wrong about this part

- No papers, no Palomar packages, no referee findings, no wave 8 edits. The complete index appears only in step lists.
- The brief said v7 added 110 corollaries; it added four. The index was built in v6 [031].
- "Referee-cleared" [002]: after fixes, by AI referees [036].
- The ledger naming the three definitions is absent [019]; (a) to (c) is my reading of C108.

## Not read

WALL.md, OPEN.md, THEORY.md: searched only. Referee reports: one in full, six by verdict, fourteen searched. Not opened: paper bodies, Lean sources, scripts, bundles; dossier monograph and per-paper files; frontier lanes; most of `emergent cone.pdf`; `em-duality-and-boundary-memory.pdf`, `lang.pdf`, `DRAFT.md`; v7 `research/`, `archive/`, `blueprint/`.
