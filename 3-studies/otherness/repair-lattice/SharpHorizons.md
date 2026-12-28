# Sharp horizons for strict handoff

[Proof audit](sharp.log) · [Replay](replay-sharp.sh) · [Previous bounds](Certification.md)

**Proved as written for the guarded machine and prefix promise below.** Every reusable machine has saturated by write 5 for the next menu and by write 7 for the menu together with the contact trace. Both uniform bounds are sharp. A joint repair that uses the fewest possible symbols forces the marked quaternion action from write 5 onward. With two separate starts, write 3 suffices.

## What the experiment supplies

* A guarded 16-state `Return.Machine` on two four-valued coordinates. Its three moves are bijections covering the three nonzero visible XOR translations. The repeat, persistence and pairwise order guards in `ExchangeSelectors.lean` are retained. Regularity means a bijection intertwining the three named moves with the marked left action of Q₈ × C₂ (`Machine.Regular`).
* A fixed preparation x and first mixed result s for each experiment. The first result counts as write 1. Every further result must differ from its predecessor. The menu contains the two allowed next results. The contact trace starts at zero and flips on each transition between distinct nonzero visible values.
* The complete current endpoint is already stored. The cost is the number of possible extra symbols. Each endpoint may assign its own meanings to those symbols. One symbol requires zero extra bits. A decoder answers on **every** nonempty legal prefix of length at most n, including at n. A single clock-free update must work on all extensions within the promise. The design can depend on n. No current length or end signal is transmitted.
* For the finite horizons, `Privilege.Reuse m x` means the endpoints of two arbitrary words at x determine the endpoint of their concatenation. The online decoder and its update are conclusions to prove. For the infinite-horizon result we can drop the concatenation assumption.

## Exact minimum, in symbols

| Reading | Machine or first role | 1 | 2 | 3 | 4 | 5 | 6 | 7 and later | First saturation |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Either | Regular, any start | 1 | 1 | 1 | 2 | 3 | 3 | 3 | 5 |
| Menu | Nonregular A | 1 | 1 | 2 | 2 | 3 | 3 | 3 | 5 |
| Menu | Nonregular B | 1 | 1 | 2 | 3 | 3 | 3 | 3 | 4 |
| Menu | Nonregular C | 1 | 1 | 1 | 2 | 3 | 3 | 3 | 5 |
| Joint | Nonregular A | 1 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| Joint | Nonregular B | 1 | 1 | 2 | 3 | 5 | 6 | 6 | 6 |
| Joint | Nonregular C | 1 | 1 | 1 | 2 | 5 | 5 | 6 | 7 |

Saturation means that **every** finite alphabet has the same feasibility verdict as under unlimited play. The earlier sufficient bounds 33 and 36 can therefore be replaced by 5 and 7. A plateau alone can mislead. For C the joint cost stays at five through writes 5 and 6, then reaches six at 7. The first six-symbol example occurs at 6 for B. Uniform saturation needs 7.

The roles are intrinsic. A is the one move distinguishable from both orders of the other two in the direct-versus-composed trial. Write products as functions, rightmost first. Orient B and C so that AC = B and BA = C. The menu costs at horizons 3 and 4 alone identify A, B and C by the pairs (2,2), (2,3) and (1,2). The starting endpoint has no effect on the costs.

## What forces regularity

