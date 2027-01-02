# obelisk-v4 triage: what to propagate, what is stale

Date: 2026-12-09. Six review agents read every v4 source on this Mac, read only. Their full ledgers (about 400 rows) are in `v4-triage-appendix-cluster-ledgers.md`. This file merges them.

Current v4 state: `main` is at `2c07a4e` (Dec 8, 23:24). Antigravity committed `context/` there: 12 files in 4 tiers. The tree is clean. Nothing below has been written to v4.

Rules used: Billy's latest word wins. The antirule applies (evidence decides, not who said it). Tags are ideas. Everything after the Dec 8 screenshot is open.

## A. Decisions for Billy (5)

1. **Put `CoreInvariants.lean` into v4?** It is the locked floor, but it is in no git repo. It lives only in Antigravity scratch. Recommendation: add it, with `core_invariants_verify.py`, as `context/01-invariants/lean/` plus SHA-256s, until the code repo exists. This is an exception to "no code in v4".
2. **"Proved".** It is a retired word, but the context/ draft uses it throughout. A v6 brief also quotes you: "the kernel is what 'proved' means". Recommendation: use "kernel-checked" everywhere.
3. **The one rule.** The README says it is settled ("nothing moves without a tag change"). On Dec 8 tags became un-specced ideas, and the locked principle 4 uses a Constraint-step gate instead. The draft swapped one for the other without saying so. Recommendation: record the one rule as un-specced in the ledger, beside the Constraint gate.
4. **"His words win" in README/TAGS.** This contradicts the Dec 8 antirule. You also said to keep those files as they are. Recommendation: leave the files; add an errata note in `04-ledger/`.
5. **Blind LLM sessions.** The README lists "sessions may not know" as open. The context/ draft "kills" it, and that is on evidence, not your word. The evidence: models detect evals, so keep the read wall and drop the secrecy. Recommendation: say it is killed on evidence and that you can reopen it.

## B. Corrections to the committed context/ draft (CORRECT-V4)

| # | Where | Problem | Fix |
|---|---|---|---|
| 1 | `02-software-architecture/operational-principles.md` rule 3 | Locks "OS/filesystem isolation". Only "expressions cannot read system/" is locked. Wall hardness is open fork 2. | Restate rule 3; move hardness to open. |
| 2 | Same, rule 4 | At the screenshot, the gate was "≥1 tag flip". The draft says "Constraint step" without noting the change. | State the change; see A3. |
| 3 | `04-ledger/status-and-open-horizon.md` open column | Missing open forks: wall hardness, wire format, first vertical slice, repo name, the Gemini Deep Research plan not yet run. | Add them. |
| 4 | Same, killed column | Too vague. | Name each dead decision: Git+jj, One-Rule hooks, tags.tsv, SQLite store, tag table and placement map, V-Cert, Option (c) and the pull test, the stage plans. Add 85.94% unreachable (an artifact), BoTorch 1.3–2× (never measured), sheaf "zero-oracle truth" (misses a 22.87% gap). |
| 5 | Whole draft | Uses "proved", "Constitutional", "Authoritative", "non-negotiable". | "Kernel-checked"; neutral words. |
| 6 | `01-invariants/04-conical-cohomology.md` | Says "three disjoint regions". Wrong: Γ0 (x = y) lies inside the exterior cells. | Fix. |
| 7 | Same | Says `apex_in_neither_field` is the "Apex.lean invariant". It only shows (0,0) is in no field, not that A is unique. The axis points (x,0) are in no field either. | Restate. |
| 8 | Invariants files | Says strict interior is 0<y<x = v6 interior. It matches v6 `InStrictInterior`, not `InInterior` (0≤y<x). | Say which. |
| 9 | Invariants files | Says `coupledTick` reproduces v6 exactly. Only `setpointCoupledTick` is an exact copy; the `rfl` bridge is to the local copy. | Restate. |
| 10 | Invariants files | The header says the range is [0,1]; the code uses an integer grid up to L. Equivalent by scaling, but no theorem states that. | Note it. |
| 11 | Invariants files | "Must cross Γ0" is stated about lenses; the theorem takes integer coordinates only. "Markov-blanket conditional independence" is really a deterministic equal-trace result. `classify_trace` is Python, not Lean. The "Shreesha–Levin theorem" is a toy witness. | Scope each claim to what is checked. |
| 12 | Count | "35 theorems". The file has 35 `#print axioms` results and 45 `theorem` declarations. | Say "35 checked results (45 theorem declarations)". |
| 13 | `03-research/theory-weave-and-seams.md` | Puts exterior setpoints "on Γ0" (wrong). Says v6 `CellTouching` "refutes" the share-a-tag gate. That is an analogy; use "argues against". Credits exterior pasting to v6 `ThreeOrders`; pasting is v4's own. | Fix all three. |
| 14 | `03-research/cycles-blankets-babbling.md` | "Quantum babbling" is redefined as one unit probing its ports. Your Nov 21 meaning: many agents in one shared factspace, whose probes change what others get back. Quantum prisoner's dilemma is used without the van Enk–Pike caveat (holds only with restricted moves). | Restore your meaning; add the caveat. |
| 15 | `03-research/audit-numbers-and-grounding.md` l.54 | Says Gneiting–Raftery "prove" skill scores are improper. They assert it, citing Murphy 1973. | Fix. |
| 16 | `03-research/audit-substrate-and-tags.md` | Gives only the cultural-model form of Traulsen–Nowak, b/c > (K+1)/(K−1). The main result is b/c > 1 + 2u/v. Reads "two or three tags per folder" as a placement rule. | Fix; tags are ideas. |
| 17 | `03-research/landscape-dec-2026.md` | Claims an "unoccupied seam". The Dec 3 Codex search found precedents and dropped three novelty claims. The draft also recasts your product vision as "technical research vs vertical beachheads". | Mark the seam as one reading; restore your framing. |

