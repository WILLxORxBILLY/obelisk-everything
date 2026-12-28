> **Archival Note:** Full unabridged empirical/literature audit from the December 8, 2026 pre-rip-up research pass. Retired/stylized toy figures (`85.94%`, `NP-LLR AUC 0.991`, `1.9×`, `+62.0%` stem headline, `38×–96×`, `+20.9%/+27.2%`, `AUC 0.738`, `R_0=0`, `OOD MAE 0.953→0`), `reconciliation record` terminology, and pre-rip-up Dec 8 recommendations (`Git+jj`, `tags.tsv`, `One-Rule` hooks, `V-Cert`, `Option (c)` FEA/non-FEA dual track) are superseded or scoped by [`../../04-ledger/status-and-open-horizon.md`](../../04-ledger/status-and-open-horizon.md) Columns B & D.

# SUBSTRATE Track Audit Report (Contentions 1, 8, and Expression IDs from 7)

**Date:** 2026-12-08  
**Tested binaries:** `git 2.50.1 (Apple Git-155)`, `jj 0.48.0-7c41378f`, `pijul 1.0.0-beta.26` (compiled from source in scratch), `python3` stdlib.  
**Scope:** Strictly empirical and architectural evaluation of v4's substrate, `pijul_simplicial_audit.py`, timeless 0/1/2/$k$-cell storage + prior art, expression IDs, and minimal Day-1 toy stack + hooks.

---

## Executive Verdicts

| Question / Claim | Verdict | One-Line Resolution for v4 |
|---|---|---|
| 1. `pijul_simplicial_audit.py` "kill" of Pijul via FP/FN counterexamples | **FAILS** (as a Pijul-vs-Git discriminator); **HOLDS** only as a universal limit of text VCS | Both counterexamples reproduce identically on Git, `jj`, and Pijul. Drop Pijul for *operational/ecosystem/enforcement* reasons, not the audit's non-discriminating counterexample. |
| 2. Substrate choice (Git vs `jj` vs Pijul vs custom CAS) against v4's 7 requirements | **HOLDS-WITH-CORRECTION** (use **Git + optional colocated `jj` + derived canonical-JSON/SQLite index when typed cells arrive**) | Git is the canonical repo/transport layer; colocated `jj` holds mutable within-expression plastic work (`op log`, first-class conflicts); semantic state/cell identity lives in Git trees & canonical JSON hashes, never commit chains. |
| 3. Timeless content-addressed 0/1/2/$k$-cell store (vs existing prior art) | **HOLDS-WITH-CORRECTION** | No existing tool covers cross-language (Markdown/Python/Lean/fixture) typed boundary tiling. **Do not** build a separate SQLite primary store on Day 1: keep checked-in canonical files as sole truth and add a ~100–150 LOC *derived, rebuildable* cell index only once `indexable`/`localizable` ports and 2-cell plaquettes exist. |
| 4. Expression ID scheme (permanent, path-independent, non-temporal) | **HOLDS-WITH-CORRECTION** (split lineage ID vs content hash) | Use **random 128-bit UUIDv4** (RFC 9562 §5.4, 0 timestamp bits) for permanent `expr_id` + **canonical SHA-256** (`cell_hash` / Git tree hash) for timeless immutable snapshots. Explicitly ban UUIDv7, ULID, Pijul change hashes, and `jj` change-ids as `expr_id`. |
| 5. Enforcing the One Rule (`>= 1` semantic tag change per recorded event) | **HOLDS** (two-layer gate required) | Local Git `.githooks/pre-commit` (`tools/onerule.py --git-staged`) for fast feedback + non-bypassable remote `pre-receive` / GitHub Actions check over every commit on `main` (closes both `git --no-verify` and `jj` auto-snapshot hook bypass). |

---

## 1. Re-Examination of `pijul_simplicial_audit.py`'s "Kill" of Pijul

