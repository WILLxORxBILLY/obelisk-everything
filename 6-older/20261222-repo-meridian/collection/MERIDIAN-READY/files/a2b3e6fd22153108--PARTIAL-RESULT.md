# Edition 3 partial result — stopped, not a V experiment

Predeclared 120-second wall cap, tokens recorded but never enforced. The solo development calibration scored 676/679 (205/205 valid, 471/474 invalid) and recorded 88,521 tokens, which selected the shortest tested candidate on its grid. Calibration and both smokes are not arm observations.

Of the six planned scored runs, only three were started and preserved, in order:

- **A1-1:** Four independent agent sessions actually started together (launch spread 0.0233 s) and each used direct tools. Host final project contained one parser, scoring **676/679** (205 valid, 471 invalid). Tokens 109,458 across the four agents. All four were aborted at the 120-second deadline; the controller-to-preservation interval was 151.145 s, including abort and scoring.
- **A0-1:** Stan alone started, but no deliverable existed at the deadline. This is **missing**, not a numerical 0/679 output from the prior edition-3 scorer. Tokens 30,518. Controller-to-preservation interval 125.814 s.
- **A1-2:** Four independent sessions started together (launch spread 0.0187 s), but no deliverable existed at the deadline. Tokens 120,808. Controller-to-preservation interval 143.005 s.

The three scored runs consumed 260,784 recorded tokens; that was telemetry, not a limit. Neither A1 run logged an outgoing hand-off or `subagent_spawned` event; their hand-off ledgers contain only final-text receipts. Four-way **presence** was achieved, coordination was not demonstrated, and there is no credible arm comparison from one scored parser plus two missing outputs. The smoke-only hand-off is not a scored-run hand-off. The contradictory empty-input diagnostic remained outside the 679-case credit.

Will stopped the edition after A1-2 finished because no agent could see V. A0-2, A1-3, A0-3 did not run. No score, file, or token here supports a V-guided effect. See each run's `summary.json`, events, transcripts, hand-off ledger, and preserved project. Operational V belongs to a separate later instrument, with its own smoke and fresh baseline.