## C. Propagate: proposed v4 file map

New files only. Existing README, TAGS and folder READMEs stay unchanged.

```
context/
├── 01-invariants/
│   ├── lean/CoreInvariants.lean + core_invariants_verify.py + SHA256SUMS   (if A1 = yes)
│   └── 05-upstream-pointers.md      v6 facts the floor cites, pinned to v6 commit e788845 and file
│                                    hashes: Primitives (8a2bfb28…), ThreeOrders iffs, Apex, swap Φ,
│                                    SetpointSignal.coupledTick, Plaquette/EndpointKernel. Pointers, not copies.
├── 03-research/
│   ├── post-cut-probes.md           Measured after the screenshot, labelled as measurements, not decisions:
│   │                                sandbox-exec blocks interior/ (EPERM); Lean binary 99 MB vs 2.3 MB plus
│   │                                Cedar-style differential testing; float64 breaks cocycles (use exact
│   │                                rationals); no tag names in core; unversioned repo name; LawHash vs
│   │                                StateHash, with the reason.
│   ├── selection-dynamics.md        From v3 game-simulations RS + X2 (verified against primary texts):
│   │                                copying the better unit with no new input ends in one type; the
│   │                                pairing rule changes outcomes; the archive matters; scoring against
│   │                                peers can point away from the goal. Constant-game finding (Saig–Rosenfeld):
│   │                                grading only against an outside target lets the fittest take over, so
│   │                                payoffs must depend on the others. Share-a-tag gate barely restricts:
│   │                                86% of pairs meet at 4 tags, 97% at 5. Meeting-toy failure modes
│   │                                (winner flips 29.8% under noise). Port matching 22,791 vs 1,848 edges.
│   ├── llm-nondeterminism-and-replay.md   LLM output is not repeatable even at temperature 0; log all
│   │                                model I/O for replay; hosted APIs give no log-probs of supplied text.
│   │                                Bears on principle 5 and forks 1 and 3.
│   ├── grounding-thinkers.md        Primary readings for Levin, Fields, Hoffman, Wolfram (v3) and the
│   │                                C10 standard list (Levin, Deacon, Hoffman, Wolfram, Plato/Aristotle,
│   │                                von Neumann, Shannon). Analogy-only rows marked. Note: Hoffman called
│   │                                evolutionary game theory the best tool for how perception evolved;
│   │                                not a quantum-predictability claim.
│   └── product-and-outreach.md      Your product words in full (Dec 3: ordinary people, democratize,
│                                    gamified, Robinhood-style; Dec 4: ideas as children and legacy; no
│                                    product, no funding; not a solo founder). Outreach: Levin, Hoffman,
│                                    Deacon, Fields, Friston, Bach; collaboration, not an ask; ~100-word
│                                    email led by an artifact; Weinstein provisionally first (later word).
│                                    Candidate wedge you did not reject: people who already run many AI
│                                    sessions on one body of work. Competitor scan: OpenLabs, Sakana
│                                    Digital Red Queen, Agentic Publication Protocol, Inventa, Frontier
│                                    Science, Are.na, Unreasonable Labs.
└── 04-ledger/
    ├── errata-root-files.md         Where README/TAGS are now out of date (A3, A4; "settled" share-a-tag
    │                                gate and tag placement are now ideas; "die out" vs "quiescence,
    │                                never deletion"; system/ "read against" vs Γ0 not readable).
    └── words-not-yet-held.md        Your words v4 does not hold yet: start "lean and small"; no spend
                                     unless an economic outcome is certain; "not a theory of everything";
                                     the full Big Question ("both deterministic and thermodynamic … the
                                     way a bit is causally related to thermodynamics"); "worry about the
                                     mechanics … and the architecture" (T01); "a lot more determinism"
                                     (turn 27); "can always come back to the tags" (C34); your standards
                                     for tag words (T23, T29, T34, T37, T38). Open, never answered: does
                                     the one rule cover content changes; milieu/ folder; winner gains a
                                     tag or parts of the loser; Hilbert-space view of expression space;
                                     telemetry; replay log; what the code repo takes from v3.
```

