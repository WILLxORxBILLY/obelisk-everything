# OB-ROUT-2 cards: the Lean files of 3-studies/computation/odd-routing

All 49 files are Lean. The list holds no .obl program, so no form of the language appears and nothing here uses its words. Nothing was run. Every status is the file's own. In all 49 files the word counts are: `sorry` 0, `axiom` 0, `native_decide` 0. Many finite facts are closed by `decide +kernel`. The one study is split below by subfolder, because each has its own report. Evidence ids are OB-ROUT-2-nnn.

## 3-studies/computation/odd-routing (root: Witness.lean)
- **What the programs are:** one Lean file. It imports `Arbitrary`, which imports `Persistent` (both outside the list).
- **What is declared:** visible labels 0..3. Three registers, each a label and a slot mod 4. A write is (operation, control letter).
- **What is built:** 83 blocks `b0`..`b82` joined in order into `program`. 82 blocks have 80 writes and one has 14, so 6,574 writes. Control letters are only 1, 2, 3.
- **What is judged:** 16 case theorems and `cert`: for all 64 visible triples with slots zero, the program maps (a,b,c) to (rot a, b, c). [001, 002]
- **In Lean:** 17 theorems, `decide +kernel`.
- **Report:** `Arbitrary.md` says "6,574 positive writes implementing the cycle ... restoring both scratch registers and preserving all three initial slots. The proof checks all 64 visible triples". Witness states less: slots zero only. The extension to any slots is in `Arbitrary.lean` (`Witness.pass`) and `Finish.lean`, which I looked at for context.
- **Beyond the report:** nothing.
- **Not read:** the operation lists were read run-length encoded by my script (lossless), not as raw text.

## 3-studies/computation/odd-routing/birth
- **What the programs are:** 8 files: Cell, Local, Move, Opening, Origin, Probe, Relay, Transfer. Chain: Opening, Move, Origin, Local, and Opening, Transfer, Relay.
- **What is declared:** four registers in two fields, a fifth receiver, 8 wires, an abstract register law.
- **What is built:** a nine-write preparation, a six-write "march", an eight-write visit, a 68-write send.
- **What is judged:** 36 theorems. Exactly one vacancy after nine writes, reversible [009, 010]. The two-write exchange [007] and the march that moves the vacancy [008]. One visit, and the send that changes the receiver and is reversed [013-016]. The latest-born site cannot be read from the endpoint; two bits repair it [011]. A guarded rule reaches a vacancy [005]. Every anonymous pattern rule with progress has a full-board loop [006]. Probe prints 32 axiom reports [012].
- **In Lean:** imports `Obelisk`, `Separate` (vacancy), `Blind` (local-return).
- **Report:** `README.md`: "A newly formed participant can make its source vacant by interacting back with it." The programs state the same (`birthTest`, `transport`). Nine being minimal and periods four and eight are Python claims, not in Lean.
- **Beyond the report:** `Cell.lean` is byte-equal to `local-return/Cell.lean`: a 16-write, occupancy-driven four-port cycle [003, 004]. No birth file imports it and Probe does not audit it. In `obstruction`, the anonymity of a rule is built into its type (five patterns), not derived.

## 3-studies/computation/odd-routing/capacity
- **What the programs are:** 9 files: Probe, Profile, Wiring, Cycles, Ring, Assembly, Example, Loan, Audit.
- **What is declared:** a board over any site set with two sides; finite board and at least three sites per side where needed; six-site example.
- **What is built:** single-write walks, one-snapshot batches, wiring plans with at most one writer per site.
- **What is judged:** 54 theorems. Return is possible exactly when the end board stays live and has not newly collapsed to one label [025]. A pair of walks and commands underlies it [017, 023, 024]. Returning a distinct opening pair is as good as returning everything [022]. Acyclic wiring, uniform inverse and decodability are equivalent [018, 027]. A ring: any two writes are safe, all three are not [020, 026]. Two starts share one endpoint; one bit repairs it [021]. Helper label decides return [019]. Audit prints 55 axioms reports.
- **In Lean:** imports `Obelisk`, `Separate`.
- **Report:** `README.md`: "that condition also suffices for restoring every register". Same as `exactReturn`, which also needs a history from a live start, a finite board and three sites per side. The report says so.
- **Beyond the report:** none found.
- **Not read:** none.

