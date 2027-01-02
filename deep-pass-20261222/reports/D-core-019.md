# D-core-019 report

Claim numbers below are short for D-core-019-NNN. All are labelled `ai`.

## What this pack is

Two files from the v6 repo copy. No file carries a date.

1. `archive/PROVED-archive.md`, part 6 of 6. A listing of Lean theorem statements from archived v1 and v3 code, with the axioms each uses. It has almost no prose.
2. `blueprint/src/content.tex`. The v6 blueprint chapters.

There is **no v7 document** in this pack, although the task said v6 and v7.

## What it says the algorithm is

**v6 (blueprint).** The starting point is "two fields and the boundary where they meet" (001). The core uses only plus, minus and order, with no distance, angle, measure or Hamiltonian (002). The boundary is the radial cone r = 1 - h under stated conditions (003). It is read as a fusion boundary of a SymTFT sandwich (004), with a topological interior and possibly emergent exterior dynamics (005). The direction is fusion 2-categories, then 3-categories. The open work is joining the invariants to the sandwich data (006).

The blueprint states no loop, questions, start condition or stopping rule. It states how to work: build first, check only when recording something as proved (007), and record a failed route once without holding it against the picture (008).

**Archived v1.** This is the closest thing in the pack to a running procedure. A state holds send values and store values. One step adds h times a field (021). In the one-place family, the send value moves toward an answer to "store times send" (022), and the store moves at its own rate (023). With a strong enough gain there are three rest values: zero, a middle and an upper (024). In the worked case, a start high on both coordinates settles high, and a start low on both goes to zero (025, 026). The middle acts as a threshold.

**Archived v3.** This is geometry and measurement, not a loop. Departure is r minus (1 - h) (032). A cell lies between the cone and radius 1 (033). The two arms have length equal to the departure (034). A swap exchanges r and 1 - h (035). Arms are equal only at surface slope 1 (036).

## What it adds or corrects

Nothing here says any statement was withdrawn. The folder is called "archive", but the pack does not say why.

- A step that is too large breaks order between states (029). A step bound repairs it (028).
- Flow comparison fails without a slope bound (030).
- Some v1 flow theorems assumed flows exist (031). Primed versions in the same file drop that assumption.
- Inoperative is not zero (038).
- Landing on one setpoint loses information (041). Keeping both, paired per point, loses none (042). Row and column totals also lose information (043).
- A future gap built symmetrically cannot tell a state from its mirror (045).
- One linear readout cannot detect agreement (046).

## What is proved, and what runs

The listing shows theorem statements with axioms. The blueprint marks its chapters `\leanok` and says CI checks that the named items exist (010). I did not build or run any of it.

v6 proved items are finite algebra: a non-trivial 3-cocycle on Z/3 (012), no braiding for it (013), the exchange symmetry and its Lagrangians (014), and a split of tables into totals and hidden parts (017, 018). Two points are conditional. "N sits at the exchange" rests on a cited fact (015, 016). The loop-sum invariant is the repository's own (011). Analysis modules choose a chart the invariants do not supply (019, 020). One chapter is only a dependency smoke test (009).

Nothing here is executable code. The v1 step maps are mathematical definitions with convergence theorems (027).

## Tensions

- v6 says the core is metric-free with no Hamiltonian (002). The archived v3 files freely use distances, Hilbert spaces and Hamiltonians. v6 does call analysis a chosen reading (019), so this may be layering rather than contradiction.
- I cannot tell from this pack which of v6 and the archive is meant to govern. By path, v6 is current and the v1 and v3 material is older.

## Missing and unsettled

- `OPEN.md`, the list of unbuilt joins (006), is not here.
- Many v1 and v3 modules appear only as locked definition names (049). Their content, including the v1 Core, SurfaceLoop and CandidateLawFacts definitions, is not shown.
- The v1 definitions of `answer`, `storeRate` and `AtRest` are not shown, so the step is only partly specified.
- I saw no statement about otherness, charge, the 32 words, the language, `.obl`, Frozen or v7.
- One reading of a refutation rests only on a theorem name (048).

## Reading

I read every line of the pack, 1 to 9328, in order. The pack begins at part 6 of 6, so parts 1 to 5 of the archive are outside it.
