# Captured sources (Tier 3)

**Added 2026-12-09.** Every file here is a verbatim copy of material that `context/` cites or was built from, and that
until this date existed only in a volatile place: an Antigravity conversation folder, `~/Downloads`, or a Claude
scratch workspace. They are copied so that the repository does not depend on those places surviving.

**Standing.** Nothing in this folder is a decision, a locked invariant, or an active plan. Each group below states its
own standing. Where a file here and a document elsewhere in `context/` disagree, the `context/` document is the
current record and this folder is the evidence it was written from.

**Checks.** `SHA256SUMS` lists every file in this folder. `../verification/VERIFY.sh` (Part 3) re-checks those hashes
and compiles the captured Lean files.

Large archives are still pointers, not copies: see the last section.

---

## 1. `gemini-2026-12-09-capsule/` — the two Gemini web chats behind the capsule hypothesis

Standing: **source of a Tier 3 hypothesis** ([`../operadic-symtft-capsule-hypothesis.md`](../operadic-symtft-capsule-hypothesis.md)). Analogy tier for every
physics or category-theory name (SymTFT, Lagrangian, Swiss-cheese operad, Kramers–Wannier, Maschke). The Lean blocks
in these chats are statements about 2-bit and 4-bit Boolean structures; the checked versions are in
[`../verification/lean/`](../verification/lean/) and in `lean-captures/` below.

| File | What it is |
|---|---|
| `chat-A-combinatorial-foundations.md` | Chat A (`gemini.google.com/app/7bcaf789c468fa22`), turns 1–8, exported 12:04 CST. Byte-identical to `~/Downloads/_Google Gemini (3).md` and `(5).md`; the earlier exports `_Google Gemini.md` (5 turns) and `(2).md` (7 turns) are prefixes of it. |
| `chat-A-final-reply-combinator-synthesis.md` | Chat A, final turn. The reply was never exported from Gemini. It is recovered from the owner's paste into Antigravity conversation `a69e3452` (step 530). The prompt shown above it is the draft from that conversation (step 527). |
| `chat-B-punctured-boundary-operad.md` | Chat B (`gemini.google.com/app/c8b1baa27341c618`), turns 1–4, exported 12:05 CST. Byte-identical to `~/Downloads/_Google Gemini (4).md`; `(1).md` (2 turns) is contained in it. Chat B was opened with the first five turns of chat A attached. |
| `chat-B-final-reply-capsule-consolidation.md` | Chat B, final turn, recovered the same way (step 540). |

How the chats were driven, for anyone weighing them as evidence:

- The four states, the two symmetric fields with a "fusion 2 or 3 boundary and sort of symtft", and the "seal or
  capsule" were all introduced by the owner's own prompts (chat A turns 4–6). Gemini's later use of those terms is
  not independent discovery.
- From chat A turn 7 and chat B turn 3 onward, the prompts were drafted by Antigravity conversations that had already
  read `obelisk-v4` and `obelisk-v6`. Those prompts carry v4 vocabulary ("two stay two", "quiescence, never deletion").
- Several Lean blocks did not compile as written. The pasted prompts say so, and `lean-captures/` keeps both the
  as-received and the repaired forms.

## 2. `lean-captures/` — Lean files as checked on 2026-12-09

Standing: **kernel-checked captures** (those marked pass) of the Lean in the chats above. Lean 4.36.0, core `Init`
only, no `sorry`, `propext` at most. They are kept because
[`../verification/lean/CapsuleRuntime_Consolidation.lean`](../verification/lean/CapsuleRuntime_Consolidation.lean) is a re-authored consolidation, not a copy: by name, 69 of the 132
theorem declarations in the five `a69e3452` files appear in the two suites under `../verification/lean/`. The rest
are only here.