**VERDICT: FAILS as a discriminator between Pijul and Git (or `jj`); HOLDS only as a demonstration that no byte/line VCS provides typed-morphism semantics.**

### Evidence
1. `pijul_simplicial_audit.py` (`demo_pijul_categorical_mismatch()`, L20–75) never executes Pijul or Git—it simulates Pijul with `set.isdisjoint` (Counterexample A) and `eof_pred_A == eof_pred_B` (Counterexample B).
2. We executed the **exact same two counterexamples** live on `git 2.50.1`, `jj 0.48.0`, and `pijul 1.0.0-beta.26` (`scratch/substrate/exp_git`, `exp_jj`, `exp_pijul`):

| Counterexample | Git 2.50.1 | `jj 0.48.0` | Pijul `1.0.0-beta.26` | Discriminates Pijul from Git? |
|---|---|---|---|---|
| **A (FP):** Branch A tightens `D_k.py` (`y <= 5.0`); Branch B sets `e1.py` (`play -> 7.0`). Disjoint files. | Clean merge; `play(1)=7.0`, `in_Dk=False` | Clean merge (`D_k.py`/`e1.py`); `play(1)=7.0`, `in_Dk=False` | Clean `pijul apply`; `play(1)=7.0`, `in_Dk=False` | **NO** (all 3 identical) |
| **B (FN):** Branch A appends `import FormalGen.Bamboo` at EOF of `FormalGen.lean`; Branch B appends `import FormalGen.Sunflower` at EOF. | `CONFLICT (content): Merge conflict in FormalGen.lean` | `2-sided conflict` in `FormalGen.lean` (`rypknnvz`) | `Order conflict in "FormalGen.lean" starting on line 3` | **NO** (all 3 identical) |

3. **Additional factual correction to `obelisk_alpha_red_team_verdict.md`:** `pijul 1.0.0-beta.26` links `tree-sitter` and 15 language grammars, *but* inspection of `Cargo.lock` and `palimpsest-0.3.0/src/folds.rs` confirms `tree-sitter` is used **only for diff display folding** (`palimpsest`), NOT AST patch diffing. `pijul record --algorithm` offers only line-based `myers` (default), `patience`, and `histogram` (and there is no `tree-sitter-lean`).

### Correct Conclusion
- `pijul_simplicial_audit.py` establishes that **semantic domain preservation (`PreservesDomain`) and commutative module-set composition cannot be outsourced to any byte/line VCS**—not Pijul, not Git, not `jj`.
- The real difference between Pijul and Git/`jj` lies elsewhere:
  - **Where Pijul genuinely beats Git/`jj`:** Order-independent channel `State` hashes (verified below: `A` then `B` and `B` then `A` yield identical `State:` hashes even with unresolved conflicts) and non-resurrecting conflict resolutions.
  - **Why Git + colocated `jj` still wins for v4:** macOS/agent friction, Lean `lake` + GitHub interop, non-bypassable server-side One Rule enforcement, and the fact that v4's architecture ("two stay two", flat expression folders, algebraic `works/`) does **not** perform cross-expression text merges anyway.

---

## 2. Hands-On Substrate Evaluation Against v4's 7 Requirements

**VERDICT: HOLDS-WITH-CORRECTION — Use Git + optional colocated `jj` as the file/transport/plasticity substrate; keep semantic state/cell identity strictly on origin-free, order-independent hashes (Git trees / canonical JSON).**

### Hands-On Evidence (`git 2.50.1`, `jj 0.48.0`, `pijul 1.0.0-beta.26`)

