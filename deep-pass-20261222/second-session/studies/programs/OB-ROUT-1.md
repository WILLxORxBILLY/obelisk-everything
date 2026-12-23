## 3-studies/computation/odd-routing

- **What the programs are:** No .obl files. 31 Lean files. So there is no dictionary form (`force`, `covers` as words, paid steps) to report. Root: Persistent (imports nothing). Chain: Persistent -> Arbitrary, Composition -> Reuse -> Roles -> Privilege -> Frame -> Emergence -> Retain -> During -> Autonomous, Count -> Overlap. External imports: `Obelisk`, `Obelisk.Recovery`, `ObeliskV6.Bridges.TwoBoundaryReadings`. "Recovery" below means: a decoder exists exactly when the target is constant where the reading is equal. Status is the files' own; nothing was run.
- **What is declared:** Labels V = 4 (0,A,B,C = 0..3). Table F: idle if either is idle, the common label if equal, else the third. Register H = (label, two bits), 16 states. Six write instructions on wires x,r,d,y; y read-only.
- **What is built:** Words of writes: 414 (Proof) and 1,610 (Persistent). Fixed multi-register circuits (Autonomous seven writes; Overlap seven registers, eight transfers). Two 16-state models (rival, ring) and the semidirect one.
- **What is judged:** Lean theorems only. Kernel `decide`. [001-046]
- **Counts, all 31 files:** `sorry` 0, `axiom` 0, `native_decide` 0.

## In Lean

- Persistent: 1,610-word exchanges x by y and restores all else, hidden bits too; one-sided writing cannot. [001-003]
- Proof: 414-word, visible only; one borrowed register fails; 4/5/6-bit encodings and 16/32/64 lower bounds. [004-006]
- OneWay: fixed one-sided list restoring r computes only identity. [007]
- Composition: restored circuit respecting fresh writes iff identity or 3-cycle; a history reflection is executable. [008,009]
- Arbitrary: same "only if" for any memory meeting five laws (injective f, a blank start). rival admits only identity. [010,011]
- Finish: `ring` permits the rotation (program in Witness.lean). [012]
- Reuse: for reachable memory, record product iff action recoverable. ring has none. [013]
- Positive: the semidirect model permits rotation and composes. [014]
- Roles: rival cannot relabel; a mirror swaps readings yet is not fresh. [015]
- Four: cancellative associative identities; with slot condition s,u,v squared idle, uv=s. [016]
- Slots: constraints force Klein, a=2, identity conjugation; the role exchange is not executable. [017]
- Double: compatible exchange with no rotation. [018]
- Local: direct/composed readable iff both orders differ from direct. [019]
- ForcedTest: under cancellation, repeat, order, triangle laws, one of three tests passes; a uniform verdict gives all. [020]
- Privilege: two failures give a directed order; formulas in F, XOR, equality, quantifiers cannot prefer a pair. [021,022]
- Frame: ordered equalities recover the ordered seed; the mixed result alone cannot. [023]
- Emergence: two writes recover the order; symmetric programs cannot choose a participant. [024,025]
- Retain: six-write circuit; third encounter keeps direction, loses order. [026]
- Selector: adaptive control seeing everything except x's hidden bits cannot read direction. [027]
- During: contact order selects AB or BA; parity readable iff regular (for reusable m); reversible cleanup likewise. [028,029]
- Autonomous: seven rounds return loans, append once; parity not recoverable in the asymmetric machine. [030]
- Count: non-constant length-only loan with injective reset forces regularity and period 2. [031,032]
- Overlap: seven ticks return the whole state; live pair gives parity up to repeats. [033,034]
- Identity: every tick changes a six-sample report, yet parity is lost; two-colouring criterion. [035,036]
- Participation: omitted transfer shows one round later; recording all eight still loses parity. [037]
- Matched: two schedules, same endpoint, one event lost. [038]
- LegalParity: parity through length 4 iff regular; 3 is not enough. [039,040]
- Continuation: current result through length 4 forces regular. [041]
- Availability: next-letter availability not decodable; one bit repairs that query. [042]
- DerivedContinuation: menu does not factor through record; both witnesses continue forever. [043]
- Probe: full menu through 4 impossible; matched pairs through 5 iff regular; one side's reply iff regular, sharp at 5. [044-046]

## Against the reports

- **Carried:** README.md, Permissions.md, Composition.md, Arbitrary.md, Autonomous.md, Overlap.md, Participation.md, Identity.md, During.md, Emergence.md, Privilege.md, DerivedContinuation.md, Review18.md (for Probe): the main theorems match the sentences. Sample: Review18 "if and only if the machine has the marked regular action of Q8 x C2" = `pairedIff`, under `Reuse m x`.
- **Program says less:** 153 of 256 (Permissions); 9n+3, 12 writes (During); 39 attempted writes (Overlap); table censuses (Local, Arbitrary) are Python; the Q8 x C2 identification in Arbitrary.md and Roles.md is written, and those reports say so. The classification used by During/Probe comes from v7 imports, not these files.
- **Program says more:** Selector.lean is named by none of this folder's Markdown files. `NextMenu.unknownStart` (unknown starting order: reply fails at length one) is not named either.
- **Contradictions:** none found.
- **Not read:** Witness.lean (not on the list; only head and declaration lines seen; the 6,574 count not checked), logs, Python, .word files, subfolders.