1. **One fixed first result.** The regular curve is the global minimum at each positive horizon for both readings. For the joint reading, attaining this minimum forces regularity uniformly exactly when n ≥ 5. A fixed three-symbol budget gives the same threshold. A two-bit register can encode four symbols. It first forces regularity at 6, since A fits four at 5. Minimizing the menu alone never forces regularity uniformly. C matches the regular menu cost at every horizon.
2. **Two different first results, tested separately.** At horizon 3 the endpoint alone suffices in both experiments exactly for a regular machine. This holds for any distinct pair, even just querying menus. Among nonregular machines only C can pass once. At 1 and 2 all pass. For joint readings the pair of optimal costs forces regularity at every horizon from 3 onward. For menus it does so only at 3. At 4, A and C can both tie again at two symbols, and at 5 all tie. Each test can use its own decoder. This does not presume a common decoder across experiments.
3. **Unlimited play, all guarded machines.** For any fixed x and s, joint feasibility with c symbols is equivalent to (regular and c ≥ 3) or c ≥ 6. Thus even a working five-symbol joint repair implies regularity and endpoint composition at every preparation. Menu-only play costs three universally. This extension uses no prior endpoint-composition hypothesis. The finite-horizon classification retains it.

## Proof route and witnesses

* [NormalHandoff](NormalHandoff.lean) derives the orientation and the action on four Boolean coordinates. For U = A² and V = B² the four points y, Uy, Vy, UVy exhaust the visible fibre. The possible square laws are U² = V² = 1, U² = V with V² = 1, or V² = U with U² = 1. `Chart.exact` preserves and reflects equality of word endpoints. [WitnessMachines](WitnessMachines.lean) realizes all three laws and checks their guards, reuse and nonregularity.
* [HandoffWidths](HandoffWidths.lean) proves completeness of the prefix enumeration and of the answer sets at each endpoint. `census` checks every shape, first role, target and horizon through 7 by kernel reduction. On a common endpoint the contact comparison agrees with comparison of length parity by `Handoff.hitFibre`.
* [SharpRepair](SharpRepair.lean) transfers both bounds. The largest number of different answers at one endpoint is necessary by fibre recovery. Numbering those answers locally attains it. `implement` shows why a promised extension has a well-defined update even if a terminal prefix shares its code. This existence proof uses choice of representatives. `Chart.cost` and `regularCost` give the budget equivalences for every positive n. Restriction and the unlimited decoders settle all longer horizons.
* [Rigidity](Rigidity.lean) proves `rigidity`, `allSix`, `unrestricted` and `forcesReuse`. Even alternating returns can change the last letter to any desired label while preserving endpoint and trace. They allow simulation of arbitrary suffixes. If trace descends to the endpoint, opposite-parity suffixes are separated. One-versus-two separation yields orbit coverage. Square-versus-triangle separation at every point yields the marked action. Otherwise opposite traces collide and each supports all three last labels, giving six distinct required answers at one endpoint.
* [Saturation](Saturation.lean) proves `exhaustive`, `uniformSharp`, `best`, `minimumThreshold`, `threeThreshold`, `bitThreshold`, `menuNever` and `menuUnlimited`. [Atlas](Atlas.lean) proves `Chart.uniqueRoles`, `pairThreshold` and `twoStarts` and certifies the transition and cost data via `link` and `display`.

For the first nonregular example with preparation (0,0) and start C, six histories all end at (0,0). Words here are chronological. Lean lists them newest first.

| Allowed next | Trace 0 | Trace 1 |
|---|---|---|
| B, C | CBACBA | CABCACA |
| A, C | CABCAB | CABABAB |
| A, B | CABABC | CBCAC |

These particular words are a replay from the certified transitions. The general proof quantifies over machines and preparations independently of the display.

## Reproduce

Run `./replay-sharp.sh` from this directory. The script checks frozen hashes, compiles the nine modules serially with Lean 4.36.0 and `-j1 -DwarningAsError=true`, and compares both predecessor audits. Its [full receipt](sharp.log) covers 75 new theorems and 47 prior theorems, plus nine checks of the Obelisk recovery theorem, for 131 reports. The only allowed axioms are propext, Classical.choice and Quot.sound.

Run `node check-horizons.cjs` for a separate offline check of the example selection logic and its witnesses. This compares all 192 entries with Atlas and checks 168 selections and 420 displayed paths using a minimal DOM harness. The examples use preparation (0,0) and regular start A. This test covers data and interaction logic. Browser layout is outside the kernel audit.