1. **macOS Install & Agent-Workflow Friction:**
   - **Git (`2.50.1`):** Pre-installed (`/usr/bin/git`), zero setup.
   - **`jj` (`0.48.0`):** Single 11.1 MB prebuilt arm64 tarball (`bin/jj`, 30.2 MB unpacked), 0 build time, 0 native dependencies, works headless with a 4-line `jjconfig.toml`, natively colocates with `.git` (`jj git init --colocate`).
   - **Pijul (`1.0.0-beta.26`):** Still beta; no official Homebrew formula (`https://pijul.org/manual/installing.html` directs macOS users to `brew install llvm libsodium openssl xxhash zstd` + `rustup` + `cargo install pijul --version "~1.0.0-beta"`). In our clean test (`dl/pijul_build.log`):
     - Requires Rust toolchain (191 MB tarball), `cmake`, `openssl@4`, `libsodium`, and `pkg-config`.
     - `libsodium-sys v0.2.7` hard-enables `feature = "use-pkg-config"` (`build.rs:31`), so passing `SODIUM_LIB_DIR` panics (`SODIUM_LIB_DIR is incompatible with SODIUM_USE_PKG_CONFIG`), and missing `pkg-config` aborts after `46.85s` (`dl/pijul_build.log`).
     - Only succeeded after compiling `libsodium` from source + writing a custom `pkg-config` shim, taking an additional `2m22.70s` (`416.66s` user CPU across ~300 crates, with 2 yanked crates in `Cargo.lock`: `chacha20 v0.10.1`, `pin-project-lite v0.2.17`).
     - **Headless agent failure:** Both `pijul record -a --author t` and `pijul identity new testid --no-link` failed in a headless shell with `Error: No SSH keys in agent; add one with ssh-add then run pijul identity new` (and `identity new` exited `0` despite failing!). Required injecting an `ed25519` key into `ssh-agent` before any local record worked.
     - **GitHub & Lean `lake` interop:** `pijul git --help` confirms `pijul git` is **one-way import only** (`Imports a git repository into pijul`). Lean `lake` (`obelisk-v6/lakefile.toml`) fetches dependencies by Git URL + commit rev; using Pijul requires maintaining a separate export mirror to GitHub.

2. **Order Independence & Timelessness (`no global finite time axis`):**
   - **Pijul `State:` hash IS order-independent:**
     - Clean pushout: `chan_ab` (`apply A` then `apply B`) and `chan_ba` (`apply B` then `apply A`) produced the **exact same state hash**: `4325W7DQGBPZBQI2VLXHZ6EV6DSZ3BHUCWGSFR63G6HD2P3GWBIAC`.
     - With unresolved conflict (`A_lean` + `B_lean` vs `B_lean` + `A_lean`): both channels still produced the **exact same state hash**: `KTMYZW3JETH2SZCKMYI577VEH5MXWI4SMFJTGQPWW3JVBXJMDGDAC`.
     - **Critical caveat:** Pijul **change hashes are NOT timeless!** Recording the exact same diff 1 second apart (`--timestamp 2026-01-01T00:00:10Z` vs `11Z`) produced **different change hashes**: `MFZAWT6V...` vs `Y4Q6BPQN...`. Only the channel state hash is order-invariant over already-recorded changes.
   - **Git & `jj` commits are order- and time-dependent; Git TREES are order-, author-, and time-independent:**
     - Git disjoint merges `m_AB` vs `m_BA`: different commit hashes (`e39690ba...` vs `04ede92f...`), **identical tree hash** (`cce569ee6d27cb3d2d49810ea1a0d374a2dfd9ab`).
     - `jj` disjoint merges `AB` (`jj new A B`) vs `BA` (`jj new B A`): different commit IDs (`7166df13...` vs `72d707c0...`), **identical Git tree hash** (`60513794a6982a0aae6d63c2e5ec7dbec29914bb`).
     - As also verified in `obelisk-v3/.../C4-repository-substrate.md` (§1.6), Git blobs and trees contain zero author, parent, or timestamp metadata.

3. **Within-Expression Plastic Work & First-Class Conflicts (`jj`):**
   - Editing a `jj` commit (`rkolyqku`) keeps `change_id` constant while updating `commit_id` (`change_id_same=YES`, `commit_changed=YES`), logs every step in `jj op log` (8–22 ms/op, fully undoable), and allows committing on top of an unresolved conflict (`kmkmutmw` on top of `rypknnvz`) without blocking.
   - This maps directly to v4's within-expression **plasticity**: an expression's dyad/subagents iterate freely in a local `jj` workspace/anonymous commit (or `git worktree` on `plastic/<expr_id>`), never touching `main` until a tag flips.