| File | Origin | Theorem declarations | `VERIFY.sh` | Not carried into the two suites (by name) |
|---|---|---|---|---|
| `antigravity-a69e3452/operadic_symtft.lean` | chat B turn 3, repaired (3 error sites) | 17 | pass | four `Bool` helper lemmas only |
| `antigravity-a69e3452/operadic_rig.lean` | chat A turn 8, as received | 41 | pass | 27, including `h0_shared_bias_blind`, `duality_mediator_resolves_clash`, `babble_noncommutative`, `maskedHack_passes_marginals_fails_switch`, `trueCapsule_clash_free`, `plasticity_gauss_invariant` |
| `antigravity-a69e3452/atomic_leaf.lean` | chat B turn 4, repaired, plus a section 5 ("interferometer") written by the Antigravity agent, not by Gemini | 50 | pass | 27, including the `mulP_*` laws, `kwFusion_table`, `kwFusion_chiral_braid`, `steerDipole_*`, `interferometer_*` |
| `antigravity-a69e3452/combinator_synthesis.lean` | chat A final reply, repaired (2 edits) | 11 | pass | `seal_rank_and_chirality_audit`, `lagrangianRank2_symm`, two small lemmas |
| `antigravity-a69e3452/capsule_consolidation.lean` | chat B final reply, repaired (2 edits) | 13 | pass | `iterSweep_converges_in_two` (the suite has `sweep2_converges`) |
| `antigravity-f091271c/GeminiTurn7Check_fixed.lean` | chat A turn 7, repaired | 21 | pass | `modifyUnit_length`, two `Bool` helpers |
| `antigravity-f091271c/GeminiTurn7Check.lean` | chat A turn 7, **as received** | 21 | expected fail (7 errors) | — |
| `antigravity-a69e3452/gemini_turn6.lean` | chat A turn 6, **as received** | 4 | expected fail (1 error) | `seal_gauss_law` |
| `antigravity-a69e3452/operadic_capsule.rs` | Rust port written beside `operadic_symtft.lean` from chat B turn 3 | — | **never compiled** (no `rustc` on the machine) | — |

Notes that correct what some session summaries said:

- `gemini_turn6.lean` fails in the definition `diagonalMarkovSeal` (field `linear`, line 37, unsolved goals), not in
  `seal_gauss_law`. With that one definition removed the file compiles, so `seal_gauss_law` itself checks. It is a
  one-line rewrite from linearity and idempotence of a projector on 4-bit XOR vectors.
- "Theorem declarations" counts `theorem` keywords. The audit lines printed by `VERIFY.sh` count kernel theorem
  constants, which is a larger number (it includes compiler-generated lemmas).
- The Rust was compared with the Lean only through Python re-implementations of the 16-entry tables.

## 3. `number-free-handoff-original/` — the number-free core as first delivered

Standing: **provenance of the Tier 1 number-free core.** `obelisk-numberfree-core-handoff.zip` is the archive the
Claude theory chat produced (04:13 CST, 48 entries). Its `ObeliskCore_NumberFree.lean` is the first version: 1,136
lines, 105 theorem declarations as that session counted them (158 kernel theorem constants). The version in
[`../../01-invariants/verification/number-free/`](../../01-invariants/verification/number-free/SESSION_HANDOFF.md) is the later one: Grok added Waves 1 and 2 (244 theorem
constants), and Antigravity conversation `b7f4605b` replaced Grok's trace construction (258 theorem constants, 144
theorem declarations). The zip
also holds `Substrate_FourState_Tests.lean` with its four `obelisk-v6` dependencies; that test now lives, checked,
in [`../verification/v6-link/`](../verification/v6-link/).

## 3a. `claude-theory-chat-2026-12-09/` and `grok-2026-12-09-number-free/` — how the number-free core was made

Standing: **provenance of the Tier 1 number-free core.** The core came out of a claude.ai chat that had no
repository. Its turns survive on this machine only as the owner's pastes into Antigravity conversation `b7f4605b`;
they are recovered here in order (`00` is the prompt that opened the chat, `01`–`05` are Claude's replies as
pasted). `grok-session-7cf48db1-transcript.md` is the pasted export of the Grok session that added Waves 1 and 2.
Read them for how each definition was chosen; the checked state is the Lean under
[`../../01-invariants/verification/number-free/`](../../01-invariants/verification/number-free/SESSION_HANDOFF.md).

## 4. `claude-2026-12-09-checks/` — the independent read-only checks

Standing: **review records.** Written by a Claude session that changed no repository.

| File | What it is |
|---|---|
| `v4-triage-ledger.md` | The 5 decisions, 17 corrections (B1–B17), the file map, and the "stale, do not propagate" list that `context/` was reconciled against in commit `0062484`. All 17 corrections were re-checked against the text on 2026-12-09 and are applied. |
| `v4-triage-appendix-cluster-ledgers.md` | The six cluster ledgers (about 400 rows) behind it. |
| `obelisk-state-2026-12-09.md`, `obelisk-survey-v2-2026-12-09.md` | State of all repositories and sessions at 23:35 and 00:35 CST. |
| `obelisk-breakthrough-check-2026-12-09.md` | Re-run of the number-free handoff at the 244-constant stage, and a verdict on the capsule line. Two of its statements are superseded: it did not read the Gemini exports (three did not exist yet), and its risk "the archive is in no repository" was closed by commit `392fc5b`. |

## 5. `gemini-2026-12-08-non-git/` — the Gemini chat behind the non-Git hypothesis

