# Directed 4-cycle: 14 AND gates, and the 4-AND block is minimal

The scalar cost satisfies \(9 \le J_1(\mathrm{HC}_4) \le 14\). The new upper bound is a XOR-AND circuit checked on all 4,096 inputs and kernel-checked in Lean. The matching lower bound is still the old mod-8 rank obstruction at 8 gates. The gap 9 through 13 is open.

## Four questions

**What is forced.** Every XOR-AND circuit for the parity of the six directed 4-cycles uses at least 9 AND gates (`Nine.Target.noEight`, already kernel-checked). At most 14 suffice. The identity \(abx + bcy + caz\) is computed by 4 AND gates (`HC4Fourteen.tri4`), and a SAT search excludes every 3-AND circuit for that 6-variable function. So each triangular block, taken on its own inputs, costs exactly 4.

**What is supplied.** The circuit splits the six monomials into the two cyclic triangles on vertices \(\{1,2,3\}\):

- six degree-2 products of an arc out of 0 with an arc into 0,
- one 4-AND block on \((x_{12}, x_{23}, x_{31})\) and the first three products,
- one 4-AND block on \((x_{13}, x_{32}, x_{21})\) and the other three products.

No input was found where this circuit disagrees with \(\mathrm{HC}_4\). The native boolean check of one block returns the zero difference on all 64 inputs (sha256 `e96965b3259fc296d5ac29a0a65653c49594132489a8baf4262bff88ef8c48fd`, replayed with `expected`). Dropping the "no shared wire between the two blocks" reading is not yet a collision: the 9-variable sum of two blocks that share \((x,y,z)\), asked at 7 AND gates, returned neither a model nor an unsatisfiable proof in 300 seconds.

**Exact minimum repair of the old 15-gate upper bound.** One AND is saved, and 14 is attained. A further saving to 13 is not attained and not ruled out. Modulo 8 on \(W/8\) still does not rule out 9 gates (two explicit 9-gate circuits in the seed match that test and fail mod 16). So the minimum repair of the lower bound, if the true cost is above 9, is still unknown.

**Next irreducible reduction.** Either build \(\mathrm{HC}_4\) in 13 AND gates by letting one gate serve both triangles, or prove that every `Dag 12 13` fails the mod-16 layer equation. The 6+4+4 split cannot be the witness for 13: each 4 is already optimal for its own polynomial.

## Claims

| Claim | Status |
|---|---|
| \(J_1(\mathrm{HC}_4) \le 14\) | proved |
| The block \(abx+bcy+caz\) equals the displayed 4-AND formula | proved |
| That block is not a 3-AND circuit | numerical evidence (SAT, rechecked: 3 unsat, 4 sat) |
| No three linear forms have square-free cubic part equal to the block | numerical evidence (0 hits in \(2^{18}\)) |
| If none of the three forms contains \(x\), the cubic is not the block | proved |
| Two blocks sharing \((x,y,z)\) in 7 AND gates | not decided (300s timeout) |
| \(J_1(\mathrm{HC}_5) \ge 16\) unconditional | not proved here |

## Lean

`bin/lean1 lanes/hcfour/HC4Fourteen.lean` exited 0. Axioms of `hc4_in_14_ands`: `propext`, `Classical.choice`, `Quot.sound`. The file imports `ObeliskV6.Analysis.Complexity.HC4Nine` and uses that development's `Dag`, `hc4`, and `bit`. The witness is the explicit `hc4Dag14`, not an empty hypothesis.

`bin/lean1 lanes/hcfour/step-01-fourteen/TriCubic.lean` exited 0. `no_x_is_false` and `abx_is_not_tri` depend only on `propext`. `support_on_ab`, `support_inhabited`, `wt3_coordinates_agree`, and `parallel_columns` depend on no axioms. `support_inhabited` is the concrete wedge of \(a\) with \(b\), so the support lemma is not an empty implication. There is no `sorry`, `admit`, or `native_decide`.

## Why a 2-AND circuit cannot compute the block

A 2-AND XOR-AND circuit has cubic part equal to the square-free part of a product of three linear forms: the first gate is quadratic, and the second gate multiplies that quadratic by one linear form. The exhaustive scan finds no such product equal to \(abx+bcy+caz\). The weight-0 case of that scan (no factor contains \(x\)) is the Lean theorem `no_x_is_false`, because the monomial \(abx\) asks some factor for the variable \(x\).

## HC5

`HC5.joined` in the seed still takes the directional polar-rank histogram as a hypothesis. `HC5WalshCert.lean` and `HC5Test.lean` multiply packed intermediate lists. They were not compiled in this session, and a successful multiplication of those lists would not by itself discharge `joined`. The unconditional HC5 bound remains open.

## Cross-lane

The same 2-adic Walsh reading that collapses a high-power modulus in the p-vs-np lane (Route B, closed there) is why mod 8 on \(W/8\) does not raise the HC4 lower bound past 9, while mod 16 still might. The join is the modulus, not a shared theorem.

## Checks

- `hc4_14.py`: 4096/4096, sha256 `94b138c35b62cc863db89634bfe875eda198bdc8de9a7b523891a55dce6638b7`.
- `step-01-fourteen/tri_mc.py`: degree 3, minimum 4, SAT exclusion at 3, boundary rechecked.
- `step-01-fourteen/no_three_linears.py`: hits 0; the control product \(a\cdot b\cdot x\) is not the full cubic.
- `step-01-fourteen/tri4_boolean.py`: native `obelisk-core` boolean difference is false on 64/64; receipt replayed.
- Canon and closed-route queries for this HC4 statement returned no matching closed route.
