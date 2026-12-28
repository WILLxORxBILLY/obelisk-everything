# Hands-On Substrate Measurements & Exploratory Analysis of Un-Specced `v4` Tags

**Status:** Empirical Benchmark Record & Exploratory Design Notes  
**Important Scope Notice:**
1. **Fork 1 (Inner-Blanket Substrate) is OPEN.** The pre-rip-up `"Git+jj"` resolved spec is **retired** ([`../04-ledger/status-and-open-horizon.md`](../04-ledger/status-and-open-horizon.md) Column B). Both `Pijul CLI` (`1.0.0-beta.26`) and the post-cutoff native two-scope store ([`non-git-architecture-hypothesis.md`](non-git-architecture-hypothesis.md)) stay open as Fork 1 candidates alongside index-free bare Git plumbing as a concurrency baseline until an empirical multi-generation evolutionary-arc benchmark runs.
2. **The 12 tags in [`../../TAGS.md`](../../TAGS.md) are un-specced conceptual ideas, NOT invariants — and zero tag names enter the future pure-code repository until formally specified.** Section 2 records mathematical edge cases and anti-gaming findings for future specification passes.

---

## 1. Empirical VCS & Persistence Measurements (`git 2.50.1`, `jj 0.48.0`, `pijul 1.0.0-beta.26`)

All three systems were executed live on `arm64-apple-darwin24.6.0` (`pijul 1.0.0-beta.26` compiled from source against `libsodium` + `openssl`).

### 1.1 Static Two-Branch Tests & Why They Do Not Settle the Substrate Question
1. **Non-discriminating FP/FN tests:**
   - *Disjoint-file semantic break* (Branch A tightens domain `D_k <= 5.0` in `D_k.py`; Branch B sets output `7.0` in `e1.py`): merged cleanly with zero VCS conflict on **all three** (`git`, `jj`, `pijul`) while violating semantic domain closure.
   - *EOF import append* (Branch A and Branch B each append one `import` line to `FormalGen.lean`): produced a merge/order conflict on **all three**.
2. **Order-independence, timestamp audit & Git origin-layer split:**
   - **Pijul channel `State:` hashes ARE arrival-order independent:** Applying commuting changes `A` then `B` vs. `B` then `A` yielded identical channel state hash `4325W7DQ...` (and identical conflicted state hash `KTMYZW3J...` on colliding changes). *Caveat:* Individual Pijul **change hashes** still embed recording timestamps (a 1-second timestamp difference changed the patch hash `MFZAWT6V...` $\to$ `Y4Q6BPQN...`), and current `libpijul::change::ChangeHeader` stores authors and `jiff::Timestamp` (older Pijul used `chrono::Utc::now()`).
   - **Git origin-layer split (`blobs`/`trees` origin-free vs. `commits` origin-bearing):** Merging `A;B` vs. `B;A` in Git and `jj` produced distinct commit SHAs (`e39690ba` vs. `04ede92f`) with **identical Git tree SHA** (`cce569ee6d27cb3d2d49810ea1a0d374a2dfd9ab`). As verified in `obelisk-v3/.../C4-repository-substrate.md` (§1.6), Git `blob` and `tree` objects contain zero author, timestamp, or parent metadata; holding `GIT_AUTHOR_*` / `GIT_COMMITTER_*` constant via `git commit-tree` makes commit hashes a pure function of `(tree, parents, message)`.
