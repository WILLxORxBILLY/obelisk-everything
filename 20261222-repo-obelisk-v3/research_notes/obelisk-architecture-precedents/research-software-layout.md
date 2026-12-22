# Research-software repository layout: where scripts, tests, runtimes, environments and build tooling live relative to scientific content

Verification key used below. **[F]** = page fetched and read this session (2026-11-25). **[R]** = stated from prior knowledge of a well-known source; URL given but not re-fetched this session, so the writer should treat exact wording as unverified. Quotes are kept under 15 words.

## 1. Layout standards: what the main guides prescribe and where they agree

### Takeaway
Every guide separates four things at the top level: immutable inputs, reusable source code, generated outputs, and prose/documentation; almost all add a fifth, a root-level environment/build definition. They differ mainly on whether exploratory work gets its own named area and whether experiments are ordered by date or by topic.

### Cited Findings

**Noble 2009 (PLoS Comp Bio)**
- One root directory per project containing `data/` (fixed datasets), `results/` (experiments), `doc/` (one subdirectory per manuscript), `src/` (source), `bin/` (compiled binaries or scripts). [F] — [Noble 2009](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1000424)
- Top level is logical, but experiment directories under `results/` are chronological (year-month-day names, optional topic word); logical experiment names are called risky because the eventual structure differs from the plan. [F] — [Noble 2009](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1000424)
- A dated lab notebook lives at the root of `results/`; each experiment directory has a driver script (`runall`) that records every operation, uses relative paths, keeps all file names in one place, and is restartable. Failed experiments must record how failure was determined. [F] — [Noble 2009](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1000424)
- Guiding principle: an outsider should be able to "look at your computer files" and understand what was done and why. [F] — [Noble 2009](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1000424)

