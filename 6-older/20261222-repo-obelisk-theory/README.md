# Obelisk

<!-- LAYOUT NOTE — 2026-11-09 -->
> **Note on the layout described below.** The `oversight/obelisk/` paths this page
> describes are from a larger programme tree that is **not part of this
> repository**; they do not resolve here. The narrative is kept as the record of
> how the project was laid out at the time. For what is actually in this
> checkout, read the top-level directory listing and [AGENTS.md](AGENTS.md).

**The model now (2026-11-14; agent-written, tracker #228).** The model as it stands is stated in plain words at the top of [theory/current.md](theory/current.md) ("The model now, in plain words"), restating the approved text, [theory/CURRENT-POSITION.md](theory/CURRENT-POSITION.md) with [theory/APPROVALS.jsonl](theory/APPROVALS.jsonl) (through W-105), which governs. The pictures listed there as superseded (cells that move, content that fills, the cylinder, the angle test from A and the interior built on it, a storing surface as the model, activation computed from cells) are history and are not current. The October summaries below are history.

**Where Obelisk is (2026-10-29; history).** The project is this repository, checked out at `/Users/will/Developer/obelisk`, branch `main`; the working agreement is `CLAUDE.md`, and the organization exercise's proposal is `archive/records/runs/20261029-organization/ORGANIZATION.md` (tracker #104). Two outward copies exist on GitHub under Will's other account, made on 2026-10-29 at his word (ruling W-059): `obelisk-public`, a public reading edition built from a read-only review mirror, and `Obelisk_real`, a private catalogue of recovered sources. They are copies made from this project, not homes of it; Claude sessions still use no GitHub, and nothing in them supplies the theory's definitions or justification. The rest of this page is the 2026-10-21 navigation text and will be rewritten under the organization exercise.

**Checkout navigation — 2026-10-21 (history; module counts as of then).** The local map starts with
[program design](design/PROGRAM-DESIGN.md), its [source inventory](design/PROGRAM-DESIGN-SOURCES.md),
and the [proofs](theory/proofs/README.md). Lean lives in three places: `theory/proofs/lean/` (57 modules, the current development), `theory/formalization/lean/` (10 Lean files as tracked on 2026-11-10; an older partial copy), and `origin/origin-2026-09/` (74, the September 2026 origin bundle kept as historical source).
The `oversight/` paths below describe the historical Canonicle source workspace.
Links labelled **external** refer to that workspace's sibling experiments/register/guide
or archive trees, not directories supplied in this checkout.

Retained pilots, named research runs and reconciliation evidence live in the private
arkenOS handoff store, in supplement `obelisk-supplement-1562292621420920842`;
the intake receipt is `20261021-supplement-intake/received.md` in the workspace run
records. These private records are not committed repository links. Retention is not
validation, a rerun, or a new approval.

**Historical source-workspace layout (2026-10-17):** In canonicle, this program is at `oversight/obelisk/`. It is the only live Obelisk tree. Its experiments are in the shared `oversight/experiments/` and its retained record in `oversight/records/obelisk/` (grouping by kind, Will #hermes 1561122414270877767):

```text
oversight/obelisk/
  theory/        claims register, approval carriers (with current-source/), formalization (RULES.md and its working documents, lean/), proofs, conjectures, changes, sources
  design/        PROGRAM-DESIGN (+ sources), ARCHITECTURE, THEORY-TEXT-COMPARISON
  package/       shared Python package (src/, tests/, examples/) and browser application (viewer/)
```

Reorganized 2026-10-17 (Will #hermes [1560889869729923083](https://discord.com/channels/1544765860248555600/1544765940355567696/1560889869729923083)). Sealed records and run folders keep their bytes; `oversight/records/history/RELOCATION-*.json` maps every earlier path to its current place. `oversight/experiments/runs/canonicle/` is Obelisk applied to the Canonicle use case; Canonicle product research is in `oversight/canonicle/`. Outside datasets are in the library: `oversight/library/sources/datasets/`.

A repository for the Obelisk theory, its supporting proofs, and usable software applications.

## Read this first: what governs

No single file is the theory of record. The latest Will approval governs each claim
([K1, Will](https://discord.com/channels/1544765860248555600/1544765940355567696/1560183930265673790)).
Approvals are "approved, not ratified" unless Will says otherwise.

The approval carriers are:

- [theory/CURRENT-POSITION.md](theory/CURRENT-POSITION.md): approved sections, keyed to
  rulings (sources in [theory/current-source/SOURCE-MAP.json](theory/current-source/SOURCE-MAP.json)).
- [theory/formalization/RULES.md](theory/formalization/RULES.md): the formal encoding,
  approved by Will as S52. Its section E, the interior accounted from outside, was adopted in
  October and is archived since 2026-11-10 by W-091 ("the angle test from A has no meaning. it does not
  belong in the theory.", [TC-036](theory/changes/TC-036-angle-test-from-a-out.md)); it is kept there as history.
  *(Restated 2026-11-14, agent-written, tracker #228.)*
- The interior adoption of October ([theory/current-source/SOURCE-MAP.json](theory/current-source/SOURCE-MAP.json), key `interior`)
  is history with section E. What the inside is now is in Will's words in the approved text (W-105): "an interior field of
  notional factspace with its own dynamics"; what it holds is open. See [theory/current.md](theory/current.md).

Generated current operating state — directions, readiness and gates — is in
[CURRENT.md](CURRENT.md). It is produced by `python3 tools/operating_state.py render` and is
not separately maintained.

[theory/THEORY.md](theory/THEORY.md) is an editorial explanation. It is not an
approval carrier. Where it says something no approval says, the claims register
marks that claim `unapproved`.

## Find a claim

Retrieve by claim, not by file. Reading order:

1. This README.
2. [theory/CLAIMS.jsonl](theory/CLAIMS.jsonl), the claims register. One row per
   claim: identifier, current statement (verbatim from its carrier), governing
   approval (key, verbatim quote, date, source, carrier path and line), the
   earlier approvals it supersedes, and the files that state or use it. A claim
   with no approval found has `status: unapproved` and its source. The register
   is an index, not theory text. Verbatim approvals are in
   [theory/APPROVALS.jsonl](theory/APPROVALS.jsonl); Hermes bindings
   (section approvals, proof claim ids) are in
   [theory/claims-bindings.json](theory/claims-bindings.json).
3. The record the row points to.

"Why" follows the typed links in record headers: hypothesis → experiment →
result → lesson. Informative material that is not an approval carrier is listed
in [theory/READING-PATH.md](theory/READING-PATH.md). "What was said before" is in
`oversight/records/obelisk/history/README.md` (pointer entries for overruled
material) and in session search. Neither is in the default reading path. Sources come from the library (issue #119) through
Obelisk tags. The minimum tag file is
`oversight/library/seats/relevance/obelisk-tags.jsonl` (rules:
`oversight/library/seats/relevance/OBELISK-TAGS.md`). It holds
zero tags. The rest of the tag design is held in issue #134.

**Local status — 2026-10-21:** the full-register check/rebuild needs external
hypothesis and lesson indexes. Do not regenerate the register from this checkout's
partial inputs. The following is the historical source-workspace procedure, not
a self-contained local repair command.

Regenerate the register after a carrier, a binding or a record changes:

```sh
python3 .github/scripts/claims_register.py build
```

CI runs `claims_register.py check` and fails on a stale register.

## Where each record lives

Layout adopted by Will on 2026-10-15
([#hermes order](https://discord.com/channels/1544765860248555600/1544765940355567696/1560188249614319697));
design in [PROGRAM-DESIGN.md section 7](design/PROGRAM-DESIGN.md#7-folder-structure).
Identifiers are `<prefix>-NNN` and are never reused.

| Record | Prefix | Folder | Claim in the register? |
|---|---|---|---|
| Theory statement | carrier claim, `CL-NNN`; proof claim id | approval carriers above; [theory/proofs/claim-map.json](theory/proofs/claim-map.json) | yes |
| Conjecture | `C-` | [theory/conjectures/](theory/conjectures/README.md) | yes |
| Theory-change proposal | `TC-` | [theory/changes/](theory/changes/README.md) | no; the carrier changes when Will rules |
| Hypothesis | `H-` | experiments/register/hypotheses/ — external (canonicle `oversight/experiments/register/hypotheses/README.md`, not in this repository) | yes |
| Experiment | `E-` | experiments/runs/`<subject>/<yyyymmdd>-run-NN/` — external (canonicle `oversight/experiments/README.md`, not in this repository); Canonicle use case under `experiments/runs/canonicle/`; runs that moved to the Canonicle cluster under its subject homes `../canonicle/research/corpus/experiments/` and `../canonicle/research/semantic-extraction/experiments/` | no |
| Lesson | `L-` | experiments/register/lessons/ — external (canonicle `oversight/experiments/register/lessons/README.md`, not in this repository) (index); records under `experiments/register/lessons/` | no |
| Instrument | `I-` | `experiments/register/applications/<app>/instruments/` (applications — external: canonicle `oversight/experiments/register/applications/README.md`, not in this repository) | no |
| Proof | Lean declarations | [theory/proofs/](theory/proofs/README.md); `theory/proofs/lean/` is the current development, with `theory/formalization/lean/` and the historical September bundle under `origin/origin-2026-09/` | via proof claim ids |

Each folder README has the index table and a template from
[PROGRAM-DESIGN.md Appendix A](design/PROGRAM-DESIGN.md#appendix-a-record-forms).
The first records are pointer records: they cite the original location and do
not copy its text. Founder texts from the #114 ledger that no other file holds
are kept verbatim in `experiments/guide/SOURCES-114-LEDGER.md`. The conjecture list is in `experiments/runs/canonicle/theory-conjectures/`
(product map, oversight restructure).

## Current state

The [3D viewer](package/viewer/README.md) runs locally in the browser. It preserves
the supplied Claude scenarios and adds expression inspection, layer controls and
validated saved views. Its [specification](design/VIEWER-SPEC.md) separates the
visible configuration from the fuller state and records the next development steps.
It is illustrative software, not an empirically calibrated model.


This revision calculates one window from explicitly supplied observations.
The `obelisk window` command reads a JSON input, checks the State Law, and
writes a JSON result. A synthetic fixture is included. The command does not
measure a text, select an axiom, or choose a drawing rule.

Python 3.12 is the minimum. Hatchling builds the wheel and source archive.
There are no runtime dependencies. The package checks test clean installations
from both distribution types on macOS, Windows, and Linux, using Python 3.12,
3.13, and 3.14. Check the current CI result before relying on a revision. These
checks establish package behavior for the explicit-window command. They do
not establish an empirical mapping.

See the installation and verification guide — external (canonicle `oversight/experiments/guide/INSTALL.md`, not in this repository). Do not run
`pip install obelisk` against a public package index: this project has not
published a PyPI package or claimed that name.

[ARCHITECTURE.md](design/ARCHITECTURE.md) separates accepted decisions from open choices.
The October [theory checkpoint](theory/README.md), kept there under a heading that dates it as history, records
**nothing decided** about the folder's final contents. It does not withdraw existing theory decisions.

## Start here

People and agents should use these entry points. A folder description is not
proof that its future implementation or scientific claims are complete.

- [The model now, in plain words](theory/current.md): the current model, restating [the approved text](theory/CURRENT-POSITION.md), with the superseded pictures listed. Start here. *(Added 2026-11-14, tracker #228.)*
- [Theory explanation](theory/THEORY.md): the objects, geometry, State Law, and application boundary. Editorial; the claims register says what is approved.
- [Connected research](theory/CONNECTED-RESEARCH.md) and [references](theory/REFERENCES.md): scoped intellectual connections.
- [Historical theory checkpoint](theory/README.md): the exact paused folder discussion.
- [Proofs](theory/proofs/README.md): mathematical evidence and reproduction.
- [Source code](package/src/README.md): shared software implementation responsibilities.
- Applications — external (canonicle `oversight/experiments/register/applications/README.md`, not in this repository): runnable domain-specific uses.
- Usage — external (canonicle `oversight/experiments/guide/USAGE.md`, not in this repository): the explicit-window command, its input, and its results.
- [Tests](package/tests/README.md): checks of specified software behavior.
- Experiments — external (canonicle `oversight/experiments/README.md`, not in this repository): investigations and their evidence.
- Documentation — external (canonicle `oversight/experiments/guide/DOCUMENTATION.md`, not in this repository): installation, usage, interfaces, and extension guidance.
- [GitHub automation](.github/README.md): current checks and future verification responsibilities.

The "add it to obelisk" intake is retired (Will, #hermes [1560259066691850242](https://discord.com/channels/1544765860248555600/1544765940355567696/1560259066691850242)). Items Will
sends go through the Disposition flow to local profile files, not to this repository.

## Public-source research tooling

[Context tooling](tools/context/README.md) provides optional structured web research,
fresh-page evidence capture, and public GitHub repository-to-documentation drafts.
It runs separately from the Python calculations and browser viewer, with private
local credentials and explicit per-command credit authorization. It does not upload
this repository, publish generated sites, or establish or approve Obelisk theory.

## Check this revision

From a checkout, with Git, Python 3.9 or later, and Node.js 22 or later:

```sh
npm ci --prefix .github/scripts --ignore-scripts
python3 -m unittest discover -s .github/scripts -p 'test_*.py' -v
node --test .github/scripts/test_research.mjs
python3 .github/scripts/check_docs.py
python3 .github/scripts/claims_register.py check
node .github/scripts/check_research.mjs
git diff --check
```

CI calls these same documentation commands. The [integration note](theory/RESEARCH-INTEGRATION.md)
states their coverage and limits. Node dependencies are development tools only.
The separate
[package workflow](.github/workflows/package.yml) runs the clean-install checks
described in the installation guide. No check establishes empirical validity
or verifies a mathematical proof. Python 3.9 remains sufficient for the
existing documentation utility only; the package requires Python 3.12 or later.

## License and publication

- Original software code: [MIT](LICENSES/MIT.txt).
- Original published theory text and original diagrams: [CC BY 4.0](LICENSES/CC-BY-4.0.txt).

[LICENSE.md](LICENSE.md) defines the scope, exclusions, and attribution rules.
These are not two alternative licenses for every file. Private records,
third-party material, and other unmarked material are not automatically covered.
This revision does not change repository visibility.

## Running the tests

Both suites use `unittest`. `tests/` is standard-library only and runs on the
system Python; `package/tests/` needs `package/.venv` because it imports
`obelisk`. See [TESTING.md](TESTING.md) for the exact commands and for the
failure to expect if you use the wrong interpreter.

```sh
make check
```

## Origin

The project began in September 2026, before this repository existed. A question
about Godel diagonalisation became the Obelisk conjecture, a multi-workstream
Lean proof bundle, and a session seal on 2026-09-23 recording what had been
settled and what remained open.

`origin/origin-2026-09/` restores that material — the founding conjecture
document, the bundle, and the seal — deduplicated to one copy of each distinct
file with a SHA-256 manifest. The complete archive with all provenance folders
is held outside the repository. See [origin/README.md](origin/README.md).

## Remotes

| remote | what it is |
|---|---|
| `neworigin` | `WILLxORxBILLY/obelisk-theory` — **this repository.** Push here. |
| `recovery-record` | `WILLxORxBILLY/Obelisk_real` — a separate lineage holding the raw recovery record. It shares **no history** with this repo. Do not push to it. |
| `bundle-archive` | An offline git bundle on Mini-Dump, for working without network. |

Note: this repository has **no remote named `origin`**. A bare `git push` goes to
`neworigin`, which is correct. The remote formerly called `origin` was renamed
`recovery-record` because `origin` is the name people reach for by reflex, and
that remote is not this project's history.