3. **Operational & concurrency findings (why cells cannot share one worktree):**
   - **Shared-worktree Git lock failure under parallel load:** Because expressions wake concurrently with no global clock, 8 parallel workers doing working-tree `git add` + `git commit` failed `7/8` times on `.git/index.lock`. By contrast, **index-free bare Git object plumbing** (`git hash-object -w` + `git mktree` + per-cell `refs/cells/<uuid4>` `update-ref`), **`jj workspace add`**, and **concurrent Pijul channel forks** (`pijul fork ch_i` on Sanakirja's atomic CoW B-tree) all succeeded `8/8`.
   - **Frontier-crossing pattern (`pijul_hott_patch_theory_and_formalgen_session_transcript.md` Turn 5):** Keep fast inner-loop mutations in memory and **cross into the persistent substrate only at the verified frontier** to avoid per-micro-step VCS subprocess overhead.
   - **Pijul operational friction documented on macOS:** No official Homebrew bottle; `libsodium-sys v0.2.7` hard-enables `use-pkg-config`; headless `pijul record` / `pijul identity new` fails unless an SSH key is loaded in `ssh-agent`; `pijul git` is one-way import only; `pijul.toml` record hooks are local and revocable.
   - **`jj` colocation note:** Single 11 MB binary, native `.git` colocation, instant `op log` undo and first-class commit conflicts, *but* `jj` bypasses `.git/hooks/pre-commit`.

### 1.2 What Remains Untested (Why Only a Full Evolutionary Arc Decides Fork 1)
Static 2-branch tests do **not** exercise the four multi-generation dynamics where patch-set algebra vs. snapshot DAGs vs. typed causal-slot stores diverge:
1. **Selective counterfactual rollback (`plasticity` + unmasking):** Stripping an early adaptation $p_2$ exposed as a Shreesha–Levin mask *along with only its causal dependents* while preserving later independent adaptations $p_4, p_5$, without triggering Git's revert-of-merge resurrection trap, rebase SHA invalidation, or byte-context false dependencies (`Cannot unrecord`).
2. **Non-resurrecting conflict resolutions across reticulate `works/` assemblies:** Multiple channels pulling overlapping subsets of patches and conflict-resolution patches in permuted orders.
3. **Trajectory-order state convergence over 50–200+ churn steps.**
4. **Storage & conflict-graph scaling under sustained multi-agent load.**

### 1.3 Prior Art on Content-Addressed Semantic Graphs & Lineage IDs
- **Prior art surveyed:** Unison (alpha-equivalent AST hashing, language-locked), IPFS/IPLD (timestamp-free canonical DAG-CBOR/JSON CIDs), Nix (`/nix/store` immutable closures + movable profile symlinks), `homotopy.io` / Globular (Reutter & Vicary `arXiv:1901.10668`), `Catlab.jl` / AlgebraicJulia (Patterson, Lynch & Fairbanks `arXiv:2106.04703`), Darcs, and HoTT patch theory (Angiuli, Morehouse, Licata & Harper). None provides a cross-language 2-cell lens store out of the box.
- **`LawHash` vs. `StateHash` split (and why):** Mixing mutable internal state $s \in S$ into code/contract identity invalidates `PreservesScreen` certificates and `works/` DAG caches on every `coupledTick` step. Immutable **`LawHash`** (code + screen contract) must stay strictly separate from mutable **`StateHash`** (snapshot of $s \in S$).
- **Lineage ID hygiene:** Random 128-bit **RFC 9562 UUIDv4** carries 122 CSPRNG bits and **0 timestamp bits** (unlike ULID and UUIDv7, which embed 48-bit Unix millisecond timestamps, and unlike birth content-hashes, which collide on boilerplate germs).

---

## 2. Exploratory Findings on Un-Specced `v4` Ideas (`TAGS.md`, Vocabulary & `system/` vs. `works/`)

Recorded strictly as reference material for future specification passes. **Placement rules, meeting gates, and tag definitions remain un-specced.**

1. **Independence & overlap of the 12 worded tags (`obelisk-v3` `tags-cross-relation/X3-independence-check.md`):**
   - A hostile pairwise check over all 66 pairs of `TAGS.md` meanings found **`CLEAN 20, NOTE 39, TIED 7`** (`1-6` heritable–indexable, `1-9` heritable–localizable, `5-8` falsifiable–corrigible, `5-11` falsifiable–coaxial, `6-9` indexable–localizable, `7-8` parameterizable–corrigible, `7-10` parameterizable–covariant), establishing that **the 12 tags, as worded, are not pairwise independent** (`[mine]` reasoning on worded meanings; no expression ever tagged).
   - If a future tag spec computes tags from content ($\tau(c)$), Penn & Számadó (2020, *Biol. Rev.* 95:267–290) show index signals are reliable via causal tie rather than signal cost (signalling costs are *"neither sufficient nor necessary"*).
2. **Pitfalls caught in naive operationalizations of the 12 tags (Dec 8 exploratory audit):**
   - **`falsifiable` bug:** Testing $\exists y_{\mathrm{good}} \in D_y, y_{\mathrm{bad}} \notin D_y$ only checks $D_y \neq Y$; Popperian falsifiability requires an admissible forbidden dataset *inside* $D_x \times D_y$ unachievable across $\Theta$: $\inf_{\theta \in \Theta} \max_i |f(x_i; \theta) - y_i| > \tau$.
   - **`irreducible` bloat exploits:** Naive single-parameter `delta > 0` perturbation is bypassed by compensating bloat (`k*x + c1 - c2`) and `1e-12 * junk`; requires algebraic canonicalization + pairwise ablation against dimensionless relative tolerance $\tau_{\mathrm{rel}}$ + held-out MDL/BIC gain.
   - **`covariant` vs. `coherent` collapse:** If `coherent` already checks dimensional homogeneity, Buckingham's $\Pi$-theorem (1914) makes passive unit-rescaling automatic; `covariant` requires a faithful non-trivial frame/scale/symmetry group action + OOD transfer.
   - **`coaxial` dummy-commit gaming:** Requiring $K \ge 3$ historical commits penalizes exact first-try laws and invites cosmetic edits; multi-scale coarse-to-fine projection commutation ($\|\Pi(f_{\mathrm{fine}}) - f_{\mathrm{coarse}}\| \le \epsilon$) + Pareto non-regression avoids chronological history gates.
   - **`chiral` vs. achiral foundational laws & `Bend 1B` clash:** Under Kelvin (1904) and `TAGS.md` L97–110 (`chiral` = one of two mirror forms; non-invertible symmetries cf. Shao 2023 `arXiv:2308.00747`), parity-symmetric laws (Hooke's law, isotropic diffusion) are achiral. Note two distinct exploratory responses in the research archive:
     - *Exploratory placement note (`CoreMonotone-ChiralOptional`):* Keep `chiral` strictly mirror-broken and require only 2-of-3 column-4 tags (`{covariant, coaxial}`) for `foundational/`. *(Correction to earlier Dec 8 phrasing: `TAGS.md` L131 `"two or three tags per folder"` counts tags per folder and is **not** a placement rule; placement assortments are open, and `CoreMonotone-ChiralOptional` is exploratory only.)*
     - *Post-cutoff `Bend 1B` hypothesis ([`non-git-architecture-hypothesis.md`](non-git-architecture-hypothesis.md)):* Redefines `chiral` as parity-certified $\Phi$-eigencharacter admitting $\Phi = +1$ achiral laws. **This clashes directly with `TAGS.md` L97–110.** Because tags are un-specced ideas, **zero tag names enter the future pure-code repo until formally specified.**
3. **Tag-Graph Assortment & Random Share-Gate Arithmetic:**
   - **Random share-a-tag probabilities (`obelisk-v3` `C3-tag-graph.md`, S4 derived arithmetic):** Under random $k$-tag subsets of 12, two expressions share $\ge 1$ tag with probability **`0.08, 0.32, 0.62, 0.86, 0.97`** for $k = 1..5$, and **`~1.0`** for $k \ge 7$ — demonstrating without leaning on `obelisk-v6`'s `CellTouching.lean` that literal `"share ≥ 1 tag"` stops selecting as tags accumulate.
   - **Population-scale simulation (`meeting_gate_sim.py`, $N=500$):** Pure `indexable`-bit gating produces a cross-domain clique of **`22,791` edges** (`8.1%` same-port), whereas 0-cell port matching produces **`1,848` edges (`100%` same-port)**.
   - **Assortment literature:** Holland (*Hidden Order*, 1995), Riolo, Cohen & Axelrod (2001, *Nature* 414:441 — note transience: mutants within tolerance with small own tolerance establish a new cluster, checked `X2-20`), Roberts & Sherratt (2002, *Nature* 418:499), Traulsen & Nowak (2007, *PLoS ONE* 2:e270 — main condition **$b/c > 1 + 2u/v$**, as well as cultural-model $b/c > (K+1)/(K-1)$ with $K \gg 1$), Antal et al. (2009, *PNAS* 106:8597), and Crozier's paradox (*"the use of the mark destroys the mark"*, `[WEAK]` — `G4` lane-read only). All confirm assortment vanishes when $K_{\mathrm{eff}} = 1$.
4. **`system/` vs. `works/` & Retired-Word Precedents (`obelisk-v3` Archive Synthesis):**
   - OAIS (ISO 14721), Datomic/RFC standing-beside-immutable-records, Yadav (`arXiv:2606.26511`), and Lean 4's path-bound module imports motivate separating (a) append-only records + read-sealed holdouts (`system/`), (b) pinned immutable module stores + movable `current` aliases + recorded parameter-binding joins (`works/`, avoiding Ariane-5 context lock-in), and (c) epoch-frozen evaluator code outside expression write sets.
   - For retired labels `"proved"` and `"rulings"`, scoped contract-binding tuples and counterfactual `obstruction witness` records avoid ungrounded truth claims and judicial finality. *(Note: the pre-rip-up exploratory term `"reconciliation record"` for regime splits should be treated strictly as an exploratory concept and reconciled against Will's Nov 27 position `"there is no conflict. there is no 'resolution'"` — both competing expressions stay intact rather than being `"resolved"`.)*
