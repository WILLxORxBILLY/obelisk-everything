# Repository architecture, status tracking and informal-formal linkage in large formalized-mathematics projects

Research date: 2026-11-25. All repository listings and web pages below were fetched live on that date unless marked otherwise. Directory listings come from the GitHub/Heptapod contents APIs for the default branch; the cited URL is the human-readable page for the same tree.

## 1. Lean 4 mathlib: layout, naming, deprecation, review/merge status, "one coherent library", upstreaming

### Takeaway
Mathlib is a single topic-organised library (`Mathlib/<Area>/...`) with everything that is not library mathematics pushed to sibling top-level directories (`Archive/`, `Counterexamples/`, `Wanted/`, `MathlibTest/`, `scripts/`, `Cache/`); a result's maturity is not stored in the source at all but in PR labels, a bors merge queue and a generated "queueboard". The only in-source lifecycle marker is `@[deprecated (since := "YYYY-MM-DD")]`, with deletion allowed after 6 months.

### Cited Findings

**Top-level layout**
- Top level of `leanprover-community/mathlib4` (master): `.github/ .devcontainer/ .docker/ .vscode/ Archive/ Archive.lean Cache/ Counterexamples/ Counterexamples.lean DownstreamTest/ Mathlib/ Mathlib.lean MathlibTest/ Wanted/ Wanted.lean docs/ docs.lean scripts/ widget/ bors.toml lakefile.lean lake-manifest.json lean-toolchain CITATION.md SECURITY.md` — [mathlib4 repo](https://github.com/leanprover-community/mathlib4)
- `Mathlib/` is split by mathematical area, not by project or author: `Algebra/ AlgebraicGeometry/ AlgebraicTopology/ Analysis/ CategoryTheory/ Combinatorics/ Computability/ Condensed/ Control/ Data/ Deprecated/ Dynamics/ FieldTheory/ Geometry/ GroupTheory/ InformationTheory/ Lean/ LinearAlgebra/ Logic/ MeasureTheory/ ModelTheory/ NumberTheory/ Order/ Probability/ RepresentationTheory/ RingTheory/ SetTheory/ Tactic/ Testing/ Topology/ Util/` plus `Init.lean`, `Tactic.lean` — [Mathlib/ tree](https://github.com/leanprover-community/mathlib4/tree/master/Mathlib)
- Every top-level library has an aggregator file importing all its modules (`Mathlib.lean`, `Archive.lean`, `Counterexamples.lean`, `Wanted.lean`); after adding a file contributors run `lake exe mk_all` to regenerate it — [mathlib4 README](https://github.com/leanprover-community/mathlib4/blob/master/README.md)
- Standard commands: `lake exe cache get` (download prebuilt `.olean`s), `lake build`, `lake test`, `lake build Mathlib.Import.Path` for one file — [mathlib4 README](https://github.com/leanprover-community/mathlib4/blob/master/README.md)
- `Archive/` is for formalizations that "don't have a good place in mathlib", typically because almost nothing depends on them; they live in the same repo so maintainers can keep them compiling as mathlib changes. Contributors are told to move generally useful lemmas into `Mathlib/`; style rules are enforced less strictly and naming conventions are waived — [Archive/README.md](https://github.com/leanprover-community/mathlib4/blob/master/Archive/README.md)
- `Archive/` contents: `Imo/`, `Wiedijk100Theorems/`, `OxfordInvariants/`, `MiuLanguage/`, `Examples/` and single-file results such as `Sensitivity.lean`, `ZagierTwoSquares.lean`, `Kuratowski.lean` — [Archive/ tree](https://github.com/leanprover-community/mathlib4/tree/master/Archive)
- A top-level `Wanted/` directory exists with topic subfolders mirroring `Mathlib/` (`AlgebraicGeometry/ Analysis/ CategoryTheory/ Combinatorics/ Computability/ Geometry/ GroupTheory/ LinearAlgebra/ Order/ Probability/ RingTheory/`). A 2026-10-19 commit is titled "feat: add `wanted` statements about Cartan matrices (#44856)" and describes them as `sorry`s to be closed; nearby commits prove or delete outdated `proof_wanted` statements — [Wanted/ tree](https://github.com/leanprover-community/mathlib4/tree/master/Wanted), [commit history for Wanted/](https://github.com/leanprover-community/mathlib4/commits/master/Wanted)
- `master` must compile with no errors and no `sorry`s; changes land only after CI passes and a maintainer approves — [How to contribute](https://leanprover-community.github.io/contribute/how-to-contribute.html)

**Tooling lives beside, not inside, the mathematics**
- `scripts/README.md` catalogues every script by purpose: repository analysis (`bench`, `dup_decls_report.lean`), manual maintenance (`add_deprecations.sh`, `fix_deprecations.py`, `create_deprecated_modules.lean` defining `#create_deprecated_modules`), import analysis (`unused_in_pole.sh`, `topological_sort.py`), CI workflow (`mk_all.lean`, `lint-style.lean`, `check-title-labels.lean`, `autolabel.lean`), nightly testing, and downstream management (`downstream_repos.yml`, `downstream_dashboard.py`) — [scripts/README.md](https://github.com/leanprover-community/mathlib4/blob/master/scripts/README.md)
- Linter exceptions are data files, not inline suppressions: `nolints.json` (exceptions for all `env_linter`s), `nolints_prime_decls.txt`; `forbiddenDirs.json` is read by a `directoryDependency` linter that constrains which directories may import which — [scripts/README.md](https://github.com/leanprover-community/mathlib4/blob/master/scripts/README.md)
- The scripts README opens with a section titled "Where does a new script belong?" — [scripts/README.md](https://github.com/leanprover-community/mathlib4/blob/master/scripts/README.md)

**Naming**
- File names are `UpperCamelCase`; theorem names (terms of `Prop`s) are `snake_case`; `Prop`s and `Type`s are `UpperCamelCase`; other terms are `lowerCamelCase`; functions are named like their return value — [Mathlib naming conventions](https://mathlib.org/contribute/naming.html)
- PR titles follow `<type>(<optional-scope>): <subject>` with type in `feat, fix, doc, style, refactor, test, chore, perf, ci`; scope is a module path with the `Mathlib` prefix omitted (e.g. `Algebra/Group/Defs`) — [PR title conventions](https://leanprover-community.github.io/contribute/commit.html)

**Deprecation / superseded results**
- Removed or renamed public declarations must be kept with `@[deprecated]`; renames use `@[deprecated (since := "YYYY-MM-DD")] alias old_name := new_name`; declarations with no replacement carry a message string plus the date — [Style guide, "Deprecation"](https://mathlib.org/contribute/style.html)
- "Deprecated declarations can be deleted after 6 months." — [Style guide, "Deprecation"](https://mathlib.org/contribute/style.html)
- A bot posts, on every PR, a summary of declarations added to or removed from the environment, to catch missing deprecations — [Style guide, "Deprecation"](https://mathlib.org/contribute/style.html)
- PRs that move or delete declarations list them in the commit message under `Moves:` (`Vector.* -> Mathlib.Vector.*`) and `Deletions:` headings — [How to contribute](https://leanprover-community.github.io/contribute/how-to-contribute.html)
- A `Mathlib/Deprecated/` directory exists inside the library — [Mathlib/ tree](https://github.com/leanprover-community/mathlib4/tree/master/Mathlib)

**Review / merge status**
- Status is carried by GitHub labels that anyone can toggle by commenting the label name on its own line (`awaiting-author` / `-awaiting-author`, `awaiting-zulip`, `WIP`, `easy`, `help-wanted`, `please-adopt`, `LLM-generated`, any `t-*` topic label) — [How to contribute](https://leanprover-community.github.io/contribute/how-to-contribute.html)
- Three review tiers: anyone may review; "reviewers" add `maintainer-merge`; maintainers give final approval by commenting `bors merge` or `bors r+` — [How to contribute](https://leanprover-community.github.io/contribute/how-to-contribute.html)
- Bors-managed labels: `ready-to-merge` (on the merge queue), `bors-staging` (in the batch being built), `awaiting-requeue` (dropped from the queue). `delegated` means a maintainer issued `bors d+`; delegations expire after two weeks, or immediately if paths outside `Mathlib/` change — [How to contribute](https://leanprover-community.github.io/contribute/how-to-contribute.html)
- Dependencies between PRs are written `- [ ] depends on: #XXXX` in the description; a bot then adds and later removes `blocked-by-other-PR`, and such PRs are hidden from the review queue. `merge-conflict` is also bot-applied and hides the PR — [PR conventions](https://leanprover-community.github.io/contribute/commit.html), [How to contribute](https://leanprover-community.github.io/contribute/how-to-contribute.html)
- PRs are squash-merged; contributors are told to merge rather than rebase once review has started — [How to contribute](https://leanprover-community.github.io/contribute/how-to-contribute.html)
- The queueboard is a generated site with separate pages: review queue, a quick page for maintainers, "help out", triage dashboard, PR dependency graph, area statistics, and "why is my PR not on the queue?" — [Mathlib review and triage dashboard](https://leanprover-community.github.io/queueboard/index.html)
- Toolchain staging uses separate branches in a separate fork: `nightly-testing` (unreviewed, not guaranteed to build), `nightly-testing-green` (last passing commit), `bump/v4.X.Y` (reviewed, must always build, merged into `master` at release) — [The Lean GitHub ecosystem](https://leanprover-community.github.io/contribute/tags_and_branches.html)

**Philosophy and scope**
- The mathlib paper describes it as a community effort to build "a unified library of mathematics" — [The Lean mathematical library, arXiv:1910.09336](https://arxiv.org/abs/1910.09336)
- The contribution guide says mathlib's remit should not be read as "all of mathematics and related areas"; fit is judged by whether the material is taught in a mathematics department and whether maintainers can maintain it — [Contributing to mathlib](https://leanprover-community.github.io/contribute/index.html)
- For out-of-scope or fast-moving work the guide recommends a standalone repository depending on mathlib; it reports over 2600 open PRs as of mid-2026 — [Contributing to mathlib](https://leanprover-community.github.io/contribute/index.html)
- AI policy (mid-2026): AI use must be disclosed in the PR description; substantial LLM code gets the `LLM-generated` label; LLM-written comments are not allowed; low-quality LLM PRs are closed without comment — [Contributing to mathlib](https://leanprover-community.github.io/contribute/index.html)

**Upstreaming from downstream projects**
- Dedicated PR labels exist for upstreaming from named downstream projects: `brownian`, `carleson`, `CFT`, `FLT`, `infinity-cosmos`, `sphere-packing`, `toric` — [How to contribute](https://leanprover-community.github.io/contribute/how-to-contribute.html)
- Downstream projects stage mathlib-bound material in a dedicated subfolder of their own source tree: `PFR/ForMathlib/` and `PFR/Mathlib/`; `Carleson/ToMathlib/`; `FLT/Mathlib/`; `equational_theories/ForMathlib/` and `equational_theories/Mathlib/`; Lean 3 `lean-liquid/src/for_mathlib/` — [PFR/ tree](https://github.com/teorth/pfr/tree/master/PFR), [Carleson/ tree](https://github.com/fpvandoorn/carleson/tree/master/Carleson), [FLT/ tree](https://github.com/ImperialCollegeLondon/FLT/tree/main/FLT), [equational_theories/ tree](https://github.com/teorth/equational_theories/tree/main/equational_theories), [lean-liquid src/](https://github.com/leanprover-community/lean-liquid/tree/master/src)
- PFR's README has a section "Moving material to mathlib": after the first two phases the project is stabilising results and contributing them upstream — [teorth/pfr README](https://github.com/teorth/pfr/blob/master/README.md)
- Mathlib tracks significant downstream repos in `scripts/downstream_repos.yml` and has a top-level `DownstreamTest/` — [scripts/README.md](https://github.com/leanprover-community/mathlib4/blob/master/scripts/README.md), [mathlib4 repo](https://github.com/leanprover-community/mathlib4)

### Inferences
- Mathlib deliberately keeps status out of the mathematical source. A declaration in `Mathlib/` is by construction "merged and sorry-free"; everything earlier lives in PR metadata. The one exception now is `Wanted/`, a quarantined top-level library for stated-but-unproved results, kept physically apart from `Mathlib/`.
- The pattern "sandbox folder inside the downstream project named for its destination (`ForMathlib`/`ToMathlib`/`Mathlib`)" is the de facto staging mechanism; the folder path inside usually mirrors the target mathlib path, so promotion is a file move plus review.
- `Archive/` is mathlib's answer to "per-result folders": standalone results are allowed, but only as leaves that nothing depends on.

### Gaps
- `Wanted/` has no README (404 at `Wanted/README.md`); its exact rules (who may add statements, how one is discharged) were inferred from commit messages only.
- `Counterexamples/README.md` returned 404; purpose not confirmed from a primary document.
- I did not find a single primary document stating the "flat by topic, not by project" rule in those words; the evidence is the directory tree plus the Archive README and contribution guide.
- The dedicated deprecation page `contribute/deprecation.html` does not exist (404); policy is in the style guide. Rules for deprecated *modules* beyond the `#create_deprecated_modules` script were not read.

## 2. Lean blueprint: status encoding, dependency graph, and the repos of the projects that use it

### Takeaway
A blueprint is a LaTeX document where each definition/theorem node carries machine-read macros (`\lean`, `\leanok`, `\uses`, `\notready`, `\mathlibok`, `\discussion`); plasTeX turns these into a web page and a coloured dependency graph, and `leanblueprint checkdecls` verifies in CI that every `\lean{}` name really exists. Project repos converge on one shape: `<Name>/` Lean sources, `<Name>.lean` root, `blueprint/src/`, `scripts/`, `.github/`, with 2025-26 additions of `formalization.yaml`, Comparator challenge files and Lean-side `@[blueprint]` attributes.

### Cited Findings

**Macros (exact semantics)**
- `\lean{...}` lists Lean declaration names (with namespaces) for the surrounding statement; `\leanok` claims the surrounding environment (statement or proof) is fully formalized; `\uses{...}` lists LaTeX labels used, in a statement or in a proof separately; `\notready` marks a node as not ready to formalize; `\discussion{n}` links a GitHub issue; `\proves{label}` attaches a detached proof; `\mathlibok` marks nodes already merged into mathlib — [leanblueprint README](https://github.com/PatrickMassot/leanblueprint)
- Commands: `leanblueprint new`, `pdf`, `web`, `checkdecls`, `all`, `serve`. Sources live in `blueprint/src/` with `web.tex`, `print.tex` and shared `content.tex` — [leanblueprint README](https://github.com/PatrickMassot/leanblueprint)
- `leanblueprint new` also generates the GitHub Actions/Pages configuration — [leanblueprint README](https://github.com/PatrickMassot/leanblueprint)

**Dependency-graph legend**
- Default colours set by `\graphcolor{node_type}{color}{description}`: `stated` green; `can_state` blue; `not_ready` `#FFAA33` orange; `proved` `#9CEC8B`; `can_prove` `#A3D6FF`; `defined` `#B0ECA3` light green; `fully_proved` `#1CAC78` dark green; `mathlib` `darkgreen` — [leanblueprint README](https://github.com/PatrickMassot/leanblueprint)
- Rendered legend: boxes = definitions, ellipses = theorems/lemmas; blue border = statement ready to formalize (prerequisites done); orange border = statement not ready, blueprint needs work; blue background = proof ready to formalize; green border = statement formalized; green background = proof formalized; dark green background = proof and all ancestors formalized; dark green border = in Mathlib — [Carleson dependency graph](https://florisvandoorn.com/carleson/blueprint/dep_graph_document.html)
- Tao on PFR: the graph gives "a rough snapshot of how far along the formalization has advanced"; a white bubble with green border means statement formalized, proof not — [Tao, PFR blueprint tour (2023-11-18)](https://terrytao.wordpress.com/2023/11/18/formalizing-the-proof-of-pfr-in-lean4-using-blueprint-a-short-tour/)

**Repo layouts (top level, default branch)**
- Liquid Tensor Experiment (Lean 3): `src/ scripts/ svg/ backup/ leanpkg.toml .github/`; inside `src/`: `challenge.lean`, `liquid.lean`, `statement.lean`, `for_mathlib/`, `hacks_and_tricks/`, `examples/`, `facts/`, and source-numbered folders `thm95/`, `prop_92/`, `prop819/` — [lean-liquid repo](https://github.com/leanprover-community/lean-liquid), [src/](https://github.com/leanprover-community/lean-liquid/tree/master/src)
- LTE's README names the informal source (Scholze's `Analytic.pdf`), cites results by source number (`Analytic 9.4`), and points to the exact file and line of each headline formal statement (`src/challenge.lean#L28`, `src/liquid.lean#L37`) — [lean-liquid README](https://github.com/leanprover-community/lean-liquid/blob/master/README.md)
- LTE README: the blueprint was readable by mathematicians without Lean training while also being "a visual guide to where progress was needed" — [lean-liquid README](https://github.com/leanprover-community/lean-liquid/blob/master/README.md)
- Sphere eversion: `SphereEversion/ SphereEversion.lean blueprint/ docs_src/ graphs/ scripts/ tasks.py noshake.json`; blueprint built with `inv all`, served with `inv serve`; main theorem completed 2022-11-12 — [sphere-eversion repo](https://github.com/leanprover-community/sphere-eversion), [README](https://github.com/leanprover-community/sphere-eversion/blob/master/README.md)
- PFR: `PFR/ PFR.lean PFRPalomar/ blueprint/ website/ comparator.json formalization.yaml tasks.py CITATION.cff`; `blueprint/` holds `src/ tasks.py requirements.txt` — [teorth/pfr repo](https://github.com/teorth/pfr), [blueprint/](https://github.com/teorth/pfr/tree/master/blueprint)
- FLT: `FLT/ FLT.lean FLTTest/ FLTTest.lean FermatsLastTheorem.lean blueprint/ blueprint-verso/ docs/ scripts/ tasks.py GENERAL.md CONTRIBUTING.md blog.md CITATION.bib`; inside `FLT/`: topic folders plus `Assumptions/`, `KnownIn1980s/`, `Hacks/`, `Slop/`, `Mathlib/`, and `Proof.lean` — [FLT repo](https://github.com/ImperialCollegeLondon/FLT), [FLT/ tree](https://github.com/ImperialCollegeLondon/FLT/tree/main/FLT)
- FLT README badges encode component maturity: Website "ready", Documentation "passing", Blueprint "WIP", Paper "WIP"; funded to September 2029 (EPSRC EP/Y022904/1) — [FLT README](https://github.com/ImperialCollegeLondon/FLT/blob/main/README.md)
- FLT now carries a second, Lean-native blueprint: `blueprint-verso/` is a nested Lake package (own `lakefile.lean`, `lean-toolchain`) using Verso Blueprint, with chapters as `.lean` files and a `scripts/ci-pages.sh` check — [FLT blueprint-verso README](https://github.com/ImperialCollegeLondon/FLT/blob/main/blueprint-verso/README.md)
- Carleson: `Carleson/ Carleson.lean Challenge.lean Solution.lean blueprint/ docs/ paper/ scripts/ comparator_palomar.json formalization.yaml review_checklist.md tasks.py CONTRIBUTING.md` — [carleson repo](https://github.com/fpvandoorn/carleson)
- Carleson's README links each headline theorem three ways (English blueprint statement, Lean statement, Lean proof) and gives a self-verification recipe ending in `#print axioms`, expected output `[propext, Classical.choice, Quot.sound]` — [carleson README](https://github.com/fpvandoorn/carleson/blob/master/README.md)
- Prime Number Theorem And: `PrimeNumberTheoremAnd/ PrimeNumberTheoremAnd.lean blueprint/ errata/ examples/ home_page/ scripts/ CONTRIBUTING.md PULL_REQUEST_STYLE.md CITATION.cff` — [PNT+ repo](https://github.com/AlexKontorovich/PrimeNumberTheoremAnd)
- PNT+ generates blueprint text from Lean: new files are added via `\inputleanmodule{}` in `blueprint.tex` and annotated with `blueprint_comment` and `@[blueprint]` — [PNT+ CONTRIBUTING.md](https://github.com/AlexKontorovich/PrimeNumberTheoremAnd/blob/main/CONTRIBUTING.md)
- LeanArchitect is the tool behind `@[blueprint "thm:label"]`: it exports annotated Lean nodes to LaTeX (`\inputleannode{...}`, `\inputleanmodule{...}`) under `.lake/build/blueprint/`, complementing leanblueprint — [LeanArchitect README](https://github.com/hanwenzhu/LeanArchitect)
- Equational Theories: `equational_theories/ equational_theories.lean blueprint/ paper/ commentary/ data/ docs/ docbuild/ home_page/ images/ scripts/ tools/ CITATION.cff requirements.txt flake.nix` — [equational_theories repo](https://github.com/teorth/equational_theories)

**Task coordination (FLT, PNT+, Equational Theories share one protocol)**
- Tasks are GitHub issues on a project board. Commenting `claim` assigns and moves to Claimed; `disclaim` reverses; `propose #PR` moves to In Progress; `withdraw #PR` returns to Claimed; `awaiting-review` on the PR moves to In Review; merge moves to Completed — [FLT CONTRIBUTING.md](https://github.com/ImperialCollegeLondon/FLT/blob/main/CONTRIBUTING.md), [equational_theories CONTRIBUTING.md](https://github.com/teorth/equational_theories/blob/main/CONTRIBUTING.md), [PNT+ CONTRIBUTING.md](https://github.com/AlexKontorovich/PrimeNumberTheoremAnd/blob/main/CONTRIBUTING.md)
- A task can only move to In Progress if claimed by the user proposing the PR; a pre-push hook (`scripts/install_pre-push.sh`) or `scripts/run_before_push.sh` runs CI checks locally — [FLT CONTRIBUTING.md](https://github.com/ImperialCollegeLondon/FLT/blob/main/CONTRIBUTING.md)

**Equational Theories: per-implication status and automated provers**
- Scope: 4694 laws, 22,028,942 implications to settle; launched 2024-09-25 — [equational_theories README](https://github.com/teorth/equational_theories/blob/main/README.md)
- Two maturity tiers by design: "proven" = verified in Lean; "conjectured" = any human or computer claim not yet verified in Lean — [equational_theories README](https://github.com/teorth/equational_theories/blob/main/README.md)
- Unverified claims are entered with a `conjecture` keyword (a variant of `proof_wanted`) that still carries the `@[equational_result]` attribute, so the same extraction pipeline counts them separately — [equational_theories CONTRIBUTING.md](https://github.com/teorth/equational_theories/blob/main/CONTRIBUTING.md)
- Machine-generated proofs go under `equational_theories/Generated/<Technique>/` with `theorems/`, `src/` (generator source), a README on how to reproduce, one aggregator `<Technique>.lean`, an import line in `Generated.lean`, and a `linguist-generated` entry in `.gitattributes`. Hand proofs go in `ManuallyProved/` — [equational_theories CONTRIBUTING.md](https://github.com/teorth/equational_theories/blob/main/CONTRIBUTING.md), [source tree](https://github.com/teorth/equational_theories/tree/main/equational_theories)
- Generated proof sets are to be reduced to the minimum required set — [equational_theories CONTRIBUTING.md](https://github.com/teorth/equational_theories/blob/main/CONTRIBUTING.md)
- `scripts/extract_implications.lean` extracts the "ground truth" of implication data from Lean for other scripts; `transitive_closure.rb`, `transitive_reduction.rb`, `generate_most_wanted_list.py`, `find_powerful_theorems.py` operate on it — [equational_theories README](https://github.com/teorth/equational_theories/blob/main/README.md)
- The dashboard has five status columns: explicitly true (10,657), implicitly true (8,167,622), explicitly false (586,925), implicitly false (13,268,432), no proof (0); "implicit" means derivable by reflexive-transitive closure of explicit Lean proofs. A second table counts conjectures among the unproved. The finite-magma graph still shows 2 with no proof and no conjecture — [ETP dashboard](https://teorth.github.io/equational_theories/dashboard/)
- The project paper reports all 22,028,942 edges determined by human and automated proofs, "all validated by the formal proof assistant language Lean" — [The Equational Theories Project, arXiv:2512.07087](https://arxiv.org/abs/2512.07087)
- README badge includes a live `progress_badge.svg` from the dashboard — [equational_theories README](https://github.com/teorth/equational_theories/blob/main/README.md)

**2025-26 provenance layer on top of blueprints**
- `formalization.yaml` (v0.4, schema at `mathlib-initiative/formalization.yaml`) is a repo-root self-report with `project`, `sources` (each with `relationship: formalizes|other`, `author_endorsement`), `classification`, `status` (`sorry_count`, `sorry_in_definitions`, `known_gaps`, `axioms`, per-`main_results` declaration/file/sorry_count/axioms/`comparator_config`/`literature_dependencies`), and `automation` (method `manual|copilot|agent|autonomous|other`, models, cost) — [Carleson formalization.yaml](https://github.com/fpvandoorn/carleson/blob/master/formalization.yaml), [formalization.yaml standard](https://github.com/mathlib-initiative/formalization.yaml)
- The standard deliberately does not duplicate what the repo already encodes (toolchain, pins, CI, history); it records provenance, intent, process and faithfulness — [formalization.yaml README](https://github.com/mathlib-initiative/formalization.yaml)
- Carleson's file distinguishes finished from unfinished headline results in the same list: `metric_carleson` sorry_count 0; `carleson_hunt` sorry_count 3 with `sorryAx` in its axioms and `comparator_config: "N/A"` — [Carleson formalization.yaml](https://github.com/fpvandoorn/carleson/blob/master/formalization.yaml)
- PFR's `PFRPalomar/Challenge.lean` states six headline theorems using only Lean core and Mathlib, with six deliberate `sorry`s; `Solution.lean` proves each from `PFR/`; `comparator.json` names the compared declarations. The README says this is the only place `sorry` occurs — [teorth/pfr README](https://github.com/teorth/pfr/blob/master/README.md)
- Palomar describes itself as a "Registry of Lean-verified mathematics" recording claims from fixed source versions, checked with Lean — [Palomar registry](https://palomar-registry.org)
- Comparator ("a trustworthy judge for Lean proofs") was merged into Lean core as `lake comparator` / `lake check` as of v4.35.0 — [leanprover/comparator README](https://github.com/leanprover/comparator)

### Inferences
- The blueprint encodes a four-step ladder per node, separately for statement and proof: not ready -> ready (all `\uses` done) -> formalized (`\leanok`) -> upstream (`\mathlibok`). "Ready" is computed from the graph, not asserted by hand; only `\leanok`, `\notready` and `\mathlibok` are manual.
- The weak point of the classic LaTeX blueprint is that `\leanok` is a human claim. The ecosystem's response is visible in the repos: `checkdecls` (names exist), then LeanArchitect / Verso Blueprint (status derived from Lean itself), then Comparator Challenge/Solution pairs (headline statement audited independently of project definitions).
- The Challenge/Solution split is a general pattern for "did the right theorem get formalized": restate the headline result in library-only vocabulary in a tiny file a human can audit, and prove it from the big development.
- Equational Theories shows how to run per-item status at scale: status is never hand-maintained; it is extracted from the Lean environment by attribute, closed under implication by script, and published as a dashboard.

### Gaps
- The dashboard counts were read on 2026-11-25; they sum to 4694^2 (including reflexive pairs), whereas the README's 22,028,942 excludes them. Not a conflict, but the two figures differ.
- I did not read the Verso Blueprint repo itself, nor confirm how far FLT's migration from the plasTeX blueprint has gone (the nested package currently lists one chapter).
- The purpose of FLT's `Assumptions/`, `KnownIn1980s/`, `Hacks/` and `Slop/` folders is unverified; only the names were observed. No primary text explaining them was fetched.
- LTE and sphere-eversion papers (Commelin/Topaz; Massot/van Doorn/Nash) were not retrieved; LTE findings rest on the README and repo tree.
- Tao's ETP blog posts were not re-read; ETP coordination detail comes from CONTRIBUTING.md, README, dashboard and the arXiv abstract.

## 3. The Stacks Project: permanent tags, Gerby, Kerodon

### Takeaway
Identity is a 4-character tag stored in one flat file `tags/tags` mapping `tag,full_label`; when a result moves or is relabelled only the right-hand side changes, and when a result is removed the line is commented out with a reason rather than deleted or reused. Gerby generalises this to any large LaTeX document, and Kerodon uses it.

### Cited Findings
- Tags "don't change even if the item moves within the text"; they cover definitions, lemmas, propositions, theorems, remarks, examples, exercises, situations, equations, sections and items — [Stacks: Tags explained](https://stacks.math.columbia.edu/tags)
- File format: one line per tag, e.g. `01MB,constructions-lemma-proj-scheme`, where the identifier is `<texfile>-<label>`. If the label changes or the lemma moves to another file, the identifier on that line is edited, but they "never change the tag" — [Stacks: Tags explained](https://stacks.math.columbia.edu/tags)
- If a result turns out wrong it may be removed, but the tag is kept with an explanation for its disappearance in the tags file — [Stacks: Tags explained](https://stacks.math.columbia.edu/tags)
- Tag alphabet: digits and capitals, lexicographic from 0000; the letter O was dropped after tag 04DO to avoid confusion with 0; the 302 earlier tags containing O remain because tags are constant — [Stacks: Tags explained](https://stacks.math.columbia.edu/tags)
- First 3026 tags were introduced 2009-05-16; new tags are assigned periodically by the maintainer using a script, so website, repo and text can be briefly out of sync — [Stacks: Tags explained](https://stacks.math.columbia.edu/tags)
- The live `tags/tags` file has about 21,580 lines (last tag observed `0HB3`). Retired tags stay as commented lines with a reason, e.g. `#Taken out as an exact duplicate of 00CR` above `#00DU,...`; moves are annotated, e.g. `# This section got moved to properties.tex` / `# This affects tags 01ZU, ...`; type changes too: `# Changed coherent-remark-base-complex into lemma` — [stacks-project tags/tags](https://github.com/stacks/stacks-project/blob/master/tags/tags)
- External citation form: `\cite[\href{https://stacks.math.columbia.edu/tag/0123}{Tag 0123}]{stacks-project}`; every tag has its own URL `/tag/XXXX` — [Stacks: Tags explained](https://stacks.math.columbia.edu/tags)
- Feedback is per tag: readers leave comments on the tag's page; contributions are also accepted as edited TeX by email or pull request — [Stacks: How to contribute](https://stacks.math.columbia.edu/contribute)
- Gerby states the problem it solves: in a large, regularly updated, externally referenced LaTeX document "the internal numbering changes often, making external references outdated"; a tag is permanently associated to a label via a separate tags file — [Gerby project](https://gerby-project.github.io/)
- Kerodon is "modeled on the Stacks project", maintained by Jacob Lurie, with infrastructure on Gerby (maintained by Pieter Belmans) — [Kerodon: About](https://kerodon.net/about)

### Inferences
- The design separates three things that most repos conflate: identity (tag), human name (LaTeX label), and location (file/number). Only identity is frozen; the other two are free to change because one small text file is the sole place the mapping lives.
- The tags file doubles as a tombstone ledger: retirement is an append-style comment, not a deletion, so every tag ever issued resolves to either a live item or a stated reason.
- Tags are assigned late and in batches by one maintainer's script, not at authoring time. New material exists untagged first; a tag signals it has entered the citable corpus.

### Gaps
- Per-tag history pages on the website (how a tag's statement changed over time) were not fetched; "tag history" is supported here only by the comments in the tags file and git history.
- The script that assigns tags and Gerby's README were not read (README URL 404); Gerby detail comes from its project page only.
- No numeric statistics page for Stacks (pages, tag counts) was fetched beyond the line count of the tags file.

## 4. Isabelle Archive of Formal Proofs

### Takeaway
The AFP is a refereed journal implemented as a repository: one directory per entry under `thys/`, one TOML file per entry under `metadata/entries/`, the released site frozen per Isabelle release, a development repo where maintainers keep every entry building, and a monotonicity rule that updates add material while non-monotone changes require a new entry.

### Cited Findings
- Organised "in the way of a scientific journal"; submissions are refereed; entries are tested and maintained continuously against the current stable Isabelle; older versions remain available — [AFP: About](https://www.isa-afp.org/about/)
- Statistics (fetched 2026-11-25): 1060 entries, 618 authors, ~336,000 lemmas, ~5,690,900 lines of code; most-used entry is List Index (used by 26 entries) — [AFP: Statistics](https://www.isa-afp.org/statistics/)
- Repo top level: `admin/ doc/ etc/ metadata/ thys/ tools/ web/`; `metadata/` holds `entries/ authors.toml licenses.toml release-dates releases.toml topics.toml`; an entry directory, e.g. `thys/Example-Submission/`, holds `ROOT`, theory files and `document/` — [afp-devel repository](https://foss.heptapod.net/isa-afp/afp-devel/)
- Entry metadata `metadata/entries/<name>.toml` fields: `title`, `date`, `topics` (hierarchical paths like `Mathematics/Analysis`), `abstract`, `license`, `note`, and tables `[authors]`, `[contributors]`, `[notify]`, `[history]` (`YYYY-MM-DD = "text"`), `[extra]`, `[related]` (`dois`, `pubs`); optional `statistics_ignore`. The data model is defined in Isabelle/Scala and editable via `isabelle afp_edit_metadata` — [AFP metadata README](https://foss.heptapod.net/isa-afp/afp-devel/-/blob/branch/default/metadata/README.md)
- Submission rules: no `sorry` or `back`; no `sledgehammer` or `smt_oracle` calls; `nitpick`/`quickcheck` calls must carry `expect`; only named lemmas carry attributes like `[simp]`; the Isabelle linter is run; steps over about 1 minute need a comment — [AFP: Submission](https://www.isa-afp.org/submission/)
- Each entry needs a `ROOT` with one session named after the entry, in chapter AFP, with all theories in a session; sessions must declare a timeout in multiples of 300 seconds; the entry must build a PDF on the current release — [AFP: Submission](https://www.isa-afp.org/submission/)
- Entries should cite the informal sources (textbooks, articles) the theories are based on — [AFP: Submission](https://www.isa-afp.org/submission/)
- Authors must agree to maintain the entry or nominate someone; the Isabelle team assists but cannot fully maintain the archive — [AFP: Submission](https://www.isa-afp.org/submission/)
- Release model: released entries always work with the latest stable Isabelle "and do not change"; maintainers evolve all entries against Isabelle development in `afp-devel`; at each Isabelle release the development version is frozen and becomes the front page; older versions, including the original submission, stay archived — [AFP: Submission, "Updating Entries"](https://www.isa-afp.org/submission/)
- Monotonicity: updates should add material without majorly modifying existing material; entries building on yours should not be affected; major non-monotone changes require "a completely new entry" describing its relation to the old one — [AFP: Submission, "Monotonicity"](https://www.isa-afp.org/submission/)
- Significant changes are recorded in entry metadata under `extra-history` — [AFP: Submission](https://www.isa-afp.org/submission/)
- Upstream path: authors are encouraged to flag parts suitable for the Isabelle distribution (`isabelle/src/HOL`), ideally isolated in a separately named theory such as `More_List` — [AFP: Submission](https://www.isa-afp.org/submission/)
- Entries are referenced by session-qualified imports, `imports "ABC.Some_ABC_Theory"`, after `isabelle components -u <afp>/thys`; each entry has a stable URL `isa-afp.org/entries/<Name>.html` and a BibTeX form with ISSN 2150-914x — [AFP: Help](https://www.isa-afp.org/help/)

### Inferences
- The AFP is the clearest precedent for per-result (per-entry) folders at scale, and it works because of three supports: metadata is kept out of the entry folder in a parallel `metadata/` tree with a typed schema; a central team continuously rebuilds everything; and the monotonicity rule makes entry names behave like stable identifiers.
- Supersession is handled by addition, not mutation: a breaking redesign becomes a new entry with a stated relation to the old one, and the old one keeps building.
- The `More_List` convention is the AFP's equivalent of `ForMathlib/`: stage upstream-bound material in a separately named file inside your own entry.

### Gaps
- The review workflow internals (how referees are assigned, acceptance rate) were not found on the pages read.
- No AFP paper (e.g. on mining or maintaining the archive) was retrieved; maintenance-cost claims are limited to what the submission page states.
- Whether `[related]` is used to link a superseding entry to its predecessor was not confirmed.

## 5. Metamath, Rocq/Coq, Formal Abstracts, Xena, Formalising Mathematics

### Takeaway
Metamath's set.mm has the most explicit in-file staging system: personal "mathboxes" as reviewed-lightly sandboxes, label suffixes (`OLD`, `ALT`, `ALTV`) and comment tags `(New usage is discouraged.)` / `(Proof modification is discouraged.)` that are machine-checked against a generated `discouraged` file. MathComp uses versioned deprecation attributes with a stated retention period.

### Cited Findings

**Metamath set.mm**
- Mathbox = a personal "sandbox of work that is visible to others"; mathbox changes still go through review but usually cursory, must still pass all verifiers, and should normally only be changed by the owner — [set.mm CONTRIBUTING.md](https://github.com/metamath/set.mm/blob/develop/CONTRIBUTING.md)
- Incomplete work: a claim temporarily stated as an axiom should say "Temporarily provided as axiom" and will generally only be accepted in a mathbox; proofs with unknown steps (`?`) are not accepted in the public database — [set.mm conventions](https://us.metamath.org/mpeuni/conventions.html)
- Promotion from mathbox to main is a named event ("an upgrade of a theorem from a Mathbox to the Main database") at which naming must be normalised to the general form — [set.mm conventions](https://us.metamath.org/mpeuni/conventions.html)
- `ALTV` suffix is reserved for variant statements in mathboxes, used temporarily while it is unclear which variant to keep; on moving to main a more explicit suffix must be chosen — [set.mm conventions](https://us.metamath.org/mpeuni/conventions.html)
- `OLD` suffix stages removal: the label is renamed with `OLD`, tagged with both discouragement tags plus "Obsolete version of ~ xxx as of dd-Mmm-yyyy.", placed after the main statement, and kept "for one year" — [set.mm conventions](https://us.metamath.org/mpeuni/conventions.html)
- `ALT` suffix marks an alternate proof that is shorter or clearer but uses more or stronger axioms — [set.mm conventions](https://us.metamath.org/mpeuni/conventions.html)
- `(New usage is discouraged.)` restricts later theorems from depending on a statement; `(Proof modification is discouraged.)` protects a proof kept for its technique — [set.mm conventions](https://us.metamath.org/mpeuni/conventions.html)
- Enforcement: usage and proof lengths of tagged statements are stored in a file `discouraged` (and `iset-discouraged`); CI fails if it does not exactly match the regenerated file; reviewers must examine any commit that changes it — [set.mm CONTRIBUTING.md](https://github.com/metamath/set.mm/blob/develop/CONTRIBUTING.md)
- Every statement carries dated attribution in its comment, e.g. "(Contributed by ..., 27-Dec-2016.)" and "(Revised by ..., 23-Oct-2025.)"; verifiers enforce a name and date on each new theorem — [set.mm conventions](https://us.metamath.org/mpeuni/conventions.html), [set.mm CONTRIBUTING.md](https://github.com/metamath/set.mm/blob/develop/CONTRIBUTING.md)
- Merge policy: must pass all verifiers; needs approval from a different existing contributor; bias toward "merge this now" with follow-up fixes; changes go to the `develop` branch — [set.mm CONTRIBUTING.md](https://github.com/metamath/set.mm/blob/develop/CONTRIBUTING.md)
- Pre-submission commands: `scripts/rewrap set.mm`, `verify markup */file_skip/top_date_skip`, `verify proof *`, optional `scripts/minimize label` — [set.mm CONTRIBUTING.md](https://github.com/metamath/set.mm/blob/develop/CONTRIBUTING.md)

**Rocq / Coq**
- MathComp deprecations use `#[deprecated(since="mathcomp x.x.x", use=foo_new)]`; warnings must be kept at least one release and the project tries to keep them at least two years; a changelog entry is required for breaking changes — [MathComp CONTRIBUTING.md](https://github.com/math-comp/math-comp/blob/master/CONTRIBUTING.md)
- rocq-community (formerly coq-community) exists for collaborative long-term maintenance of packages; a project can be hosted when its author has stopped maintaining it and a volunteer steps in, or when it has become collective work — [rocq-community manifesto](https://github.com/rocq-community/manifesto)

**Formal Abstracts**
- The repository README says the project is "in the design phase" and not actively seeking contributions — [formalabstracts README](https://github.com/formalabstracts/formalabstracts)

### Inferences
- set.mm is one monolithic file, so staging cannot be by directory; it is by section (mathboxes at the end) plus naming and comment tags. This shows that a staging ladder can be encoded entirely in identifiers and comments provided a checker enforces it. The `discouraged` snapshot file is a cheap, effective pattern: commit the generated summary, fail CI on drift, force review of any diff.
- Retention periods across ecosystems: mathlib 6 months, set.mm 1 year, MathComp one release minimum and 2 years target.

### Gaps
- Xena Project and the Formalising Mathematics course: no primary source was fetched; nothing reliable to report on their status or staging mechanisms.
- Rocq opam ecosystem (opam-coq-archive, Rocq Platform, release/extra-dev split): not fetched; no cited findings.
- Formal Abstracts: only the README was read; its intended statement-only data model was not examined, and the README may be stale.
- How set.mm records label renames for downstream users (a changes list) was not found on the pages read.

## 6. Flyspeck and proofs combining formal text with large computation

### Takeaway
Flyspeck isolates each computational part as a named hypothesis of an intermediate "main statement" (`tame_classification a /\ good_linear_programming_results a /\ the_nonlinear_inequalities ==> the_kepler_conjecture`), discharges each in its own directory and proof-assistant sessions, and recombines them by a hash-checked import; certificates (the graph archive, LP dual solutions) are computed once by untrusted code, saved to files, and checked formally.

### Cited Findings
- Directory roles: `text_formalization/` (main proof scripts, follows the book), `formal_ineqs/` (nonlinear inequality verification), `formal_lp/` (linear programs), `formal_graph/` (tame graph classification, Isabelle; canonical copy is the AFP entry Flyspeck-Tame), `azure/` (cloud runs of nonlinear inequalities), `informal_code/` (the original informal programs, "not required for the flyspeck project"), `legacy/` ("dead code"), `kepler_tex/` (book source) — [flyspeck README](https://github.com/flyspeck/flyspeck)
- `text_formalization/` mirrors the informal text chapter by chapter with numbered folders `trigonometry/ volume/ hypermap/ fan/ packing/ local/ tame/`, plus `build/`, `general/`, `nonlinear/`, `logs/` — [text_formalization/README](https://github.com/flyspeck/flyspeck/blob/master/text_formalization/README)
- Named audit entry points: `general/the_kepler_conjecture.hl` (final theorem), `general/the_main_statement.hl` (reduced form avoiding the LP and nonlinear parts), `general/audit_formal_proof.hl` (summary of files referenced in the paper), `nonlinear/mk_all_ineq.hl` (generates `|- the_nonlinear_inequalities`); two build drivers `build/build.hl` and the more cautious `build/strictbuild.hl` — [text_formalization/README](https://github.com/flyspeck/flyspeck/blob/master/text_formalization/README)
- The paper's weaker main statement leaves the graph archive as a bound variable `a` and has the three computational claims as explicit hypotheses; it can be verified in about five hours on a 2 GHz CPU — [Hales et al., A formal proof of the Kepler conjecture, arXiv:1501.02155](https://arxiv.org/abs/1501.02155)
- Nonlinear inequalities: several hundred inequalities, domains partitioned into more than 23,000 pieces; about 5000 processor-hours on Azure (July-August 2014, 32 cores); rechecked at Radboud in October 2014 in about 9370 processor-hours with identical results — [arXiv:1501.02155](https://arxiv.org/abs/1501.02155)
- Combining sessions: each theorem with its history is put in canonical form, serialised to a string, and its MD5 hash saved; a modified HOL Light imports a theorem only if the matching hash is found; the pieces were reassembled to check none was overlooked — [arXiv:1501.02155](https://arxiv.org/abs/1501.02155)
- Linear programs: 43,078 LPs; dual solutions found by an unofficial external program, scaled to integers, saved to files, then loaded and checked with formal integer arithmetic in about 15 hours; generation time is excluded because certificates "need only be computed once" — [arXiv:1501.02155](https://arxiv.org/abs/1501.02155)
- Tame graphs: the "archive" is a computer-generated text file listing all tame graphs, importable by different parts of the proof; completeness of the archive is proved in Isabelle/HOL and published via the AFP — [arXiv:1501.02155](https://arxiv.org/abs/1501.02155)
- Auditing: scripts must be re-executed to confirm the claimed theorem; definitions must be checked against the common understanding of the statement; the paper asks whether "the right theorem" was formalized and whether unapproved axioms were added — [arXiv:1501.02155](https://arxiv.org/abs/1501.02155)
- The original repo is now superseded: a banner points to `hol-light-family/Flyspeck` as the maintained version for current OCaml and HOL Light; project completed 2014-08-10 — [flyspeck README](https://github.com/flyspeck/flyspeck)
- Modern Lean analogue: Equational Theories keeps generator source and reproduction README beside each generated proof family and marks outputs `linguist-generated` — [equational_theories CONTRIBUTING.md](https://github.com/teorth/equational_theories/blob/main/CONTRIBUTING.md)

### Inferences
- The durable pattern is "search is untrusted, checking is formal": expensive search runs once outside the prover and leaves a certificate file; the formal side only checks certificates. The certificate file is a first-class repo artifact with a name the theorem statement refers to.
- Making each computational claim a named proposition gives a cheap-to-recheck spine (hours) and expensive leaves (thousands of CPU-hours) that can be rerun independently and by different parties.
- Flyspeck keeps the informal programs (`informal_code/`) and dead code (`legacy/`) in clearly labelled quarantine folders rather than deleting them or mixing them with trusted text.
- Independent re-execution on different hardware with identical results was treated as part of the evidence, and its date and cost were recorded.

### Gaps
- Other computation-heavy formal proofs (four colour theorem in Coq, odd order theorem, Lean sphere packing, the `Generated/` layout of other Lean projects) were not researched.
- The paper text was machine-extracted from the PDF; figures quoted above were read from that extraction and should be rechecked against the PDF before being quoted verbatim.
- Layout of the maintained `hol-light-family/Flyspeck` fork was not examined.

## 7. Staging areas, per-result folders vs topic-organised libraries, and stated warnings

### Takeaway
Every mature project separates a strict, topic-organised, always-green core from a looser staging zone, and none stores a result's maturity as free prose next to the result; maturity is either implied by location, carried in a machine-checked marker, or computed and published on a dashboard. Per-result folders appear only for leaves (AFP entries, mathlib `Archive/`, generated proof families).

### Cited Findings
- Staging zones observed: mathlib PR branches on forks plus `Wanted/`; downstream `ForMathlib/` / `ToMathlib/` / `Mathlib/` folders; set.mm mathboxes; AFP `afp-devel` versus the frozen release; mathlib `nightly-testing` versus `bump/v4.X.Y` versus `master` — [How to contribute](https://leanprover-community.github.io/contribute/how-to-contribute.html), [PFR/ tree](https://github.com/teorth/pfr/tree/master/PFR), [set.mm CONTRIBUTING.md](https://github.com/metamath/set.mm/blob/develop/CONTRIBUTING.md), [AFP: Submission](https://www.isa-afp.org/submission/), [Lean GitHub ecosystem](https://leanprover-community.github.io/contribute/tags_and_branches.html)
- Explicit asymmetry between staging and core: merging `bump/v4.X.0` into `nightly-testing` is always allowed "but not conversely", because bump changes are reviewed and nightly-testing changes may not be — [Lean GitHub ecosystem](https://leanprover-community.github.io/contribute/tags_and_branches.html)
- Mathlib on topic placement: when contributing a standalone formalization, put generally useful lemmas "in right place in mathlib" (the `Mathlib/` directory), not in the archive folder — [Archive/README.md](https://github.com/leanprover-community/mathlib4/blob/master/Archive/README.md)
- Mathlib on scope and speed: projects outside maintainers' expertise, or that want to move quickly, should be standalone repos depending on mathlib — [Contributing to mathlib](https://leanprover-community.github.io/contribute/index.html)
- Mathlib on PR size: many small, self-contained PRs; "the smaller the better" — [How to contribute](https://leanprover-community.github.io/contribute/how-to-contribute.html)
- Mathlib warning on breaking downstream: deleting, renaming or changing declarations can break downstream projects, hence mandatory dated deprecations — [Style guide, "Deprecation"](https://mathlib.org/contribute/style.html)
- AFP warning: free evolution of entries conflicts with archiving them as submitted and with a simple reader interface; resolved by release-synchronised freezing and the monotonicity rule — [AFP: Submission](https://www.isa-afp.org/submission/)
- AFP on interface stability: entries should be "mature enough not to require major changes to their interface" — [AFP: Submission](https://www.isa-afp.org/submission/)
- set.mm on review latency: prefer merging now with follow-up fixes to avoid lost ideas and merge conflicts; keep changes small and single-idea — [set.mm CONTRIBUTING.md](https://github.com/metamath/set.mm/blob/develop/CONTRIBUTING.md)
- set.mm on snapshot files: if the regenerated `discouraged` file is not inspected manually before commit, its purpose "is defeated" — [set.mm CONTRIBUTING.md](https://github.com/metamath/set.mm/blob/develop/CONTRIBUTING.md)
- Stacks/Gerby warning: numbering in a living document changes often and invalidates external references, hence tags — [Gerby project](https://gerby-project.github.io/)
- formalization.yaml warning against duplication: do not restate in metadata what the repo already encodes mechanically — [formalization.yaml README](https://github.com/mathlib-initiative/formalization.yaml)
- Generated content is segregated and reproducible: own directory, generator source, README, `linguist-generated` — [equational_theories CONTRIBUTING.md](https://github.com/teorth/equational_theories/blob/main/CONTRIBUTING.md)

### Inferences
Summary of where each project records maturity:

| Project | Stated only | Informally proved | Formalized | Upstream / final | Retired |
|---|---|---|---|---|---|
| mathlib | `Wanted/`, `proof_wanted` | (not tracked) | PR + labels, bors | on `master` in `Mathlib/` | `@[deprecated (since)]`, delete after 6 months |
| leanblueprint | node without `\leanok`; `\notready` | LaTeX proof present | `\leanok` on statement / on proof | `\mathlibok` | (none built in) |
| Equational Theories | `conjecture` | blueprint / paper | `@[equational_result]` theorem; dashboard explicit/implicit | n/a | generated sets minimised |
| Stacks | untagged text | tagged item | n/a | n/a | commented tag line with reason |
| AFP | n/a (no `sorry`) | cited source | accepted entry | flagged for `src/HOL` | new entry supersedes; old kept |
| set.mm | "Temporarily provided as axiom" in mathbox | n/a | mathbox theorem | main part | `OLD` suffix, 1 year |
| Flyspeck | named hypothesis of main statement | book chapter | per-directory discharge | combined theorem | `legacy/` |

- Common rules that recur across independent projects: (1) identity is a stable short name decoupled from location (Stacks tag, AFP entry name, Lean declaration name with deprecated alias, Metamath label with `OLD`); (2) retirement is staged and dated, never silent; (3) status claims are either machine-derived or machine-checked against the code; (4) the core is organised by topic and standalone results live only at the leaves; (5) tooling, tests, CI and scripts sit in sibling top-level directories with their own README, never inside the mathematical tree; (6) informal text is linked to formal code by explicit identifiers in both directions (`\lean{}` / `@[blueprint]`, README file-and-line links, source theorem numbers in file names like `thm95/`).
- No project examined tracks "informally proved but not yet formalized" inside the formal library itself; that state lives in the blueprint or the cited paper.

### Gaps
- No project document was found that argues explicitly against per-result folders; the preference for topic organisation is inferred from structure and from the Archive README.
- Paper-search tools (Lune, Consensus, alphaXiv, Emergent Mind) were not used; findings rest on primary project pages and two arXiv records. Semantic-Scholar-level literature on formal-library organisation (e.g. studies of mathlib or AFP maintenance) remains unsearched.
- Firecrawl credits ran out after the first batch, so later pages were fetched with plain HTTP and text-stripped; JavaScript-rendered pages (Palomar registry data, queueboard tables, GitHub project boards) were not readable.
