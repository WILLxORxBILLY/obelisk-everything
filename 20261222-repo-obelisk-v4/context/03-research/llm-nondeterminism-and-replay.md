# LLM Non-Determinism, Replay Logging & Git Origin Layers

**Status:** Verified Technical Synthesis (`obelisk-v3` `game-simulations/C4-repository-substrate.md` & `P4-text-predicting-text.md`)  
**Architectural Relevance:** Directly governs **Principle 5** (lineage vs. timeless state hash) in [`../02-software-architecture/operational-principles.md`](../02-software-architecture/operational-principles.md) and **Open Forks 1 & 3** in [`../04-ledger/status-and-open-horizon.md`](../04-ledger/status-and-open-horizon.md).

---

## 1. LLMs Are Non-Repeatable Even at `temperature = 0`

Vendor documentation (fetched **2026-11-30**; re-check before external citation) and empirical benchmarks establish that an LLM API call cannot be treated as a deterministic pure function:
- **Anthropic (Docs 2026-11-30):** Explicitly states that *"even with temperature set to 0, the results will not be fully deterministic, and identical inputs might produce different outputs across API calls"* (applying across first-party and third-party cloud inference; API migration `2026-10-21` also removed custom sampling parameters on newer endpoints).
- **OpenAI (Docs 2026-11-30):** States *"Determinism is not guaranteed"*; even with matching `seed` and `system_fingerprint`, outputs can differ due to backend numerical non-determinism, and `system_fingerprint` shifts across infrastructure updates.
- **Empirical & local-inference drift:** Atil et al. (2024) found no tested LLM delivered consistently repeatable accuracy across runs; Chauvin et al. note log-probabilities are usually non-deterministic; and **`llama.cpp`** documentation notes local logits are **not guaranteed to be bit-for-bit identical across different batch sizes**.

---

## 2. Event-Sourcing Replay Requirement (Fowler & Schneider)

- **Schneider (1990, State-Machine Replication):** Replicas agree only if every command is implemented by a **deterministic program** processed in a consistent (or commuting) order. Live LLM calls violate that hypothesis directly.
- **Fowler (2005, Event Sourcing):** External non-deterministic queries break naive event replay unless the gateway **records every external response and reads from the log during replay** (*"the response to every external query needs to be remembered"*). Note Fowler's second caveat: when host processing code changes across versions, replay semantics must be versioned carefully (`LawHash`).
- **Implication for `obelisk-v4`:**
  - Any arc or evolutionary trajectory invoking LLMs inside `upd` cannot be replayed by re-calling a model; **all model inputs, outputs, model identifiers, and raw responses must be persisted in an append-only replay log** so deterministic host verification (`compilePlaquetteAt`, `classify_trace`, `PreservesScreen`) replays strictly from logged responses.
  - This creates an explicit boundary between **timeless state snapshots** (`StateHash` / `LawHash`) and **within-blanket plastic/replay traces** (Principle 5).

---

## 3. Log-Probability Availability Across Inference Providers

If any future scoring or diagnostic lane evaluates token code lengths $L(x \mid c)$:
- **Hosted APIs generally omit log-probabilities of supplied text:**
  - **OpenAI:** Returns log-probabilities for **output tokens only**, not arbitrary supplied text (checked in `P4`).
  - **Anthropic:** No log-probability parameter found (verified by absence in docs `[WEAK / partial]`).
  - **OpenRouter:** Only **`23%`** of sampled endpoints return log-probabilities (`[WEAK / partial]`, `P4:198–199`).
- **Local open-weight inference:** Local Hugging Face `transformers` forward passes return exact negative log-likelihoods (NLL) over supplied text without sampling (still pinned to fixed weights, tokenizer, hardware/batch config, and logged outputs for deterministic replay).

---

## 4. Git Origin-Layer Separation (Blobs/Trees vs. Commits)

In `obelisk-v3` (`C4-repository-substrate.md` §1.6), live checks on `git 2.50.1` established a clean layer separation:
- **`blob` and `tree` objects carry zero origin, author, or timestamp metadata:** Identical directory trees written under different authors and timestamps produce **identical `tree` SHA hashes** (`5e2c6b4...`), while producing distinct `commit` hashes (`6e8436c...` vs. `9f6bf62...`).
- **Deterministic commit construction:** Holding `GIT_AUTHOR_*`, `GIT_COMMITTER_*`, parent list, and message constant via `git commit-tree` yields identical commit SHAs, whereas normal commits embed wall-clock time and author attribution.
- **Impact on Forks 1 & 3:** Regardless of whether Fork 1 selects `Pijul CLI`, a bespoke two-scope store, or an index-free Git substrate, **content-addressed snapshots and wiring manifests must hash strictly at the origin-free tree/graph layer**, while **replay logs and within-blanket plastic trajectories** remain quarantined inside each expression's private workspace (`S(e)`).
