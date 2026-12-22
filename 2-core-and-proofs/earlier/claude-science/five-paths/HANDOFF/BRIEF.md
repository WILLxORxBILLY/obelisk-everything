# Brief: build the five breakthrough paths for Obelisk

## What Obelisk is

Obelisk is a metric-free model of the boundary between two fields. It is built as the boundary of a
SymTFT sandwich and aimed at a fusion 2-category: 3+1D non-invertible symmetry first, then a fusion
3-category.

- **The invariants side.** The invariants use plus, minus and order only. A conical boundary emerges from
  them: a point (r, θ, h), an apex A, the boundary r = 1 − h, an interior field and an exterior field,
  two setpoints per cell, and the swap of setpoints exchanging the two fields.
- **The sandwich side.** Cocycles, Lagrangian subgroups, fusion rules and non-invertible symmetry.
- **The work that moves Obelisk forward** joins the two descriptions of the one boundary.

Treat that picture as the premise and build from it. A gap is the next theorem. A route that a
counterexample actually closes is recorded once, with its witness, so nobody repeats it.

The repository at the root of this zip is the Lean 4 formalisation, a clean export of `main` at commit
`45b866c`. Before writing anything, read these in order:

- `AGENTS.md`: the house rules (where each kind of claim is recorded, the controls, the locked file).
- `README.md`: the layout. Lean sources live under `core/` (`core/Obelisk`, `core/ObeliskV6`) and
  `ObeliskV6/Analysis` (the only layer allowed Mathlib and Physlib).
- `OPEN.md`: what is next. `WALL.md`: what is proved (about 5,340 kernel-checked theorems).

## The task

`HANDOFF/SHORTLIST.md` ranks five paths. They came from a three-wave research pass over seventeen
thinkers: Finster, Mannheim, Barandes, Maudlin, Friston, Hoffman, Fields, Levin, Deacon, Bach, Chaitin,
Wolfram, Benjamin Steinberg, Woit, Freed, Schreiber and Lahav. Each path has:

- a first step written as a Lean statement;
- the modules it starts from;
- a chain of later steps;
- the exact boundaries that would close it.

The raw material behind it is in `HANDOFF/research/`: three Opus "weaves" (one per lens) and the
seventeen thinkers' throughlines as JSON.

Work in this order:

1. **Path 1: one Gram form.** Build `Bridges.PairingGram` (core Lean, no Mathlib).
   - Represent the two non-crossing pairings of four endpoints as cell configurations.
   - Compute their Gram entries by counting loops: d² on the diagonal, d off it.
   - Prove that the normalised overlap squared is 1/d², so that c = 2·(1/d²) − 1 = 2/d² − 1.
   - Join this to `ObeliskV6/Analysis/Substrate/PairingClifford.lean` (`twoChan_anticomm`,
     `twoChanC_rational_iff`).

   The idea behind it: a pairing is *both* a configuration of cells and a vector in a fusion space, and
   the map between the two is Temperley–Lieb evaluation. That is why the operational constant κ is
   cos 2θ for the angle θ between two cell configurations, with cos θ = 1/d. Once it is proved, rewrite
   the OPEN.md line "Whether a pairing is a configuration of cells or a vector of a fusion space"
   (under "Choices that are the owner's") as the theorem that says both hold.
2. **Path 2: the vacuum is the folded wall.** In the `VacuumWords` encoding, prove by `decide` three
   things about the 15 two-cell Lagrangians:
   - 6 are bosonic under q ⊕ q;
   - 4 of those are products;
   - the swap-invariant bosonic ones are exactly the graphs of `id` and of the swap.
3. **Path 3: the refinement table to the Drinfeld centre.** Start with `Bridges.RefinementTable` (four
   quadratic refinements of the commutator form on ℤ/2 × ℤ/2; D₄ versus Q₈; Gauss sums ±2).
4. **Path 4: one generator for the law of time.** Start with `helmholtz_cartan` in `Forms.Traceless`.
5. **Path 5: memory lives in non-invertible lines.** Start with `shadow_mul_of_rowMonomial`.

Go as far down this list as you can. A path that closes is a result too: record its boundary in
`OPEN.md` under "Obstructions already found", with the witness.

## The Lean in SHORTLIST.md is a sketch

The statements in SHORTLIST.md were written by research agents, not compiled. Names such as `Pairing`,
`lagrangians`, `table`, `herm` and `absSq` may not exist, or may be spelled differently in the repo.
Before writing each statement:

- find the real definitions in the starting modules;
- state the theorem in the repo's own terms;
- keep the mathematical content.

Two of SHORTLIST.md's numbers were re-checked by the integrator in exact arithmetic: the 15 / 6 / 2
Lagrangian count, and det G₃ = d⁵(d−1)⁴(d+1)⁴(d²−2). Treat every other number as a claim to prove.

Several citations are dated 2026 (arXiv numbers 25xx and 26xx). Open each source before quoting it in a
module header. Cited facts go in `ObeliskV6/Cited/` as `def … : Prop` hypotheses with the exact
reference, never as an `axiom`.

## Rules every module must meet

- **Lean version:** Lean 4.36.0 (`lean-toolchain`).
- **Axioms:** at most `propext`, `Classical.choice` and `Quot.sound`. No `sorry`, `admit`,
  `native_decide`, `unsafe` or `extern`.
- **The locked file:** do not edit `core/Obelisk/Primitives.lean`. Its SHA-256 hash is checked.
- **Layers:** core layers (`core/ObeliskV6/{Sums,Cocycles,Forms,Fusion,Tables,Cited,Bridges}`) use
  Lean core only. Mathlib and Physlib are allowed only in `ObeliskV6/Analysis`.
- **Headers:** each module's header says what it joins, lists **Proved** items by theorem name, and says
  what is not built. Look at `core/ObeliskV6/Bridges/TwoCategoryDatum.lean` for the house style.
- **Prose:** write in plain words. Do not coin labels.

## Building and checking

```bash
curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf | sh   # if elan is missing
cd core && lake build                     # core package: Obelisk + core ObeliskV6 layers, Lean core only
cd .. && lake exe cache get && lake build # root package: pulls Physlib/Mathlib for ObeliskV6.Analysis
```

For a new module:

1. Add its import to the root file (`core/Obelisk.lean` or `ObeliskV6.lean`, matching its layer).
2. Generate its guard entries:
   ```bash
   lake build <Module>
   python3 scripts/guardgen.py Guardrails/<Layer>.lean <Module>
   python3 scripts/wall.py
   ```
3. Run `bash scripts/check.sh`. It must end with `check: ALL PASSED`. It fails on any public declaration
   with no guard entry.

`tools/obelisk land` and `push` assume the owner's machine. Skip them. `AGENTS.md` still gives some
paths as `Obelisk/…` for what is now `core/Obelisk/…`.

## What to hand back

- **The work:** a git branch on top of `45b866c`, exported as a bundle (`git bundle create work.bundle
  45b866c..HEAD`) or as a patch series. One commit per module, each message saying what is proved.
- **`HANDOFF/REPORT.md`:**
  - for each path: what was proved, with theorem names;
  - which statements in SHORTLIST.md were wrong or needed changing, and why;
  - any closed route, with its witness;
  - the next step.
