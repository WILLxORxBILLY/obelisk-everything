# Report on pack E-studies-009

## What this pack is

It holds working studies from `3-studies/exchange-and-witnesses/`. All text is AI-written. Dates are mostly "n/a". The clock-free README says December 12, 2026. The `earlier` zips are dated 2026-12-11 and 2026-12-12. All dates are after Thanksgiving 2026, so none is discounted by the cut-off. The earlier zips predate the studies that build on them. All 60 claims are labelled `ai`.

The studies: clock-free, clock-lift, clock-standing, clocks, complete, compose-audit, compose-contact, composition, composition-plus-one, confluence, contact (two), cycle-reuse, descent-3e80-ports, and the earlier zips (witness observation, disagreement bridge, light-and-cell).

I read every line of the pack.

## What the algorithm is, as these studies use it

There is no single procedure. The studies work with a "comparison table": rows are preparations, columns are tests. Tests are renamed freely. Only equality inside a column and row alignment across columns are used (001, 002, 014).

The nearest procedure is the clock-free decoder. Take every group of three tests. Count which fail to identify all rows. Link tests that share two failing triples. You get one cycle, with no order or names used (002, 005). A second cycle gives the 16-test fastest schedule (007).

The "Obelisk language" appears as `.obl` circuits plus a Rust reference evaluator. They compute Boolean decisions from input, other and paid change. A Python host does the scheduling and history (037). The study says this is a finite test program, not a general execution law.

## Study by study (question, result, status, what was supplied, bearing)

**Clock-free** (001-022). Question: can order and direction be recovered with readings thrown away? Result: the cycle is recovered from failed triples. The minimum table is 33 rows, unique for n at least 16 (006). The fastest schedule is stride plus or minus 2, 16 reports (007). Status: written proofs, exact checks, Lean for the code criterion and path recovery (008, 012, 013, 015). Supplied: the 18-cell gain-nine map, aligned rows, a "fewest reports" objective (003). Bearing: order is derived from a comparison structure. Direction is not. The full grid admits a reflection (009). Seven-bin data fit two protocols running opposite ways (022). The nine-bin direction needs exact zero-probability cuts (020). No physical duration is ever given (010).

**Clock-lift and clock-standing** (023-031). Question: can one deterministic alternating clock read every active history? Result: the minimum device has 510 joint labels (025). The new direction carrying the clock is invisible to old comparisons. Once the repair probe acts, no profile-only clock survives (026). Under the stated rule there is no finite level where the repaired clock can act and still alternate (027). A conserved group record forces elementary abelian values, so integer elapsed time cannot be one (030). Status: Lean for the finite 8-bit case; the general arguments are written (028). Supplied: the permission graph, a promotion rule, F19 conjugation. Bearing: a clock is not forced. None of this makes an external schedule inevitable (029).

**Clocks (29078)** (032). A reversing bit exists exactly when the transition graph is bipartite. Two coupled rings give a clock mod gcd.

**Complete, confluence, contact** (033-035, 042-045). Results: a complete active test forces the unknown gate to a family indexed by one involution W (033). Annihilation under the bare comparison rules is refuted by a rival device (042). The contact studies say the boundary gives a candidate contact that does not make an interaction occur (044). The response budget on the cylinder is n minus 2 channels (045). Status: Lean plus exact native checks plus written proofs. Supplied in each case: ports, coherent access, a calibrated three-symbol carrier. Bearing: they show what extra wiring is needed, not that it exists.

**Composition studies** (039-041). Exact counts for panels (128 answers; 81 appears three separate times, 040). One extra direction costs a single signature reuse for a connected basis (041).

**Cycle-reuse** (046, 047). Cost of building several outputs at once is the added dimension of a closure space. A recorded withdrawal: an invariant quadratic was treated as affine (046).

**Descent-3e80-ports** (048-050). Sensors recover the relative state iff they cover every cut vertex (048). Not derived: the operation menus (049).

**Earlier zips** (051-060). Whether the quarter-turn can be located turns on independent renaming (051). The light-and-cell material is background.

## Corrections and the latest statement

- The earlier priority claim about temporal succession is withdrawn (057, 058).
- The coordinate-flip result was misread as symmetry breaking of the named exchanges. Corrected (052).
- The k_BT ln 2 figure is a lower bound for a reset, not a maximum (060). State difference to dissipation "failed as a general inference" (059).
- Cycle-reuse withdrew an affine/quadratic mistake (046).

The latest items are the studies themselves, not the zips.

## Contradictions and tensions

- The clock-free studies say order is recoverable but direction is not. The clock-lift studies say a clock is not forced. These agree. Neither supports "time" as derived.
- "Proved" in the READMEs often means a written proof with exact checks, not Lean. The evidence table in the clock-free README is honest about this.

## What I did not settle

- No spec files (F14, F19, D7), `.obl` files, Lean files or logs are in the pack. I could not check any "Lean passed" statement. Pointers to them are listed as missing.
- Bridges and histories 01 to 12 (light-and-cell zip) are literature notes, lightly claimed.
- No version label (Core, Frozen, CANON) is stated.