**Wilson et al. 2017, "Good enough practices"**
- Recommendations 4a-4f: one directory per project; `doc/` for manuscripts, documentation and electronic lab notebook; `data/` for raw data and metadata; `results/` for cleaned data, tables, figures; `src/` for all code, split into core analysis files and controller/driver scripts; `bin/` for compiled programs (omit if none); names reflect content, not sequence numbers or figure labels. [F] — [Wilson et al. 2017](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1005510)
- Example tree (Box 3): root `README`, `CITATION`, `LICENSE`, `requirements.txt`; `data/birds_count_table.csv`; `doc/notebook.md`, `doc/manuscript.md`, `doc/changelog.txt`; `results/summarized_results.csv`; `src/sightings_analysis.py`, `src/runall.py`. No tests directory in the example. [F] — [Wilson et al. 2017](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1005510)
- Raw data saved as generated and never overwritten (1a); every processing step recorded, ideally as scripts (1e); `runall.py` is the single controller for the whole analysis. Consistency of rule across projects is said to matter more than the specific location chosen. [F] — [Wilson et al. 2017](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1005510)
- Predecessor paper "Best Practices for Scientific Computing" (Wilson et al. 2014) covers automation, version control, testing and DRY. [R] — [Wilson et al. 2014](https://doi.org/10.1371/journal.pbio.1001745)

**Cookiecutter Data Science v2**
- Tree: `LICENSE`, `Makefile` (commands like `make data`, `make train`), `README.md`, `data/{external,interim,processed,raw}`, `docs/` (mkdocs), `models/`, `notebooks/` (named `1.0-jqp-initial-data-exploration`: number, initials, description), `pyproject.toml`, `references/` (data dictionaries, manuals), `reports/figures/`, `requirements.txt`, `setup.cfg`, and a source package `{{ module_name }}/` with `config.py`, `dataset.py`, `features.py`, `modeling/{train,predict}.py`, `plots.py`. `data/raw` is described as "The original, immutable data dump." [F] — [Cookiecutter Data Science](https://cookiecutter-data-science.drivendata.org/)
- The landing-page tree does not show a `tests/` directory. [F] — [Cookiecutter Data Science](https://cookiecutter-data-science.drivendata.org/)

**Scientific Python Development Guide**
- "All packages _should_ have a `src` folder", i.e. `src/<package>/`; reason given: without it, `pytest` can pick up the local tree instead of the installed package, which breaks for built components or package metadata. [F] — [Scientific Python: Simple packaging](https://learn.scientific-python.org/development/guides/packaging-simple/)
- Rule PY005: have a top-level `/tests` folder (recommended) and/or `src/<package>/tests`. Rule PY004: have a `docs/` folder. [F] — [Scientific Python: Simple packaging](https://learn.scientific-python.org/development/guides/packaging-simple/)
- Task runner (`noxfile.py`) recommended so new contributors can run things; typical sessions are lint, tests, docs, build; nox "prints what it is doing" and rebuilds a temporary environment each time. The guide warns a task runner can become "a crutch" that hides bad packaging, and says CI need not go through nox. [F] — [Scientific Python: Task runners](https://learn.scientific-python.org/development/guides/tasks/)

**pyOpenSci**
- Recommends, but does not require, src layout: root holds `CHANGELOG.md`, `CODE_OF_CONDUCT.md`, `CONTRIBUTING.md`, `LICENSE`, `README.md`, `pyproject.toml`; code in `src/myPackage/`; `docs/` and `tests/` are siblings of `src/`. [F] — [pyOpenSci package structure](https://www.pyopensci.org/python-package-guide/package-structure-code/python-package-structure.html)
- Stated reasons: tests then run against the installed package, and tests outside the package are not shipped in the wheel. NumPy, SciPy and Matplotlib are noted as flat-layout exceptions, attributed to compiled builds and migration cost. [F] — [pyOpenSci package structure](https://www.pyopensci.org/python-package-guide/package-structure-code/python-package-structure.html)
- Shipping tests inside the package is said to make sense in some cases (e.g. compiled code), run via `pytest --pyargs`. [F] — [pyOpenSci tests](https://www.pyopensci.org/python-package-guide/tests/index.html)

**pytest's own guidance**
- Two supported layouts. Tests outside application code: "often a good idea"; lets tests run against an installed copy. Tests inside the package: useful when there is "direct relation between tests and application modules" and tests should be distributed. Src layout is "strongly" suggested; `importlib` import mode recommended for new projects. [F] — [pytest Good Integration Practices](https://docs.pytest.org/en/stable/explanation/goodpractices.html)

**Julia + DrWatson.jl**
- Default scientific-project tree: `_research/` (WIP scripts, notes, alpha-state material; `_research/tmp/`), `data/{sims,exp_pro,exp_raw}` ("Immutable and add-only!"), `plots/`, `notebooks/`, `papers/`, `scripts/` (with `intro.jl`), `src/`, `test/runtests.jl`, `README.md`, `.gitignore`, `Manifest.toml` (exact versions), `Project.toml`. [F] — [DrWatson project setup](https://juliadynamics.github.io/DrWatson.jl/stable/project/)
- The src/scripts rule: if including a file produces anything (data, plots, console output) it belongs in `scripts/`; functionality used across files belongs in `src/`, which "should only contain files that define functions or types". [F] — [DrWatson project setup](https://juliadynamics.github.io/DrWatson.jl/stable/project/)
- Default `.gitignore` excludes `_research`, `data`, `plots`, `notebooks`. [F] — [DrWatson project setup](https://juliadynamics.github.io/DrWatson.jl/stable/project/)
- Standard Julia packages use `src/`, `test/runtests.jl`, `docs/`, `Project.toml`, with test-only dependencies declared separately. [R] — [Pkg.jl: Creating packages](https://pkgdocs.julialang.org/v1/creating-packages/)

**Research compendium (Marwick, Boettiger, Mullen 2018), rrtools, The Turing Way**
- Turing Way states three principles: conventional folder structure; data, methods and output kept clearly separate; computational environment specified. [F] — [The Turing Way: Research compendia](https://book.the-turing-way.org/reproducible-research/compendia)
- Basic compendium: `data/my_data.csv`, `analysis/my_script.R`, `DESCRIPTION`, `README.md`. Executable compendium: `CITATION`, `code/{analyse_data.R,clean_data.R}`, `data_clean/`, `data_raw/{datapackage.json,data_raw.csv}`, `Dockerfile`, `figures/`, `LICENSE`, `Makefile`, `paper.Rmd`, `README.md`; the `Dockerfile` carries the environment, the `Makefile` the dependency graph. [F] — [The Turing Way: Research compendia](https://book.the-turing-way.org/reproducible-research/compendia)
- Marwick et al. propose reusing the R package skeleton (`DESCRIPTION`, `R/`, `man/`, `tests/`) as the compendium container, with paper and data under `analysis/`. [R] — [Marwick, Boettiger, Mullen 2018](https://doi.org/10.1080/00031305.2017.1375986)
- rrtools generates `analysis/paper/paper.Rmd`, `analysis/data/raw_data/`, `analysis/data/derived_data/`, `analysis/figures/`, `analysis/templates/`, plus `R/`, `DESCRIPTION`, optional `Dockerfile`. [R] — [rrtools](https://github.com/benmarwick/rrtools)

**Kedro**
- Tree: `conf/` (configuration), `data/` (local, not version-controlled), `docs/`, `notebooks/` (experimentation "before code moves to src"), `src/`, `tests/` (unit and integration), `pyproject.toml`, `requirements.txt`. `conf/base/` holds shared `catalog.yml`, `parameters.yml`, `logging.yml`; `conf/local/` holds git-ignored `credentials.yml`. [F] — [Kedro concepts](https://docs.kedro.org/en/stable/get_started/kedro_concepts.html)

**DataLad YODA principles**
- P1 "One thing, one dataset"; P2 record where inputs came from and where they are; P3 record what was done and with what. [F] — [DataLad Handbook: YODA](https://handbook.datalad.org/en/latest/basics/101-127-yoda.html)
- Example layout: `ci/`, `code/` (with `code/tests/`), `docs/{build,source}`, `envs/` (container images), `inputs/data/<dataset>/` (never modified by analyses), a named results directory, and root `CHANGELOG.md`, `HOWTO.md`, `README.md`. A generic `outputs/` name is discouraged because the dataset may become another project's input. [F] — [DataLad Handbook: YODA](https://handbook.datalad.org/en/latest/basics/101-127-yoda.html)

**Snakemake**
- Recommended distribution layout: `workflow/` containing `Snakefile`, `rules/`, `envs/`, `scripts/`, `notebooks/`, `report/`; with `config/`, `results/`, `resources/` as siblings. [R] — [Snakemake: Distribution and reproducibility](https://snakemake.readthedocs.io/en/stable/snakefiles/deployment.html)

**Sandve et al. 2013, Ten Simple Rules**
- Rules include: track how every result was produced; version-control all custom scripts; record intermediate results; note random seeds; store raw data behind plots; connect textual statements to underlying results. [R] — [Sandve et al. 2013](https://doi.org/10.1371/journal.pcbi.1003285)

### Inferences
- Points of agreement across Noble, Wilson, CCDS, DrWatson, Turing Way, Kedro, YODA: (a) raw inputs are immutable and physically separate from derived outputs; (b) reusable functions live in one importable place (`src/` or a package) and anything that *produces* output lives elsewhere (`scripts/`, `analysis/`, `notebooks/`, dated `results/` dirs); (c) the environment definition sits at the repository root; (d) there is exactly one obvious "run everything" entry point (`runall`, `Makefile`, `Snakefile`, `noxfile.py`).
- DrWatson's "does including it produce output?" test is the crispest published rule for deciding library versus experiment script.
- Only DrWatson (`_research/`) and CCDS/Kedro (`notebooks/`) name a space for unfinished work, and DrWatson git-ignores it by default; other guides fold exploration into dated results directories.
- Prose content placement varies: `doc/` (Noble, Wilson), `papers/` (DrWatson), `analysis/paper/` (rrtools), `references/` + `reports/` (CCDS). None of these guides treats prose as the primary, governing content of the repository; they are all code-or-data-first.

### Gaps
- "Research Software Engineering with Python" (Irving et al.) was not fetched; its project-structure chapter is believed to follow Noble (`bin/`, `data/`, `results/`, `docs/`, `Makefile`) but I could not confirm exact names. Source to check: [py-rse](https://third-bit.com/py-rse/).
- Marwick et al. and rrtools trees are from memory (PeerJ preprint returned HTTP 403).
- CCDS v2 option for scaffolding `tests/` was not confirmed from the page read.

## 2. Packaging and provenance: how a result's origin is recorded

### Takeaway
Provenance is recorded by a small machine-readable file placed next to the artefact (or at the repo root) that binds outputs to the exact inputs, command, parameters and environment by content hash; the tools differ only in scope (one stage, one run, one whole crate).

### Cited Findings
- **RO-Crate 1.2**: an attached crate is a directory whose root MUST contain `ro-crate-metadata.json`; MAY contain `ro-crate-preview.html` and `ro-crate-preview_files/`; payload files sit beside or below it. A detached crate is a standalone metadata document, file name `${prefix}-ro-crate-metadata.json`, whose data entities are all web-based. [F] — [RO-Crate 1.2 structure](https://www.researchobject.org/ro-crate/specification/1.2/structure.html)
- **Workflow Run RO-Crate**: three profiles of increasing granularity: Process Run Crate (one or more tool executions), Workflow Run Crate (execution driven by a workflow), Provenance Run Crate (adds internal per-step detail). [F] — [Workflow Run RO-Crate profiles](https://www.researchobject.org/workflow-run-crate/profiles/)
- **DVC**: `dvc.yaml` stages declare `cmd`, `deps`, `params`, `outs`, `metrics`; `dvc.lock` records a content hash (`md5`, `etag` or `checksum`) for each dependency and output plus full parameter keys and values; default parameter file is `params.yaml`. [F] — [DVC: dvc.yaml files](https://dvc.org/doc/user-guide/project-structure/dvcyaml-files)
- DVC stores file contents in a content-addressed cache under `.dvc/cache`. [R] — [DVC internal files](https://dvc.org/doc/user-guide/project-structure/internal-files)
- **DataLad**: `datalad run` writes into dataset history which output was generated, when, by whom, from which inputs, with which command; `datalad containers-run` adds the software environment. [F] — [DataLad Handbook: YODA](https://handbook.datalad.org/en/latest/basics/101-127-yoda.html)
- **DrWatson**: results can be tagged with the git commit id (`tag!`, `tagsave`, `produce_or_load`, `gitdescribe`) so a result is reproduced by resetting to that commit. [F] — [DrWatson project setup](https://juliadynamics.github.io/DrWatson.jl/stable/project/)
- **REANA** (CERN): `reana.yaml` has top-level `version`, `inputs`, `workflow`, `outputs`, `workspace`, structured around four questions: input data, analysis code, computing environment, computational steps. Workflow may be CWL, Yadage, Snakemake (`Snakefile`) or serial. [F] — [REANA reana.yaml reference](https://docs.reana.io/reference/reana-yaml/)
- **Lockfiles in practice**: PennyLane ships `uv.lock` at root; Qiskit ships `Cargo.lock`, `constraints.txt`, `rust-toolchain.toml`; the Equational Theories project ships `lake-manifest.json`, `lean-toolchain`, `flake.nix`, `flake.lock`, `requirements.in`/`requirements.txt`; TeNPy ships `environment.yml`. [F] — [PennyLane](https://github.com/PennyLaneAI/pennylane); [Qiskit](https://github.com/Qiskit/qiskit); [equational_theories](https://github.com/teorth/equational_theories); [TeNPy](https://github.com/tenpy/tenpy)
- **FAIR4RS** (Barker et al. 2022): F1.1 components at different granularity get distinct identifiers; F1.2 different versions get distinct identifiers; R1.2 software has detailed provenance; R2 software includes qualified references to other software; R3 meets community standards. [R] — [Barker et al. 2022](https://doi.org/10.1038/s41597-022-01710-x)
- **Citation/metadata files at repo root**: `CITATION.cff` and `codemeta.json`. Observed in the wild: `CITATION.cff` in equational_theories; `CITATION.bib` in QuTiP and Qiskit. [R for specs, F for repos] — [Citation File Format](https://citation-file-format.github.io/); [CodeMeta](https://codemeta.github.io/); [equational_theories](https://github.com/teorth/equational_theories); [QuTiP](https://github.com/qutip/qutip)
- **fair-software.eu** five recommendations: public repository with version control, licence, community registry, citation enablement, quality checklist. [R] — [fair-software.eu](https://fair-software.eu/)
- **Software Heritage**: archives source and issues intrinsic content-derived identifiers (SWHIDs) for files, directories, revisions, snapshots. [R] — [SWHID](https://www.swhid.org/)
- **Guix / Nix**: bit-level environment pinning via `channels.scm` + `manifest.scm` with `guix time-machine`, or `flake.nix` + `flake.lock`. [R] — [Guix manual: time-machine](https://guix.gnu.org/manual/en/html_node/Invoking-guix-time_002dmachine.html)
- **pixi / uv / conda-lock**: manifest plus solver-produced lockfile (`pixi.toml` + `pixi.lock`; `pyproject.toml` + `uv.lock`). [R] — [pixi](https://pixi.sh/latest/); [uv](https://docs.astral.sh/uv/); [conda-lock](https://github.com/conda/conda-lock)

### Inferences
- The common provenance record has five fields: inputs (hashed), code version (commit or SWHID), parameters (keys and values), environment (lockfile hash or container digest), command. `dvc.lock`, a DataLad run record, a Provenance Run Crate and `reana.yaml` are four serialisations of the same tuple.
- Environment definitions are uniformly root-level files, never inside the scientific content directories; YODA is the only guide that gives environments their own directory (`envs/`).
- `ro-crate-metadata.json` is the only widely adopted format designed to wrap an arbitrary existing directory without moving files, so it can be added to a per-experiment folder after the fact.

### Gaps
- Pachyderm, Whole Tale, Code Ocean capsule layout (believed `/code`, `/data`, `/results`, `/environment`, `/metadata`) and Nextflow/nf-core layout were not fetched; no claims made.
- Which engines emit Workflow Run RO-Crate was not stated on the page read.
- FAIR4RS wording is from memory (Nature page required a login redirect).
- SWHID's ISO standardisation status was not verified.

## 3. Monorepo vs polyrepo; one-folder-per-experiment vs library-plus-experiments

### Takeaway
Published guidance is thin; observed practice splits into "one independent directory per paper" monorepos with no shared code (Google Research) and "installable library repo plus separate tutorial/benchmark repos" (QuTiP, PennyLane). The only explicit written rule found for where shared code goes is DrWatson's src-versus-scripts test.

### Cited Findings
- google-research/google-research README advises downloading only the subdirectory needed and says nothing about shared libraries; the listing is per-project folders. [F] — [google-research](https://github.com/google-research/google-research)
- Noble: experiments are separate dated directories under one project root, each with its own driver script; shared code sits in project-level `src/`/`bin/`. [F] — [Noble 2009](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1000424)
- DrWatson: scripts "use the `src` folder for their base code"; anything reused across pipelines goes to `src`. [F] — [DrWatson project setup](https://juliadynamics.github.io/DrWatson.jl/stable/project/)
- Kedro: notebooks are for experimentation "before code moves to src". [F] — [Kedro concepts](https://docs.kedro.org/en/stable/get_started/kedro_concepts.html)
- YODA P1 argues for modular, separately versioned components (data, code, environments, results) linked by recorded provenance rather than one undifferentiated tree. [F] — [DataLad Handbook: YODA](https://handbook.datalad.org/en/latest/basics/101-127-yoda.html)
- Wilson 2017: divide projects "by overlap in data and code"; consistency of the rule matters more than location. [F] — [Wilson et al. 2017](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1005510)
- QuTiP keeps tutorials in a separate repository (`qutip/qutip-tutorials`); the core repo holds only `qutip/`, `doc/`, `tools/`. [F] — [QuTiP](https://github.com/qutip/qutip)
- PennyLane core repo holds `pennylane/`, `tests/`, `doc/`; demos are hosted externally via pennylane.ai. It also carries `tach.toml` (a module-boundary enforcement config) at root. [F] — [PennyLane](https://github.com/PennyLaneAI/pennylane)
- The Equational Theories project (a Polymath-style collaboration) is a single repo holding Lean source, `blueprint/`, `data/`, `scripts/`, `tools/`, `paper/`, `commentary/`, `home_page/`. [F] — [equational_theories](https://github.com/teorth/equational_theories)

### Inferences
- Per-paper monorepos (Google Research style) accept copy-paste divergence as the price of each paper's code being frozen and independent; library-centric projects forbid it by making the library an installed dependency of every example.
- The mechanism that actually prevents divergence in the guides is installation: with src layout, experiment scripts can only `import` the library, not reach into it by path, which removes the incentive to copy.
- A mixed-content research repo most closely matches DrWatson/Noble (one project, shared `src`, many experiment directories) rather than either pure pattern.

### Gaps
- I found no reliable primary source this session describing internal repository conventions at DeepMind, FAIR (Meta), the Allen Institute, the Flatiron Institute or LIGO. Public observation only: these organisations publish many per-project repos; no written layout policy was located. CERN's approach is covered via REANA above; CERN Analysis Preservation itself was not fetched ([portal](https://analysispreservation.cern.ch/)).
- No published empirical study comparing copy-paste divergence under the two layouts was found.

## 4. Computer-assisted proofs and numerical certificates

### Takeaway
The strongest precedent is a strict split between an untrusted finder (search, floating-point optimisation, SAT solver, external LP solver) and a small trusted checker that re-validates an emitted certificate; mature projects put the two in separately named directories and label the untrusted part as not required for the proof.

### Cited Findings
- **Flyspeck** top level: `text_formalization/` (main proof scripts; build files in `text_formalization/build/`), `formal_ineqs/` (formal verification of nonlinear inequalities), `formal_lp/` (formal verification of linear programs), `formal_graph/` (tame-graph classification in Isabelle, mirrored from the Archive of Formal Proofs), `azure/` (the cloud run that first verified the inequalities), `informal_code/`, `jHOLLight/`, `kepler_tex/` (LaTeX of the book "Dense Sphere Packings"), `legacy/`, `usr/`, plus `INSTALL.md`, `load_flyspeck.ml`. [F] — [flyspeck/flyspeck](https://github.com/flyspeck/flyspeck)
- Flyspeck README says `informal_code/` files "are not required for the flyspeck project", and `legacy/` is dead code to ignore. The book source that the formalisation follows lives in the same repo as the proof scripts. [F] — [flyspeck/flyspeck](https://github.com/flyspeck/flyspeck)
- Formal proof paper: Hales et al., "A formal proof of the Kepler conjecture" (HOL Light + Isabelle). [R] — [arXiv:1501.02155](https://arxiv.org/abs/1501.02155)
- **Lorenz attractor**: Tucker's 2002 proof used interval arithmetic with directed rounding in an unverified C/C++ program; Immler later certified Tucker's computations with a formally verified ODE solver in Isabelle/HOL, and reports that Tucker had found and fixed bugs in the original code. [F via search summary] — [Immler, "A Verified ODE Solver and the Lorenz Attractor"](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC6044317/); [Tucker 2002](https://link.springer.com/doi/10.1007/s002080010018)
- **SAT certificates**: `cake_lpr` is a proof checker verified down to machine code in CakeML; its LPR format is backward compatible with LRAT; it validated the unsatisfiability proofs of SAT Competition 2020. Typical pipeline: solver emits DRAT, `drat-trim` elaborates to LRAT, verified checker re-validates against the CNF. [F via search summary] — [cake_lpr paper](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7984575/); [cake_lpr repo](https://github.com/tanyongkiam/cake_lpr)
- A 2026 arXiv paper notes `cake_lpr` exits 0 even on failed checks, so wrappers must look for the explicit success line. [F via search summary; secondary] — [arXiv:2607.14137](https://arxiv.org/pdf/2607.14137)
- **Chen-Hou blow-up**: Part II ("Rigorous Numerics") builds approximate solutions "with rigorous error control" and uses computer-assisted numerical integration to verify that constants from Part I satisfy the stability inequalities. The split is paper I = analysis reduced to finitely many inequalities, paper II = verified numerics. The arXiv abstract page lists no code link. [F] — [arXiv:2305.05660](https://arxiv.org/abs/2305.05660)
- Related blow-up work ships interval-arithmetic scripts as supplementary material using INTLAB (MATLAB); a 2026 Burgers-Hilbert paper points to a GitHub repo with Python/SageMath interval code. [F via search summary] — [arXiv:1905.06387](https://arxiv.org/pdf/1905.06387); [arXiv:2605.03920](https://arxiv.org/pdf/2605.03920)
- Survey of the method: Gómez-Serrano, "Computer-assisted proofs in PDE: a survey". [R] — [arXiv:1810.00745](https://arxiv.org/abs/1810.00745)
- **Equational Theories project**: README distinguishes proven assertions, which "will be verified in the proof assistant language Lean", from conjectured ones (human- or computer-generated, unchecked). A Lean script `extract_implications` reads the Lean files and its output is the "ground truth" for all other scripts; Python tools (e.g. `generate_z3_counterexample`, `find_powerful_theorems.py`) are search aids. `scripts/run_before_push` reproduces CI checks locally; build is `lake exe cache get` then `lake build`. [F] — [equational_theories](https://github.com/teorth/equational_theories)
- Libraries used for rigorous numerics: Arb/FLINT ball arithmetic, CAPD (C++), IntervalArithmetic.jl and RadiiPolynomial.jl (Julia), INTLAB (MATLAB). [R / search summary] — [FLINT Arb docs](https://flintlib.org/doc/arb.html); [CAPD](http://capd.ii.uj.edu.pl/); [IntervalArithmetic.jl](https://github.com/JuliaIntervals/IntervalArithmetic.jl)
- Exact rational sum-of-squares certificates obtained by rounding numerical SDP solutions: Peyrl and Parrilo 2008. [R] — [Peyrl & Parrilo](https://doi.org/10.1016/j.tcs.2008.09.025)
- Very large SAT certificate tied to a theorem statement: Boolean Pythagorean Triples (Heule, Kullmann, Marek), DRAT proof of about 200 TB. [R] — [arXiv:1605.00723](https://arxiv.org/abs/1605.00723)

### Inferences
- Recurring packaging pattern, by directory: (1) the human text (paper/blueprint) in-repo; (2) formal or rigorous checker code; (3) certificate data emitted by search; (4) search/finder code explicitly marked non-load-bearing. Flyspeck: `kepler_tex/`, `text_formalization/` + `formal_*`, (embedded), `informal_code/`. Equational Theories: `blueprint/` + `paper/`, `equational_theories/`, `data/`, `scripts/`.
- Tie to claims is made by making the checker's output the single source of truth: status tables are *generated from* the checked artefact (Equational Theories' `extract_implications`), never hand-maintained beside it.
- The Tucker/Immler history is the cautionary case: an unverified checker contained bugs, so "interval arithmetic was used" is weaker than "a small audited or formally verified checker re-ran it". Floating-point interval code occupies a middle tier between plain numerics and formal proof and should be labelled as such.
- In analysis papers (Chen-Hou) the tie is structural: the analytic paper reduces the theorem to a finite list of numbered inequalities and the numerics paper/code discharges exactly that list. A repository analogue is one checker script per numbered inequality or lemma.
- A checker's exit status is itself a trust surface (the `cake_lpr` exit-code caveat): harnesses should assert a positive success token, not absence of error.

### Gaps
- Code location and directory layout for Chen-Hou were not confirmed (not linked from the arXiv abstract page).
- Gabai-Meyerhoff-Milley and the classic Polymath project repositories were not examined; no claims made.
- No single published statement of "checker separate from finder" as a named principle was fetched; it is the de Bruijn-criterion / certifying-algorithms idea and is evidenced here by the SAT and Flyspeck practice rather than by a quoted definition.
- Tucker's original code availability could not be confirmed.

## 5. Quantum and field-theory modelling codebases

### Takeaway
All examined libraries keep the reference implementation in one package directory with tests either in a sibling top-level directory or inside the package, and push tutorials, demos and benchmarks out to separate directories or separate repositories.

### Cited Findings
- **QuTiP**: top level `qutip/` (package), `doc/`, `tools/`, `.github/`; files `pyproject.toml`, `meson.build`, `meson.options`, `VERSION`, `CITATION.bib`, `.coveragerc`. Tutorials live in separate repo `qutip/qutip-tutorials`. [F] — [QuTiP](https://github.com/qutip/qutip)
- QuTiP tests are inside the package at `qutip/tests/`. [R, not shown on the page fetched] — [qutip/tests](https://github.com/qutip/qutip/tree/master/qutip/tests)
- **Qiskit**: `qiskit/` (Python), `crates/` (Rust), `test/`, `docs/`, `releasenotes/`, `tools/`, `build_backend/`; files `tox.ini`, `.stestr.conf`, `asv.conf.json` (airspeed-velocity benchmarks), `Cargo.toml`, `Cargo.lock`, `constraints.txt`, `Makefile`, `pyproject.toml`. Tutorials are on an external documentation site. [F] — [Qiskit](https://github.com/Qiskit/qiskit)
- **PennyLane**: `pennylane/`, `tests/`, `doc/`; root `conftest.py`, `Makefile`, `pyproject.toml`, `setup.py`, `uv.lock`, `tach.toml`, `codecov.yml`. Demos hosted externally. [F] — [PennyLane](https://github.com/PennyLaneAI/pennylane)
- **TeNPy**: `tenpy/`, `tests/`, `examples/`, `toycodes/`, `notebooks/`, `doc/`; files `environment.yml`, `pyproject.toml`, `setup.py`, `compile.sh`. README describes toy codes that demonstrate TEBD and DMRG "in ~100 lines per file", as learning aids distinct from the library. [F] — [TeNPy](https://github.com/tenpy/tenpy)
- **Grid** (lattice QCD): `Grid/` (library), `HMC/`, `tests/`, `benchmarks/`, `BLAS_benchmark/`, `MPI_benchmark/`, `examples/`, `documentation/`, `scripts/`, `systems/`, `visualisation/`, `m4/`; build via `bootstrap.sh`, `configure.ac`, `Makefile.am`. Only tests at the root of `tests/` build by default; subdirectories via `make -C tests/<subdir> tests`. [F] — [Grid](https://github.com/paboyle/Grid)

### Inferences
- Tests-location tally from fetched pages: top-level sibling in Qiskit (`test/`), PennyLane, TeNPy, Grid (`tests/`); in-package for QuTiP (recalled). The compiled-extension project is the in-package one, matching pyOpenSci's stated exception.
- TeNPy's `toycodes/` is the clearest precedent for keeping a short, readable "reference" implementation of an algorithm beside, but separate from, the production implementation.
- Benchmarks are consistently a distinct area from correctness tests (Grid's three benchmark directories; Qiskit's asv config), which keeps performance numbers from being read as validation.
- Grid splits tests into a default-built core and opt-in subdirectories, a fast/full two-tier check.

### Gaps
- quimb, ITensor/ITensors.jl, Strawberry Fields and openQCD were not fetched; no layout claims made for them.
- No project page read gave a stated rationale for its tests location; reasons are only in the general guides (section 7).

## 6. Experiment protocol integrity: pre-registration, sealing, manifests

### Takeaway
The best-documented practices are (a) fix analysis decisions in writing before the held-out set is opened, and (b) make the benchmark harness, not the participant, enforce the rules through mandatory structured logs and automated compliance checkers. Cryptographic hash-commit sealing is used by individual recent papers but I found no community standard that mandates it.

### Cited Findings
- Hofman et al., "Pre-registration for Predictive Modeling": two-phase template; first set of questions answered before training, the rest after training/validation but before opening the test set, which is meant to be used "once and only once". [F via search summary] — [arXiv:2311.18807](https://arxiv.org/abs/2311.18807)
- Same paper: in a study of six ML PhD students, half described procedures that could compromise test estimates if not fully reported; authors caution there is "no guarantee" the described split is the one actually used. [F via search summary] — [arXiv:2311.18807](https://arxiv.org/abs/2311.18807)
- A 2026 template extends pre-registration to experiments with LLM agents. [F via search summary] — [arXiv:2606.11217](https://arxiv.org/pdf/2606.11217)
- A 2026 paper reports three pre-registrations, each committed before its test data were opened. [F via search summary] — [arXiv:2611.05577](https://arxiv.org/pdf/2611.05577)
- **MLPerf Training rules**: Closed division must match the reference implementation's preprocessing, model, training method and quality target; Open division relaxes these. [F] — [MLCommons training rules](https://github.com/mlcommons/training_policies/blob/master/training_rules.adoc)
- MLPerf: closed-division seeds must come from allowed sources and be logged via `mllog`; a package checker (including a seed checker) validates submissions; an RCP checker compares convergence against Reference Convergence Points; using `--rcp-bypass` triggers an audit. Where the verifier scripts and the written table differ, the verifier governs. [F] — [MLCommons training rules](https://github.com/mlcommons/training_policies/blob/master/training_rules.adoc)
- MLPerf: reviewers may demand complete untruncated logs and may order reruns with the same software and hyperparameters; `system.json` must match exactly across rounds for log resubmission; hyperparameter borrowing is allowed once per entry and as a whole group. [F] — [MLCommons training rules](https://github.com/mlcommons/training_policies/blob/master/training_rules.adoc)
- Manifest-per-stage: `dvc.lock` stores hashes of every dependency and output with parameter values, so changed inputs after the fact are detectable. [F] — [DVC: dvc.yaml files](https://dvc.org/doc/user-guide/project-structure/dvcyaml-files)
- Documentation artefacts for data and models: Datasheets for Datasets; Model Cards. [R] — [Gebru et al.](https://arxiv.org/abs/1803.09010); [Mitchell et al.](https://arxiv.org/abs/1810.03993)
- Experiment trackers record per-run parameters, metrics, artifacts and source version; Sacred additionally captures source files, dependencies, host info and seed per run. [R] — [MLflow tracking](https://mlflow.org/docs/latest/ml/tracking/); [Sacred](https://github.com/IDSIA/sacred)

### Inferences
- A hash-sealed protocol (commit a digest of the protocol and of the held-out data before scoring) directly addresses the weakness Hofman et al. name: a written pre-registration alone cannot show the described split was the one used. It is stricter than the cited community norms, not a departure from them.
- MLPerf's "verifier governs over the prose" rule is a precedent for making an executable checker, not a document, the authority on compliance.
- The MLPerf reference-implementation/closed-division structure parallels "runs claiming the implemented dynamics must use the canonical constructor": results are only comparable when produced through the designated reference path, and deviations go in a separately labelled division.
- The manifest-per-run pattern converges on: one file in the run's own directory, containing input hashes, parameter values, seed, code version, environment identity.

### Gaps
- No primary source fetched for Kaggle private-leaderboard mechanics; omitted.
- I found no NeurIPS/ICML results-blind or registered-report track confirmed by a primary source this session.
- No authoritative standard was found that prescribes cryptographic commitment of held-out data before evaluation; the practice is evidenced only by individual papers.
- MLPerf submission directory layout is defined in a separate submission-rules document not read here; only `system.json`, `scaling.json`, `package_checker_params` were named in the text read (final third of the rules page was not read).

## 7. Explicit answer: is tooling a separate top-level area, and are tests co-located or centralised?

### Takeaway
Yes on tooling: in every system examined, build, CI, task-runner and environment definitions are root-level files or a dedicated top-level directory (`tools/`, `scripts/`, `ci/`, `envs/`, `.github/`), never mixed into the scientific content directories. On tests: the dominant recommendation is centralised in a top-level `tests/` beside `src/`, with in-package tests as an accepted exception for compiled code or when tests should ship to users.

### Cited Findings
- Top-level tooling directories observed: QuTiP `tools/`; Qiskit `tools/`, `build_backend/`; Grid `scripts/`, `systems/`, `m4/`; Equational Theories `scripts/`, `tools/`, `docbuild/`; YODA `ci/`, `envs/`. [F] — [QuTiP](https://github.com/qutip/qutip); [Qiskit](https://github.com/Qiskit/qiskit); [Grid](https://github.com/paboyle/Grid); [equational_theories](https://github.com/teorth/equational_theories); [YODA](https://handbook.datalad.org/en/latest/basics/101-127-yoda.html)
- Root-level tooling files observed: `Makefile` (CCDS, Turing Way compendium, Qiskit, PennyLane), `noxfile.py` (Scientific Python), `tox.ini` (Qiskit), `pyproject.toml` (all Python projects), `Dockerfile` (Turing Way), `lakefile.toml`/`lean-toolchain` (Lean). [F] — [CCDS](https://cookiecutter-data-science.drivendata.org/); [Turing Way](https://book.the-turing-way.org/reproducible-research/compendia); [Scientific Python tasks](https://learn.scientific-python.org/development/guides/tasks/); [equational_theories](https://github.com/teorth/equational_theories)
- Stated reasons for centralised tests outside the package: tests exercise the *installed* package rather than the working tree; tests are not shipped in the wheel; separation is "often a good idea" with many functional tests. [F] — [Scientific Python packaging](https://learn.scientific-python.org/development/guides/packaging-simple/); [pyOpenSci structure](https://www.pyopensci.org/python-package-guide/package-structure-code/python-package-structure.html); [pytest good practices](https://docs.pytest.org/en/stable/explanation/goodpractices.html)
- Stated reasons for co-located/in-package tests: a direct relation between tests and modules and wanting to distribute tests with the application; useful for compiled code so users can validate their install with `pytest --pyargs`. [F] — [pytest good practices](https://docs.pytest.org/en/stable/explanation/goodpractices.html); [pyOpenSci tests](https://www.pyopensci.org/python-package-guide/tests/index.html)
- Scientific Python allows both at once: `/tests` and/or `src/<package>/tests`. [F] — [Scientific Python packaging](https://learn.scientific-python.org/development/guides/packaging-simple/)
- DrWatson: `test/` is explicitly "tests for `src`", i.e. tests cover the shared library, not the experiment scripts. YODA nests tests under the code they test (`code/tests/`). [F] — [DrWatson](https://juliadynamics.github.io/DrWatson.jl/stable/project/); [YODA](https://handbook.datalad.org/en/latest/basics/101-127-yoda.html)
- Stated reason for a single task-runner entry point: make it "easy and simple for new contributors to run things", with reproducible throwaway environments; caveat that it must not mask packaging faults. [F] — [Scientific Python tasks](https://learn.scientific-python.org/development/guides/tasks/)
- Wilson 2017's solo-researcher baseline omits a tests directory and unit tests, asking only for a small test dataset to confirm the program runs. [F] — [Wilson et al. 2017](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1005510)

### Inferences
- Two distinct kinds of "test" appear and are housed differently everywhere: (1) unit/regression tests of shared library code, centralised (`tests/`) or in-package; (2) per-experiment or per-claim verification scripts, which live with the experiment or certificate they check (Noble's per-experiment `runall`, Flyspeck's `formal_ineqs/`, per-lemma interval scripts). No guide recommends centralising the second kind.
- The reasons given for centralised tests are packaging reasons (installed-vs-local import, wheel size). They carry little weight for a repository that is never distributed as a wheel; there, co-location's "direct relation between tests and modules" argument is the operative one, and either choice is defensible so long as it is uniform (Wilson's consistency point).
- A layout consistent with all sources for a mixed knowledge-plus-code repository: prose/claims area(s); one importable shared library with its tests; an experiments area with one self-contained directory per run including its manifest; a formal-proof area with its own toolchain pin; a top-level tooling area holding the single check/seal entry points; environment manifest and lockfile at root.

### Gaps
- No source examined addresses a repository whose *governing* content is prose (definitions, decisions) with code subordinate to it; all precedents are code-first or data-first, so guidance on locking/hashing a prose foundation is by analogy to `dvc.lock`-style manifests only.
- Firecrawl quota ran out partway through; later pages were read through a summarising fetcher, so file lists marked [F] for GitHub repos reflect the default-branch listing as summarised and may omit entries behind "View all files".