4. **One Rule Enforcement (`nothing moves without >= 1 semantic tag change`):**
   Tested with `tools/onerule.py` (semantic comparison of root `tags.tsv` as `frozenset((eid, frozenset(tags)))`, ignoring whitespace, comments, and line order):
   - **Git `.git/hooks/pre-commit` (`--git-staged`):** Birth commit `EXIT=0`; plastic edit without tag flip `EXIT=1` (rejected); comment/whitespace-only `tags.tsv` edit `EXIT=1` (rejected); real tag flip (`+coherent`) `EXIT=0`. Bypassable locally via `git commit --no-verify` (`EXIT=0`).
   - **`jj` colocated repo:** `jj` **never invokes `.git/hooks/pre-commit`** (confirmed hands-on and in `https://docs.jj-vcs.dev/latest/git-compatibility/`). `jj new` + plastic edit + `jj status` auto-snapshots commit `5c2a1ef9` with zero tag change.
   - **Git bare remote `pre-receive` hook (and equivalently GitHub Actions required check):** Rejected **both** the `git --no-verify` bypass push (`remote: pre-receive REJECT`, `EXIT=1`) **and** `jj git push --bookmark plastic` (`remote: pre-receive REJECT`, `EXIT=1`), while accepting `git push` and `jj git push --bookmark main` after a real tag flip (`PUSH_EXIT=0`).
   - **Pijul shared hooks (`pijul.toml` `[hooks] record = [...]`):** After `pijul hooks approve`, `pijul record` rejected plastic edits (`EXIT=1`) and whitespace-only `tags.tsv` edits (`EXIT=1`), and accepted a real tag flip (`EXIT=0`). However: (a) before approval, hooks are silently skipped with a warning (`EXIT=0`); (b) any user can bypass via `pijul hooks revoke` (`EXIT=0`); (c) Pijul has no server-side `pre-receive` hook equivalent.

### Requirement-by-Requirement Scoreboard

| v4 Requirement | Plain Git | Git + Colocated `jj` | Pijul `1.0.0-beta.26` |
|---|---|---|---|
| (i) One Rule (`>= 1` tag flip) | Local `pre-commit` + non-bypassable `pre-receive`/CI | Local `pre-commit` (Git) + non-bypassable `pre-receive`/CI (blocks `jj git push` too) | Local `pijul.toml` `record` hook only (revocable; no server `pre-receive`) |
| (ii) Permanent `expr_id != path` | Folder name `<dir>/<expr_id>/` + `tags.tsv` | Same (`jj` tracks moves cleanly; `expr_id` independent of VCS) | Same (inode tracking decouples moves, but `expr_id` still lives in app layer) |
| (iii) Plastic work before tag flip | Local `git worktree` / `plastic/<id>` branch + squash | **Best:** `jj` mutable commits, `op log`, first-class conflicts, squash on tag flip | `pijul fork` channel + `unrecord`/`squash` (works, but ssh-agent + beta friction) |
| (iv) Meetings: origin-free, two stay two | Harness writes two folders; Git **trees** are origin-free | Same (VCS merge is *not* used for meetings; two stay two) | Same (Pijul pushout merges *one* file tree; meetings still live in harness) |
| (v) `works/` composes expressions | Canonical sorted manifest in `works/` | Same | Same |
| (vi) No global finite time axis | Use **tree hash** / canonical JSON hash as state ID (not commit SHA) | Same | Channel `State` hash is order-free, *but* change hashes embed timestamps |
| (vii) macOS / Lean `lake` / Python / GitHub | **Best** (zero friction, native `lake` & GitHub) | **Best** (11 MB binary, 100% Git/GitHub/`lake` compatible) | **Worst** (3 min source build, pkg-config/libsodium, ssh-agent hard-fail, import-only `pijul git`) |

