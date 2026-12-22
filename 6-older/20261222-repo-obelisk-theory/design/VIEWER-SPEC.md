# Obelisk 3D workbench

## Purpose and placement

A browser interface for inspecting Obelisk configurations, declared scenario dynamics,
window readings and exports. It is Obelisk software, not Canonicle product software,
a new theory carrier, or an empirical result.

The maintained application lives at `oversight/obelisk/package/viewer/`.
The existing Python package remains at `package/src/obelisk/`; its distribution,
CLI and dependency requirements are unchanged. The viewer has its own npm lockfile.
Design belongs here; import and verification receipts belong in
`oversight/records/obelisk/viewer/`. Real datasets remain in the library, and
scientific protocols/runs remain in the shared experiments tree. Do not import the
ZIP's raw dialogue/source archive into the public browser bundle.

This follows the grouping-by-kind decision in #hermes (Will
1561122414270877767, with preceding proposal 1561115338186297375), rather than
creating another experiments or records folder under Obelisk.

## Governing context

- Latest founder approval governs each claim; the claims register locates carriers.
- Supplied artifact: `Obelisk 3D Model.zip`, Claude Design project
  `94503db7-07d3-41f7-b2d5-655e5ea6afe3`. Its handoff and transcript note are
  assistant-authored summaries, not an independent theory approval.
- #obelisk-theory: Will 1561077026482290700 identifies inadequate residual effects;
  1561079288944398447 distinguishes state from position;
  1561093403909820429 says configuration and trace do not exhaust state;
  1561143982019444737 selects option A in the preceding proposal: state defined
  by its predictive role, with configuration and trace as parts, not an exhaustive list.
- The same thread leaves open whether trace affects the drawn space/residual or
  only future configurations. This implementation must not choose that answer.
- Earlier synthetic scenarios remain illustrations. The imported dynamics are
  neither fitted to evidence nor tests of H1. A built-in asymptote does not prove H1.

## Implement now: imported foundation

1. Preserve the original archive and per-member hashes without altering it.
2. Retain all 14 visible scenarios and visible branches. Do not restore removed
   scenarios (including Florence), infer A, or change placement rules silently.
3. Package with Vite and pinned Three.js 0.184.0; use local bundled modules rather
   than a production CDN. TypeScript describes the versioned saved-view contract;
   the imported engine stays JavaScript until covered extractions justify conversion.
4. Separate page, styles, stage shell, engine and workbench controls. No framework
   migration, database, hosted API, telemetry or authentication is required.
5. Keep the 3D scene free of text labels. Provide a side-panel expression inspector,
   independent visibility controls, visible timeline, and versioned save/load of
   built-in scenario, branch, window and layer settings. Saved views are NOT arbitrary
   data imports or complete dynamical-state checkpoints.
6. Keep all numeric reads explicitly illustrative while A remains `A_[Will fixes]`.
   Do not mistake that display placeholder for an empirical invocation fixed by Will.
7. Preserve absent/inoperative/unsigned/contradictory/numeric-zero distinctions in
   the shared reading adapter. Validate supplied L2 and finite values. Compare the
   browser adapter against the Python State Law implementation using declared fixtures.
8. The same per-window scene builder supplies OBJ/MTL and GLB exports. Export headers
   identify the window, moment, A placeholder, L1/L2/L3/V and status, scale and choices.
   Display padding and gap quadrature are distinct approximations; report them as such.
9. Use explicit application labels for the envelope, pairwise opposition and references.
   A reference set is not replaced by its mean. Per-expression ghosts may repeat group
   names in old exports; tests must distinguish members from aggregates.
10. Run reproducible browser, reading and export checks. Preserve failures as evidence;
    do not redefine the legacy checker merely to make a result pass.

## Interfaces and dependencies

- Renderer consumes positions, visibility, identity and calculated readings; it must
  not infer semantic placements, A or research conclusions.
- Scenario generators own synthetic rates, mappings, L2 inputs, missingness, reference
  choices and branch rules. These are application choices, not theory defaults.
- Window is an ordered observation interval, not a fourth spatial dimension.
- Python uses `(x, y, height)`; renderer uses `(X,Y,Z) = 2*(x,height,y)`.
- Static-browser operation cannot import CPython. The bounded JS reading adapter is
  a documented compatibility implementation with differential tests against Python;
  do not independently extend its theory semantics. A future real-data bridge should
  ingest Python results rather than establish a competing authority.
- Current mesh padding ensures drawing coverage; the imported numerical integration
  uses a separate sampled radial field up to h=0.95. Exported-mesh volume is not claimed
  to equal the reported gap. Convergence/full-height quadrature is a next-stage task.

## Verification protocol (declared before integration runs)

Software verification only; no held scientific experiment is released.

- Browser: initialize every visible scenario/branch; exercise pause/scrub, layer
  controls, selection, saved-view round trip and malformed-input rejection; collect errors.
- Reading: differential fixtures for reading, zero, missing endpoints/L2, inoperative,
  absent and contradictions; regress the original multi-group missing-L2 path.
- Export: enumerate every visible scenario/branch and window in code; generate actual
  OBJ+MTL+GLB, parse independently, verify finite coordinates, scale, expressions,
  opposition and metadata, and run the supplied Python checker. Record exact tested
  count and per-case results. Empty configurations and reference-only opposition need
  explicit dispositions where the legacy checker assumes a nonempty live set.
- Archive: validate ZIP paths and member hashes, retain the unmodified original, and
  verify extracted source files against it. No claim of verbatim original chat recovery.
- Build: npm clean install, typecheck, tests, production build; inspect built rendering.
- Publication: publish only selected app source, specification and concise receipts to
  the existing private repository. No repository visibility change or public site launch.
- Handoff: post exact source locations, commands, verified results, limits and next
  acceptance criteria to Discord channel `1561236752344031232`, then read it back.

## Next development after the foundation

These remain explicit follow-on work, not acceptance claims about this import:

1. General run-document schema: actual expressions with content IDs, provenance spans,
   placement method, observation times, missingness, supplied L2 and normalization;
   reject contradictory input and keep evidence separate from generated values.
2. Shared Python-result replay and cross-language fixtures on real declared inputs.
3. Baseline-versus-changed-run comparison, parameter edits and deterministic replay;
   preserve seeds and generator revisions, not just a screenshot or current time slider.
4. Trace/state work with the theory channel: implement only scoped adopted semantics.
   A trace may be observable without being exhaustive; do not claim two different
   stochastic successors alone prove hidden memory or identify its mechanism.
5. Geometry convergence and error bounds; compare padded display mesh with the selected
   numerical drawing rule before presenting volumes as exact.
6. One evidence-backed application with frozen measurement declarations and provenance;
   do not restore Florence or run a held experiment by implication.

## Non-goals

No change to A, theory carriers, Lean proofs, research holds, other profiles, Canonicle
product code or the repository-wide closeout. No invented theory approval. No claim
that rendering, a passing export checker, or a synthetic trajectory validates Obelisk.
