# Brief: the formal companion pages state the current model (tracker #233)

Owner: alpha-trion (subagent of the head session `b7231f99`). Reviewer: to be named by the head (not the owner).
Branch: `worktree-agent-ac806975013cf5734`, cut from `claude/head-b7231f99-20261113` at `5ad45be9`.

Agent-written summary of the head's brief. The formal companion pages other than RULES.md still stated, as if
current, pictures that rulings have ended (tracker #229's drift check: about 118 lines on `main`). Clear them in
GAPS.md, ONTOLOGY.json, ONTOLOGY.md, TRACE.md, SIGNATURE.md, SYNTAX.md, REVIEW.md and STATUS.md: each page states the
current model, with history kept out of the way and nothing lost. Order of preference: remove to history (verbatim,
`theory/history/FORMAL-PAGES-history-20261114.md`), restate in the approved text's words, mark (only where a table or
machine-read structure needs the entry). Each page's opening says what it is and where the current model is stated.
State Law formulas stay as the approved text has them. Change record TC-047, index row; `make pins`; the register
check (no row may change); `check_state_law.py`; `check_docs.py`; `make check`; `check_all.py`. No Lean build, no
push, nothing downloaded. Authority: W-105 (ledger `dec-20261114-b7231f99-msg-8360`) and Will's typed direction of
2026-11-14 (ledger `dec-20261114-b7231f99-msg-9637`): "we need the whole repo to be on the same page and not
regressive and entropic". Not touched: RULES.md, LEAN.md, THEORY.md, CURRENT-POSITION.md, APPROVALS.jsonl,
claims-bindings.json, current.md, .github/, package/, theory/proofs/.

Mid-task additions from the head: restate ONTOLOGY.json I23's `formal` in the approved names and check it with
tracker #220's extended guard (commit ddb2d60e); run the drift check of commit b7e0db29 (with the tent and drawing
rules, W-085 to W-087, and "nothing inside the cone", W-089) with `--pictures` and `--only` on the eight pages.
