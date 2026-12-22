# Verification and scope

[Main proof](Report.md) · [Link and Wilson results](Wilson.md) · [Interactive replay](explorer.html) · [Full run log](verified.log)

From this folder run `bash verify.sh`. The script uses the pre-existing read-only Lean cache, Python, Node, obelisk-core and obelisk-local. It rebuilds the standalone HTML without opening a browser. The optional preview scripts use a fresh temporary Chrome profile and mock keychain. All study code and outputs are local. Zero Lake builds.

## Provenance

The experiment starts at [CANON](/Users/will/Developer/obelisk-v7/CANON.md), [Primitives](/Users/will/Developer/obelisk-v7/core/Obelisk/Primitives.lean), [Recovery](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean), [WilsonLift](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/WilsonLift.lean), [WilsonChoice](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/WilsonChoice.lean) and the crossing sources linked in the proofs. See [topic queries and native schemas](audit), [earlier fixtures and outputs](audit/old), and [17 checked prior requests](audit/replay.log). These are targeted replays of the nearest studies. The present analysis makes no claim of exhaustive coverage of all sessions or all Obelisk experiments.

The earlier signed closure calculation varied suffixes on a fixed strand set. The [encounter study](../encounter-01a2915b/Report.md) distinguished open and closed labelled phases. The present experiment adds marked deletion, a specified parity correction, and finally an operator representation that sees a third commutator. Each observation regime has its own lower bound. The selected sharp-port loops in the [earlier fixture](audit/old/port_loops.py) involve branch selection. The signed permutation gates here are a separate deterministic construction. Likewise the split extension in the frozen source has a different multiplication from the extensions considered here.

## What was checked

* [Lean file](proof/Probe.lean) and [kernel output](proof/log). Marked.law, lift, isA, blocked, decoded and collision use the official multiplication, action, exchange obstruction and recovery theorem. Marked.borromean and em test the actual four-state and linking functions. NextBit checks restriction, cocycle law and witness faces. Relative.survives and Relative.removed prove failure and success for the pulled-back common cocycle test at 32 and 64. All dependencies are printed. No custom axioms, native decisions or holes.
* [Exact finite group](native/branch.py) checks 64×64×64 associative triples, translations, projection, primitives, reachability and all generator transitions. [Independent power series](native/crosscheck.py) checks all four generator transitions at every chosen representative and recomputes the exhibit. [Wilson calculations](native/wilson.py) exhaust the independent character pairs through n=5. The n=6,7 counts are constructions. All 128 pure three-strand records are checked against actual braids, and each allowed character pair is checked on right generator steps.
* [Clifford and R4 evaluator](native/model.py), [smoothing](native/smoothing.py), [cycle families](native/cycle.py) and [seeded mixed words](native/randomtest.py). The independent bracket evaluator works in the exact ring ℤ[A]/(A⁸+1). It checks all 3,175 words through lengths 7,5,4 on 2,3,4 strands respectively, plus the nonempty raw and adjusted sublinks of the 16 four-cycle challenge cases and all catalogue examples. The mixed battery checks factorization and degree for 350 words across 2–8 strands. Cycles of length 4–9 are enumerated on every mask. Exhaustive R4 coloring checks cover the displayed catalogue's raw sublinks.
* [Visualization builder](native/generate.py) precomputes all 64 operator states and the nine link examples. [Browser-independent tests](test.cjs) sweep preset prefixes and raw and adjusted masks. The screenshots are [operator](preview.png) and [links](cycle.png). The matrix and signs are exact. The projection uses floating-point display coordinates only.

The group-order universal lower bound, all-size link and character proofs, dimension bound and experimental interpretation are written deductions. The code checks finite identities and instances. No claim of literature priority, measured hardware performance, physical emergence of the added register, or unmarked topological invariance of that register is made.

## Native Obelisk results

Each link goes to the returned checked receipt. Sibling files store the input, challenge with expected digest, and first output. [Launcher](native/launch.py) requests the expected SHA-256 on every rerun. [File digest pins](expected.sha256) independently guard the six checked result files.

| Request | Given record and recovery target | Exact minimum in offered probes |
|---|---|---|
| [extension](native/extension.receipt.json) | E to 32-state coordinates | 1 of s,u,t, two solutions |
| [tower](native/tower.receipt.json) | E to (t,v) on 64 states | 2 of s,u,t,v, two solutions |
| [force](native/force.receipt.json) | Constant record to validity of a correction among 16 candidates | 4 of 5 constraints, three panels |
| [cycle](native/cycle.receipt.json) | All proper raw signs to full four-cycle sign | all 4 adjusted triples |
| [wilson3](native/wilson3.receipt.json) | Constant record to full 128 states | 4 charge probes, unique panel, [second engine](native/wilson3.local-output.json) |
| [wilson4](native/wilson4.receipt.json) | Fixed p=0 and final triple=0, 512 states | 9 charge probes on that slice |

The full four-strand fixed-p fibre has 1,024 states. Its ten-probe minimum is by rank and construction. It was not presented to the native engine as a 512-row instance. The last result checks a restricted subspace. The finite minimum for t,v is separate from the universal group-order proof. The latter explains why a different multiplication on just 32 states cannot accomplish both tasks.

The final [universal charge check](native/chargecheck.py) enumerates all 512 triples in the target semidirect product, checks the central commutator conclusion and verifies both nested words, the product control and all three inverses. This added check was run [separately](chargecheck.log) after the combined log and is included in future runs of verify.sh.