---

## 3. Evaluating the Timeless Content-Addressed 0/1/2/$k$-Cell Store & Prior Art

**VERDICT: HOLDS-WITH-CORRECTION — A lightweight semantic cell/manifest convention is needed *once* v4 has typed ports and 2-cell plaquettes, because no VCS or existing tool provides it; however, it must be a *derived, rebuildable index* over checked-in canonical files, NOT a separate primary database, and is NOT needed on Day 1 for the first toy.**

### Why No VCS Alone Gives 0/1/2/$k$-Cells
Git trees, `jj` trees, and Pijul patch graphs address **file bytes**, not typed boundary compatibility (`0-cell` port $D_x$, `1-cell` expression $e: D_x \to D_y$, `2-cell` plaquette holonomy / persistent obstruction witness $(x^*, \Delta y)$, `$k$-cell` pasted `works/` assembly). Even Pijul's order-independent `State` hash hashes a set of byte patches (whose individual hashes depend on recording timestamps), not a canonical semantic composition graph.

### Prior Art Audit — Does Any Existing Tool Make It Unnecessary?

| System / Paper | Verified Reference | What It Provides | Why It Does Not Replace v4's Cell Layer (and What to Borrow) |
|---|---|---|---|
| **Unison** | https://www.unison-lang.org/docs/the-big-idea/ | Content-addresses alpha-equivalent function/type ASTs (SHA3-512) in a local SQLite codebase manager; name- and path-independent. | Locked to the Unison language; cannot host Lean 4, Python, Markdown germs, or empirical fixtures. **Borrow:** canonical AST/manifest hashing decoupled from path and human names. |
| **IPFS / IPLD** | https://ipld.io/docs/data-model/ | Content-addressed Merkle DAGs (DAG-CBOR / canonical JSON CIDs) with zero timestamps. | Transport/serialization layer only—still requires defining 0/1/2/$k$-cell schemas and pasting/obstruction logic; running an IPFS daemon adds heavy ops overhead for zero local benefit. **Borrow:** timestamp-free canonical JSON + SHA-256 CID convention. |
| **Nix** | https://nix.dev/manual/nix/stable/store/ | Content-addressed build closures / NARs at package/directory granularity. | Solves reproducible toolchains (optional for pinning Lean/Python), not semantic 2-cell plaquette/obstruction indexing. |
| **`homotopy.io` / Globular** | Bar, Kissinger, Vicary (2018); Reutter & Vicary (2019, `arXiv:1901.10668`); https://homotopy.io/ | Rust/WASM graphical proof assistant for finitely presented associative $n$-categories via globular pasting diagrams. | Interactive pure-math rewriting tool; no Python/Lean execution, empirical fixture store, or Git/VCS workflow. |
| **Catlab.jl / AlgebraicJulia** | Patterson, Lynch, Fairbanks (2022, `arXiv:2106.04703`); https://www.algebraicjulia.org/ | Computational ACT in Julia: wiring diagrams, ACsets, structured cospans, operadic composition. | Julia runtime (v4 is Lean 4 + Python); in-memory modeling library, not a persistent cross-language CAS/VCS. **Borrow:** undirected/directed wiring diagram JSON representation for `works/`. |
| **Darcs** | https://darcs.net/ | Commuting patch-theory VCS (predecessor to Pijul). | Exponential worst-case merge behavior (solved by Mimram & Di Giusto 2013, `arXiv:1311.3903`, DOI `10.1016/j.entcs.2013.09.018`); byte/line level only. |
| **HoTT Patch Theory** | Angiuli, Morehouse, Licata, Harper (ICFP 2014; JFP 2016) | Patches as 1-paths and commutations as 2-paths in Higher Inductive Types (undirected $\infty$-groupoids). | Formal type-theoretic semantics in Agda/HoTT (invertible paths, undecidable word problem in general); not an executable storage engine. |