Also add one line to `context/README.md` that points to the source archives (v3 `research_notes/expression-architecture/`, v3 `inbox/will-said/`, the Antigravity brain folders, the Codex Dec 3 session). Do not copy those archives.

## D. Stale: do not propagate

- **Dec 8 decisions you ripped up:** master gameplan; red-team "Pijul dead"; the resolved spec (Git+jj, tags.tsv, One-Rule hooks, SQLite store, V-Cert, tag table, placement map, Option (c) and the pull test, stage plans); obelisk12.json preset; Rust and Python seed plans; 2031 synthesis forks.
- **Your Dec 8 morning "lets say Pijul".** Later that day you said no one can choose without running the arc.
- **"Eventually fold everything into v5" (Dec 4).** The Dec 8 repo split replaces it.
- **v3 END-TO-END repository mechanics:** a commit per tag change, tag trailers, runner as sole writer, reference runs that award tags, "frozen start", the stance "nothing in v4 until settled".
- **v3 D4 toy-simulation numbers.** Its own verifier found the main result fails at default settings.
- **The Nov 30–Dec 1 meeting-kernel draft.** You rejected it as vague. Only 3 of its 10 steps rest on sources, and 2 of its citations are wrong.
- **Nov 25 system/ ideas:** words never edited; "superseded or they rule"; cases/; label-folder slots; the "tag-worthy" entry tag. Your later word overrides them: "there is no superseding there is no ruling".
- **Tags as battlefronts (Nov 27).** You took the meeting-gate reading minutes later.
- **tags-cross-relation synthesis and INDEPENDENCE-66.** They are about the old words `polarized` and `renormalizable`, and their own hostile check broke them.
- **v5 carryover note `8-v2-v4.md` ("v4 is cone-free").** The Dec 8 floor contradicts it.
- **v5 copies of Primitives and SetpointSignal.** Cite the v6 copies.

## E. Ignore

Process chatter and status pings. Dec 4–5 v5 cone/physics work. The rest of v5/v6, COMPOSED.md, the v6 roadmap. v3 PR work in Codex. WORKFLOW-output.json.

## F. Evidence caveats

- Weaker sources are flagged in the cluster ledgers: v3 lanes G1, G3, G4 (G4 has 15 `[memory]` items), the AI-systems lane of system/works, and P2 (4 of 19 sources read in full).
- The homogenisation citations reached us second-hand through D4. Check them before use.
- Some Antigravity text dumps cut long turns. Full text is in `brain/03db73f9…/.system_generated/logs/transcript_full.jsonl`.
- I compiled `CoreInvariants.lean` under Lean 4.34.0 and a review agent compiled it under 4.36.0: 0 errors in both. Every axiom claim matches `#print axioms`.

## Next step

Billy answers A1–A5. Then one commit to v4: the B fixes plus the C files, in the existing tiers. Estimated work: about one hour.
