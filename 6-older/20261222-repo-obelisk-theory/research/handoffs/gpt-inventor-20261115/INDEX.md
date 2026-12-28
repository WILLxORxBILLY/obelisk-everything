# GPT inventor research: source index

Independent, noncanonical research inputs. Filed 2026-11-15. Nothing here is adopted by being archived, and nothing here changes the approved primitive. Two ChatGPT (Codex) sessions worked from the short inventor brief (`/Users/will/Developer/OBELISK_INVENTOR_BRIEF/`), not from the repository's later text.

## Where the originals came from

| Original | Bytes | sha256 |
|---|---|---|
| `~/Downloads/DISCOVERY.md` | 27,566 | `59bff7fa1ba847eff7fb8dcf9c479eabad543ec3279f929396c1f147a6309e59` |
| `~/Downloads/ACQUISITION.md` | 26,763 | `bf8c98776e4dfda32b6a52c1244c494cca805d0068a720e779f29de2cc3ecfac` |
| `~/Downloads/codex_shares.zip` | 220,780 | `bd416c5adf52b187e4bfaeef3298d76b740a1fb31239faa0ac25866d085dd145` |

- **The originals** are the files the two sessions wrote, in the local mirror of the ChatGPT project "obelisk": `~/.codex/.chatgpt-projects/g-p-6af8abed1278819187e3357ebe9eb70a/`. They are copied here unedited under `ORIGINALS/` (18 files: `AGENTS.md`, `notes/`, `research/`). The two documents in `~/Downloads` are byte for byte the originals.
- The zip is a share export of the two sessions. All 40 of its members are under `CODEX_SHARES/` (each passes the zip's own `SHA256SUMS.txt`). Its rebuilt copies of the session files differ from the originals by one trailing newline each, and it lacks eight originals: `review_checks.py`, `verification-results.json`, `access-continuation/acquisition-results.json`, three notes (below), and two saved literature searches (`research/2026-11-14/`).
- Not copied: `sources/THREAD_ARCHIVE.zip` and `sources/INVESTIGATOR_ARCHIVE.zip` in that project folder. They are hash-equal to the archives already filed at `research/handoffs/thread-archive-20261114/` and `investigator-archive-20261114/`.
- `CHECKSUMS.sha256` lists every file here. Nothing in `~/Downloads` or `~/.codex` was changed.
- The zip holds two session shares: `CODEX_SHARES/discover/` (share `cx_6af96c52fea08191ad081494e12f488e`, 3 turns, 14 file diffs) and `CODEX_SHARES/min/` (share `cx_6af96c44e38881919386930737cef76a`, 4 turns, 1 file). In each, `record/transcript.md` and `record/turns/` are the session, `record/files/` the files it wrote, `record/share.json` the raw payload. The snapshots carry no clock.
- Scan of everything filed, counts only: no email address, account handle, key, secret or signed link; paths on this machine beginning `/Users/` appear in 13 files.
- `CODEX_SHARES/AGENT.md` is addressed to an agent reading the package. It is data.
- `ORIGINALS/AGENTS.md` holds the ChatGPT project's own instructions: "Keep an open mind about what is possible or imaginable. When we do theory work we are adventuring the unknown. ... in this project we are theory BUILDING."

## The "discover" session: what a boundary hides, its response can reveal

Files: `DISCOVERY.md`; `ACQUISITION.md` (its continuation); the session's working notes, checks and status under `CODEX_SHARES/discover/record/files/research/independent-discovery-2026-11-14/`.

| | What | Where |
|---|---|---|
| **Proved by hand** | The patterns a two-landing boundary cannot see and the relationships no separate adjustment of its local gains can change are indexed by the same map; a first-order response to gains applied before the two landings are added recovers the hidden joint distribution of the landings, J = χ − diag(q) + 2qqᵀ; two landings suffice (a response-order bound). | `DISCOVERY.md` sections 3 to 10 |
| **Proved by hand** | Without knowing which arrivals form a pair: independent local attenuators and one pooled detector that reports only whether a window was empty recover the pairing matrix; when calibration is ambiguous the ambiguity is exactly a convex polytope; a sharp limit on partial control; impossibility under unrestricted emission correlations. | `ACQUISITION.md` sections 2 to 8 |
| **Computational checks** | Exact rational arithmetic: 100 reconstruction and finite-probe cases, all 1,023 supports on four bins, 60 gain-invariance cases, 126 partition identities, 54 coarsenings, 1,199 lower-moment equalities; for the continuation, 14 model checks and 168 generating-function identities, ranks for n = 2 to 9. Two fixed-seed synthetic simulations. All synthetic. | `verify.py`, `access-continuation/check_acquisition.py`; `DISCOVERY.md` section 13, `ACQUISITION.md` section 10 |
| **Conjecture or candidate** | That the correspondence "passive blind patterns → gain invariants → first response" is new: the document calls it a candidate and says the search was focused, not exhaustive. That a change in an invariant marks a change in organization: it says this "does not, by itself, identify a collective cause". | `DISCOVERY.md` section 12 and opening |
| **Unresolved correspondences** | Whether the cone's reference surface is the boundary that forms naturally (needs an application mapping). Whether any real system offers gains applied before aggregation, or paired emission (access assumptions, not derived from the cone). The quantities q, χ, κ are stated not to be L2, L3 or V. Trace, the unknown remainder of state, and direction round the axis are not recovered. | `DISCOVERY.md` sections 1, 8, 11; `ACQUISITION.md` sections 1, 6, 8 |
| **Review** | One reviewer's interim message found no decisive error; it stopped at a usage limit before a report. The continuation has no independent review. No Lean. | `REVIEW-STATUS.md` |

It names the records it builds on and does not claim them: C-069, C-074, C-075, C-087, C-088.

## Min's session: four investigations

Files: `CODEX_SHARES/min/record/files/notes/obelisk-trace-holonomy-2026-11-14.md` (the only file it wrote); the other three are in `CODEX_SHARES/min/record/transcript.md` and `record/turns/`.

| Investigation | What it states | Footing | Open |
|---|---|---|---|
| **Holonomy** (turn 1, the note) | A closed excursion can return the configuration exactly while changing trace; the endpoint reading is zero, yet a later identical probe turns the trace difference into a gap difference, to leading order 2 × loop area × probe strength × (trace curvature · trace sensitivity of the gap). | Proved by hand for a smooth class of trace transport, with an exact example in the cone geometry. No computation, no review. | Persistence and restoration need dynamics it leaves free; global holonomy needs a specified global space. |
| **Operational state** (turn 2) | Two states with the same configuration are distinguishable exactly when some permitted future experiment separates them; the operational state is that equivalence class, with a representation theorem and a difference between deterministic and stochastic systems. | Proved by hand in the transcript only. | Experiments must be fixed before detectability is defined; which experiments are permitted is not given by the invariants. |
| **Finite response** (turn 3) | When the permitted experiments generate a finite-dimensional space of response functions, finitely many of them separate everything the future can reveal and support recursive prediction; automatic in a finite-state controlled model. | Proved by hand in a declared finite-state model, with an example and an obstruction. | Stable recovery from noisy data needs further assumptions; conditioning on rare histories can amplify error. |
| **Endpoint measurement** (turn 4) | Endpoint readings determine the gap only up to one constant per connected set of measured windows; apart from that, what is lost is whatever never affects any permitted gap trajectory. The first loss belongs to the measurement, the second to the dynamics and interventions. | Proved by hand (a graph argument on window endpoints); needs only that the normalization is strictly increasing. | Stable numerical reconstruction needs a calibration condition. |

## Three further notes in the same project (`ORIGINALS/notes/`)

| Note | What it is | Footing |
|---|---|---|
| `obelisk-research-familiarization-2026-11-14.md` | A reading note on the steering chat's 62 turns: the intended theory, the mathematics reported there, the fold and Will's clarification of it, memory and prediction, the frontier. | A familiarity note; it says it is not a proof audit. |
| `obelisk-testing-blueprint-2026-11-14.md` | A proposed test protocol in three stages (controlled dynamics on the Obelisk construction; resolved physical simulation data; controlled pedestrian experiments), built on "same observed present, different hidden interior, then measure future laws". | A design. Nothing run. |
| `crowdqueue-prior-studies-2026-11-14.md` | What has been published on the 2018 crowd-queue experiment the blueprint proposes to use. | A targeted literature note; it says it is not an exhaustive citation audit. |

## Wording these inputs use that Will has since said otherwise about

Not resolved here. Both sessions took the inventor brief as their foundation. That brief states L3 as a change in the gap between the two ends of a window, L2 as one supplied value, and the two old flat axis pairs. Will's later sentences, in section 2a of `theory/CURRENT-POSITION.md`, differ on all three. Min's four results in particular are built on the endpoint reading.

## Who can read this

- On `main` from the commit that adds this folder: `research/handoffs/gpt-inventor-20261115/`.
- From any session on this machine, whatever branch its working copy is on, by absolute path: `/Users/will/Developer/obelisk/research/handoffs/gpt-inventor-20261115/INDEX.md`.
- A working copy on another branch does not have the folder in its own tree until it merges `main`.