### Recommended Resolution for v4
- **Stage 0 / First Toy (now):** Zero custom database. Plain Git-tracked files (`germs|conceptual|formal|foundational/<expr_id>/`, `tags.tsv`, and canonical sorted `works/<work_id>/work.json` whose identity is `sha256(canonical_json)`). Git tree hashes already give timeless, origin-free content addressing.
- **Stage 1 (once `indexable`/`localizable` ports and 2-cell plaquettes exist):** Add a **~100–150 LOC derived index** (`tools/cell_index.py` writing a gitignored `.cache/cells.sqlite` or JSONL index) rebuilt deterministically from checked-in canonical JSON/TOML cell files (`ports/`, `<dir>/<expr_id>/manifest.json`, `works/`). Primary key = `sha256(canonical_json)` with **zero timestamps or arrival-order fields**. Checked-in files remain the single source of truth; the index is strictly a disposable query/memoization accelerator.

---

## 4. Expression ID Scheme on Merits

**VERDICT: HOLDS-WITH-CORRECTION — Separate permanent lineage identity (`expr_id`) from timeless content identity (`cell_hash`). Use RFC 9562 UUIDv4 for `expr_id`; explicitly forbid UUIDv7, ULID, Pijul change hashes, and `jj` change-ids.**

| Scheme | Permanent Across Mutations & Moves? | Path-Independent? | Time-Free (No Global Clock)? | Origin- & VCS-Free? | Failure Modes / Notes |
|---|---|---|---|---|---|
| **Random UUIDv4** (`RFC 9562 §5.4`, 122 CSPRNG bits) | **YES** | **YES** | **YES** (0 timestamp bits) | **YES** | **Winner for `expr_id`.** Correctly models an evolving individual/lineage; collision prob $< 10^{-18}$ at $10^9$ expressions. |
| **Birth content-hash** (`sha256(birth_bytes)`) | **YES** (if frozen at birth) | **YES** | **YES** | **YES** | **Fails:** (1) Two empty/boilerplate germs collide unless salted with a random nonce (reducing to uglier UUIDv4); (2) after mutation, the ID falsely looks like a hash of *current* content; (3) using *current* hash breaks permanence across mutations. |
| **ULID / UUIDv7** (`RFC 9562 §5.7`) | YES | YES | **NO** (48-bit Unix ms timestamp in high bits) | YES | **Disqualified** by v4's no-finite-time-axis / no-clock-ordering requirement. |
| **Pijul change hash** | NO (birth change only) | YES | **NO** (verified live: 1s timestamp delta changed hash `MFZAWT6V` $\to$ `Y4Q6BPQN`) | **NO** (embeds author + locks to Pijul) | **Disqualified** (timestamp/author-derived + VCS lock-in + multi-expression changes). |
| **`jj` change-id** (128-bit random `k-z`) | **NO** (tracks one *commit*, not an expression across many commits) | YES | YES | **NO** (locks to `jj`; diverges on duplicate) | **Disqualified** (a single expression spans many tag-flip commits; a meeting commit touches two expressions). |

