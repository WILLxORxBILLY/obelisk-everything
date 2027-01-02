# The bill's two open comparings, both within the factor 1 (Turok, result BZ)

Step 276 (Maldacena, `bill-frontier/`, `checks/BillFrontierCircuits.json`) left two of its 120 comparings without a circuit:
(2762, 14), degree 7, and (2761, 25), degree 6, both with 7 answers and 9 turns. Both now have one within the turns:

| Comparing | Turns | Products | Cut |
|---|---|---|---|
| (2762, 14) | 9 | **8** | answer hyperplane 121 = the half B(x, 95) = 0 of its leaf turn T(x, 95); there the reading is a rank-2 quadratic (1 product); D takes 6 |
| (2761, 25) | 9 | **9** | hyperplane 109 (f0 takes 4), direction a = 24 (D takes 4) |

A cut: f = f0 XOR l * D, with f0 = f on {l = 0} and D = f(y) + f(y + a) there; products(f) <= 1 + products(f0) + products(D).

## Check (no solver)
- `python3 verify_bill.py c14_circuit8.json c25_circuit9.json`: rebuilds each reading from the two stored trees, projects it onto
  the answers as `find_circuits.make` does, matches the stored truth table, runs the circuit on every input (`verify.log`).
- `python3 cut_check.py`: the leaf-turn cut of (2762, 14), exactly (`cut_check.log`).
- `python3 gen25.py` writes `../obl/Common_23_Bill.obl` here as `Common_23_Bill.obl` (256 cases, 7 judgments); `run_obl.py`,
  `flips_sig.py` (exhaustive single-flip test), `obl.log`, `flips.log`. `SHA256SUMS` gives the .obl with its `../obl` path.

## How the circuits were found (needs python-sat; not part of the check)
`mclib.py` (XOR-AND search, multi-output), `one.py`, `cuts_all.py` (all 8,128 cuts with degrees), `assemble.py` and `assemble2.py`
(a circuit from a cut, checked on all inputs), `mcsat0.py` (whole-function search). The encoding is step 276's, plus one sound
symmetry: a gate (A + c1)(B + c2) = AB + c2 A + c1 B + c1 c2 differs from AB by affine terms that later gates and the output
absorb, so every gate input may have constant 0. The parts used: `c14_quadcuts.json`, `f014_k1.json`, `d14_k6.json`,
`f0_25_l109_k4.json`, `d25_109_a24.json`. `natural.py`: a circuit read straight off the turns (right on all 120, within the
turns on 60; not a proof route).

Not shown: the factor 1 in general.