## 3-studies/computation/odd-routing/vacancy (Separate.lean)
- **What the programs are:** one file; `capacity/Separate.lean` is byte-equal.
- **What is declared:** 20 sites in mirror pairs, 35 guarded rules, a register law with a flat and a persistent instance.
- **What is built:** the action menu from occupancy only, a 16-write and a 20-write script.
- **What is judged:** 9 theorems. Every rule reads at most six sites [028]. Two mirrored openings, then a two-way choice [029]. Both branches run with exactly one enabled rule to a halt [030].
- **In Lean:** imports `Obelisk`.
- **Report:** `README.md`: "gives 35 rules and their reflections". Same. The totals 19 and 23 writes match 3 opening writes plus 16 or 20. Return of 17 sites is in `Join.lean`, not on this list.

## 3-studies/computation/odd-routing/classical
- **What the programs are:** 6 files: Global, Proper, Bits, Marginals, Direct, Probe. Global imports `Conflict` (dispensable).
- **What is declared:** "reductions" (maps commuting with every command) of a 64-state machine.
- **What is judged:** 30 theorems. Any family of reductions has a joint value. Two named reductions together are lossless [034]. No single proper reduction gives the parity [032]; even and odd preparations pair up for every word [037]. Two bits are each exact in one view [031]. A repair of the parity needs two values (`needTwo`). Parity-balanced weights score at most 3/4 [035]. Direct and Probe print 33 axiom reports each [033, 036].
- **In Lean:** imports `Obelisk`, `ObeliskV6` return bridges.
- **Report:** `README.md`: "The classical simulation is exact." The programs state the same for deterministic reductions.
- **Beyond the report, or less:** the README says the matching "persists also for adaptive commands ... by induction". Lean states it only for fixed words. The counts of 27 and 6 partitions are computational.

## 3-studies/computation/odd-routing/common
- **What the programs are:** 9 files: Common, Universal, Pairs, Independent, Result, Forced, Boundary, Direct, Probe.
- **What is declared:** three commands, any state set, a visible label that each command XORs. "Strong" adds the persistence tests [039].
- **What is built:** the 16-state quaternion machine Q, rivals, a 432-state machine.
- **What is judged:** 52 theorems. A quantity on histories is common to all strong machines exactly when it depends on visible XOR only, from the start, from all starts, and with the source banks shown [038, 047, 049]. The pair criterion without a state bound [045]. Four words always differ [041]. The rival passes the tests [043] yet four words act on it as identity [044]; parity, sign and change are then lost [042]. Four supplement values are needed [048]. Direct and Probe print 55 axiom reports each [040, 046].
- **Report:** `README.md`: "The strongest common answer about an arbitrary history is the XOR of its active commands." Same. "At least 16 states are required" is prose: Lean gives the four-way split at each state, not the count.
- **Beyond the report:** none found.

## 3-studies/computation/odd-routing/compatibility
- **What the programs are:** 8 files: Closed, PathCert, Solve, Residue, Inversion, Launch, Physical, Probe.
- **What is declared:** triples of histories in Q8 x C2 with distinct nonzero visible labels; three redistribution moves.
- **What is built:** a 384-row table giving each triple a rank and a move (PathCert).
- **What is judged:** 36 theorems. The moves keep domain and total [050]. Descent for every triple [054]. Invariant exchange-odd rules are fixed by two base values, four rules, two bits [058, 059]. Unit calibration leaves two [057]; one more yes fixes the signed product [051]. Returning seed i in eight writes is equivalent to being rule i [052]; the side is one needed bit [053]. A rival fails only invariance [055].
- **In Lean:** imports `Outside` (succession).
- **Report:** `README.md`: "two rules remain. The two rules return opposite initial vacancies." Same. "Accept exact matches" enters Lean only as p(base false) = true; the general claim follows through invariance.
- **Beyond the report:** `Probe.lean` also holds a theorem `sector` (two toggles, one extra bit needed) [056]; the README only alludes to the extra central coordinate.
- **Not read:** none.

## 3-studies/computation/odd-routing/dispensable
- **What the programs are:** 7 files: Rings, Cycle, Irreducible, Readout, Conflict, Direct, Probe. `Silent.lean` (not listed) sits between Irreducible and Readout; I read it for context.
- **What is declared:** machines with 4 x 2^(k+3) states; an enlarged Q machine with a hidden counter.
- **What is built:** an edge-dependent slot step; the five-write word ACBAA.
- **What is judged:** 40 theorems. Ring machines pass all tests [061, 068, 069] and admit no state merger keeping labels and AA [063, 064]. Q-reading protocols cannot merge boards that differ in the hidden counter [067]; an exact supplement must separate all values [066]. Two valid reductions have no common further one [060]. Direct and Probe print 52 axiom reports each [062, 065].
- **Report:** `README.md`: "noMerger and historyBound prove this for all k". Same.
- **Beyond the report:** none found.