Standing: **source of a Tier 3 hypothesis** ([`../non-git-architecture-hypothesis.md`](../non-git-architecture-hypothesis.md)). `gemini_share_full.md` is the extraction of the shared
conversation that note cites by this file name. The note records which of its benchmarks, issue numbers and audit
counts were found to have no source.

## 6. `retired-2026-12-08-gameplan/` — RETIRED

Standing: **retired. Do not revive, do not cite as a plan.** These are the documents that
[`../../04-ledger/status-and-open-horizon.md`](../../04-ledger/status-and-open-horizon.md) Column B names as killed. They are kept so that the kill list and the full
audits can be read against the text they refute.

| File | What it was | Why it is retired |
|---|---|---|
| `obelisk_v4_master_gameplan.md` | Dec 8 13:01 gameplan and staged roadmap (Antigravity `2db05082`) | Discarded the same day ("rip up the whole gameplan"). |
| `obelisk_alpha_red_team_verdict.md` | Dec 8 red-team swarm verdict | Parts were overturned by re-execution: the Pijul "kill" reproduces identically on Git and jj; several headline numbers do not reproduce ([`../full-audits/`](../full-audits/)). |
| `obelisk_spear_tip_2031_synthesis.md` | Dec 8 cross-session synthesis | Its forks were retired with the gameplan. |
| `obelisk_v4_resolved_spec.md` | Dec 8 17:16 "resolved" build spec (Antigravity `8fc7aef0`) | Every settled-by-decree pick in it is retired (Git+jj, One-Rule hooks, `tags.tsv`, SQLite decree, V-Cert, Option (c)). |
| `scripts/*.py` | The six simulation scripts the audits re-ran | Several of their headline numbers are artifacts; see Column B and [`../audit-numbers-and-grounding.md`](../audit-numbers-and-grounding.md). Kept so the audits stay reproducible. |

The owner asked for the gameplan to be written to a local folder at 23:58 CST on Dec 8; that request was cancelled
before it ran. This folder is where it landed.

## 7. `downloads/` — three documents `context/` cites from `~/Downloads`

| File | Standing |
|---|---|
| `pijul_hott_patch_theory_and_formalgen_session_transcript.md` | Session transcript cited by [`../audit-substrate-and-tags.md`](../audit-substrate-and-tags.md). |
| `mind_meld_architecture_report.md` | Gemini Deep Research report on forks 1 and 2. **Not a decision.** Read it only together with the audit below. |
| `citation-audit-of-mind-meld-documents.md` | Audit of that report: of 85 claims, 28 supported, 28 partly, 8 not supported, 14 source not found, 7 not accessible. |
| `formalgen-main.zip` | Snapshot of `github.com/WILLxORxBILLY/formalgen` downloaded Dec 8 10:38 CST (its PR #1 merged that same minute). This is the tree the full audits cite as `/tmp/fg/formalgen-main/...`; that `/tmp` path is volatile, so read those citations against this zip or the GitHub repository. Its PR #2 (`cursor/boundary-species-307f`) was still open on Dec 9. |
| `new-project-gemini-v4-session-print.pdf` (+ `.txt`) | 26-page browser print (Dec 8 22:30 CST) of a Gemini v4 conversation that restarts from the 10:49 briefing after that day's gameplan was discarded; the `.txt` is its extracted text. A session record, not a decision. |

## 8. Still pointers, not copies

These are too large or belong to other repositories. If they are lost, the documents that cite them lose their raw
evidence but not their conclusions.

- `~/.gemini/antigravity/brain/8fc7aef0-d034-45b4-9da6-1729fc6a28e8/scratch/` (4.2 GB: the substrate, numbers,
  tags, grounding and product audit workspaces behind [`../full-audits/`](../full-audits/)) and
  `.../03db73f9-2915-4778-b8cc-0a62f490a0e6/scratch/` (3.9 MB).
- The full Antigravity conversation logs (`.../brain/<id>/.system_generated/logs/transcript_full.jsonl`) for
  `2db05082`, `03db73f9`, `8fc7aef0`, `58ff61e6`, `b7f4605b`, `f091271c`, `a69e3452`.
- `obelisk-v3/research_notes/expression-architecture/` and `obelisk-v3/inbox/will-said/`.
- The Grok session that extended the number-free core (`~/.grok/agent-host-daemon/sessions/7cf48db1…`).
- `~/Downloads/Combinatorial Foundations of Computation.pdf`: a browser print of chat A, nothing beyond the export.
- Not about `obelisk-v4` and so not copied here: `~/Downloads/EVERY_WORD_TRANSCRIPT.txt` (a Grok web chat on seams,
  an `obelisk-v6` topic), `~/Downloads/cross ent.pdf`, and Antigravity `faa9b08a`'s `v6_breakthrough_roadmap.md`.