### Recommended Resolution
- **`expr_id` (permanent lineage handle):** Standard lowercase **UUIDv4** (`python3 -c 'import uuid; print(uuid.uuid4())'`, RFC 9562: https://datatracker.ietf.org/doc/html/rfc9562). Folder path is `<placement>/<expr_id>/` (moving across `germs/` $\to$ `conceptual/` $\to$ `formal/` $\to$ `foundational/` keeps `<expr_id>` unchanged).
- **`cell_hash` / `state_hash` (timeless content identity):** `sha256` of canonical sorted JSON (or Git tree SHA of `<placement>/<expr_id>/`)—zero timestamps, zero authors, zero arrival order. Used for `works/` references, `V-Cert` bindings, and obstruction-witness memoization.

---

## 5. Concrete Recommended Stack, Minimal Toy Layout & Exact Hook

**Verified end-to-end** in `scratch/substrate/verify_toy` + `verify_remote.git` (birth pass $\to$ `jj` plastic edit rejected by remote `pre-receive` $\to$ tag flip `+coherent` + move `germs/<uuid>` $\to$ `conceptual/<uuid>` accepted with `PUSH_EXIT=0` $\to$ order-independent canonical `work_hash` verified).

### Recommended Stack
1. **Storage / Transport / Interop:** **Git** (`>= 2.40`, macOS Apple Git `2.50.1` works out of the box) + GitHub remote (native Lean `lake` and Python interop).
2. **Within-Expression Plasticity (optional local layer, zero lock-in):** **Colocated Jujutsu (`jj`)** (`jj git init --colocate`, 11 MB prebuilt binary from https://github.com/jj-vcs/jj/releases). Agents edit inside isolated `jj` workspaces / anonymous commits (`op log` undo + first-class conflicts) and squash/push to `main` only when a tag flips. Plain `git worktree` + `plastic/<expr_id>` branches remain 100% compatible for contributors without `jj`.
3. **One-Rule Gate (two-layer):**
   - Local fast-fail: tracked `.githooks/pre-commit` (`git config core.hooksPath .githooks`) calling `tools/onerule.py --git-staged`.
   - Non-bypassable gate: remote `pre-receive` hook (and GitHub Actions required workflow on `main`) checking every commit `rev` in `oldrev..newrev` with `tools/onerule.py --git ${rev}^ ${rev}`.
4. **Timeless Identity & Future Cell Index:** UUIDv4 `expr_id` + Git tree / canonical JSON `sha256` (`sort_keys=True, separators=(",", ":")`) for `works/` and (in Stage 1) a derived `.cache/cells.sqlite` index.

### Minimal File Layout for the First Toy
```text
obelisk-v4/
├── README.md
├── TAGS.md                         # Single repo-wide tag directory (no folder README mentions tags)
├── tags.tsv                        # Canonical tag state: "<uuid4>\t<tag>[,<tag>...]"
├── .githooks/
│   └── pre-commit                  # Local One Rule check (git config core.hooksPath .githooks)
├── tools/
│   └── onerule.py                  # Stdlib-only semantic tags.tsv diff (exit 0=changed, 1=reject, 2=bad)
├── germs/
│   ├── README.md
│   └── <uuid4>/                    # One flat folder per expression; permanent expr_id
│       └── expr.md                 # (plus optional code/lean/manifest files as it evolves)
├── conceptual/
│   └── README.md
├── formal/
│   └── README.md
├── foundational/
│   └── README.md
├── system/
│   └── README.md                   # Sealed probes / test fixtures (unreadable by blinded expression dyads)
└── works/
    ├── README.md
    └── <work_hash>/                # Canonical order-independent composition of expressions
        └── work.json               # Sorted components [(expr_id, cell_hash, bindings)]; sha256 = work_hash
```

### Exact Hooks (Verified Live)

**1. `.githooks/pre-commit` (local fast-fail for `git commit`):**
```sh
#!/bin/sh
exec python3 tools/onerule.py --git-staged
```

**2. `tools/onerule.py` (stdlib-only semantic check; ignores whitespace, comments, and line reordering):**
```python
#!/usr/bin/env python3
import subprocess, sys

TAGS = {
    "irreducible", "heritable", "teleonomic",
    "coherent", "falsifiable", "indexable",
    "parameterizable", "corrigible", "localizable",
    "covariant", "coaxial", "chiral",
}

def parse(text: str) -> frozenset:
    cfg = {}
    for n, raw in enumerate(text.splitlines(), 1):
        line = raw.split("#", 1)[0].strip()
        if not line:
            continue
        parts = line.split("\t")
        eid = parts[0].strip()
        tags = frozenset(t.strip() for t in (parts[1] if len(parts) > 1 else "").split(",") if t.strip())
        bad = tags - TAGS
        if bad or eid in cfg:
            sys.stderr.write(f"onerule: line {n}: {'unknown tags ' + str(sorted(bad)) if bad else 'duplicate id ' + eid}\n")
            sys.exit(2)
        cfg[eid] = tags
    return frozenset(cfg.items())

def git_show(spec: str) -> str:
    r = subprocess.run(["git", "show", spec], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else ""

def main(argv):
    if argv[:1] == ["--git-staged"]:
        old, new = git_show("HEAD:tags.tsv"), git_show(":tags.tsv")
    elif argv[:1] == ["--git"] and len(argv) == 3:
        old = "" if argv[1] == "EMPTY" else git_show(f"{argv[1]}:tags.tsv")
        new = git_show(f"{argv[2]}:tags.tsv")
    else:
        sys.stderr.write("usage: onerule.py --git-staged | --git <OLD_REV|EMPTY> <NEW_REV>\n")
        return 2
    a, b = parse(old), parse(new)
    if a == b:
        sys.stderr.write("onerule: REJECT - no semantic change in tags.tsv\n")
        return 1
    sys.stderr.write(f"onerule: ok - changed {sorted({e for e, _ in a ^ b})}\n")
    return 0

if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
```

**3. Non-bypassable remote `pre-receive` / GitHub Actions gate (enforces One Rule against both `git --no-verify` and `jj git push`):**
```sh
#!/bin/sh
set -e
while read oldrev newrev refname; do
  if [ "$oldrev" = "0000000000000000000000000000000000000000" ]; then
    revs=$(git rev-list --reverse "$newrev")
  else
    revs=$(git rev-list --reverse "$oldrev..$newrev")
  fi
  for rev in $revs; do
    parent=$(git rev-parse "${rev}^" 2>/dev/null || echo "EMPTY")
    python3 tools/onerule.py --git "$parent" "$rev"
  done
done
```
*(On GitHub, run the same loop over `github.event.before..github.sha` as a required branch-protection check on `main`, calling `git show "${rev}:tags.tsv"` directly if bare remote hooks aren't hosted locally.)*

---

## Verified Documentation & Literature Sources

- Pijul Manual (Installing, Channels, Configuration/Hooks, Theory): https://pijul.org/manual/installing.html , https://pijul.org/manual/channels.html , https://pijul.org/manual/configuration.html , https://pijul.org/manual/theory.html
- Jujutsu (`jj`) Docs (Git Compatibility, Conflicts, Glossary, Bookmarks): https://docs.jj-vcs.dev/latest/git-compatibility/ , https://docs.jj-vcs.dev/latest/conflicts/ , https://docs.jj-vcs.dev/latest/glossary/ , https://docs.jj-vcs.dev/latest/bookmarks/
- Mimram & Di Giusto (2013), *A Categorical Theory of Patches*, ENTCS 298:283–307, `arXiv:1311.3903`, DOI `10.1016/j.entcs.2013.09.018`
- Angiuli, Morehouse, Licata, Harper (2014/2016), *Homotopical Patch Theory*, ICFP 2014 / JFP 2016
- Reutter & Vicary (2019), *High-level methods for homotopy construction in associative $n$-categories*, `arXiv:1901.10668` (`homotopy.io`: https://homotopy.io/)
- Patterson, Lynch, Fairbanks (2022), *Categorical Data Structures for Technical Computing* (`Catlab.jl`), `arXiv:2106.04703` (https://www.algebraicjulia.org/)
- Unison content-addressed code: https://www.unison-lang.org/docs/the-big-idea/
- IPLD Data Model: https://ipld.io/docs/data-model/
- Nix Store: https://nix.dev/manual/nix/stable/store/
- RFC 9562 (UUIDv4 §5.4 vs UUIDv7 §5.7): https://datatracker.ietf.org/doc/html/rfc9562
- Local v3 substrate reference: `/Users/will/Developer/obelisk-v3/research_notes/expression-architecture/game-simulations/C4-repository-substrate.md`
