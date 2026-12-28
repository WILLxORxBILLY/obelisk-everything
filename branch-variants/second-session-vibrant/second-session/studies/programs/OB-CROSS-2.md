# OB-CROSS-2 cards

## 3-studies/whole-picture-and-reviews/concordance-3e80
- **What the programs are:** Six independent files, 32-word candidate form.
- **What is declared:** Circuit and Typed: 6 cases, the three nonzero profiles times a memory bit. Domain: 8 cases (which of a, b, c get an extra value). Four: 4 words. Unify: 4 joint bits. Partial: 3 ports, 6 lines. Domain's and Four's readings are supplied tables.
- **What is built:** Circuit rebuilds each actor's turn from `other` and `change` (no `turn` word; 160 textual `change`) and composes all 9 ordered pairs. Typed (8 `change`) writes memory as tests on the start profile. Unify: difference, both, either. Partial: `line`, `compose`.
- **What is judged:** 84. Circuit 38: 27 crossing gaps forced 0, 3 closure, 3 legal fusion, 1 fusion free on all cases, 1 loss free, 3 naming the loser [001-003]. Domain 9: 7 `force`, 1 refuted `covers`, 1 `derive` [004]. Four 7: 1 `covers` refuted, 1 `force`, 3 `derive` proved, 2 refuted [005]. Partial 4 `compose`: 1 proved, 3 refuted [006]. Typed 7 `force` [007-008]. Unify 19: 6 `force`, 6 `covers`, 3 `derive`, 2 `build`, 2 `encode` [009-011].
- **In Lean (not on my list; skimmed):** Split (4; Obelisk.Recovery): assumes path composition; gives core factorisation, "return is identity iff embedding is onto". Typed (12; Recovery, Mathlib): closure, crossing, fusion, excluded witness, four states need an injective record. Unify (23; ForceDictionary, StandardComplexity): certifies Unify.obl. All: 0 `sorry`/`axiom`/`native_decide`.
- **What result of the study this carries:** Report.md §3-§5: Circuit matches "closure of the legal domain, fusion, and retained history"; counts 84 and 19 match. Less: Four does not state "four is the minimum"; Unify shows equal marginals for `left` only, not `right`; no program states the probe minima or 16 supports. Unify.lean proves `encode` panels cover, not that width 1 needs a paid step (the report argues it in prose).
- **Beyond the report:** (a,1) is the only legal state that can lose memory after b b. `derive([permit,outcome],coactive)` is empty of content: `coactive` and `outcome` are the same expression. No contradiction seen.
- **Not read:** Lexicon.md, Threads.md, outputs. Linked Lines.obl and Unify.cert.json not found at their paths.

## 3-studies/whole-picture-and-reviews/missing-29078
- **What the programs are:** Seven.obl, Nine.obl, and their Lean certificates. 32-word candidate (`port`, `compare`, `turn`, `covers`). Nine extends Seven by ports H and I.
- **What is declared:** symmetric zero-diagonal comparison table, 7x7 and 9x9.
- **What is built:** delta = G+E+F; D turned by G, E, F (one lap), then again (two laps). `turn` six times, `other` six times, no `change`. The sender order is supplied [012].
- **What is judged:** Seven: 3 `covers` proved. Nine: 2 proved, 1 refuted. `covers(silent,q)` with silent = D+D says q is the same at every port, not that q is zero [013-014].
- **In Lean:** Seven 16 theorems, Nine 17; 0 `sorry`, `axiom`, `native_decide`; import ForceDictionary, StandardComplexity. Every profile is listed by `decide`. So Lean states zero where .obl states only constant. Seven: the one-lap change is zero [015-016]. Nine: it is nonzero at H only (ports 0 and 7 differ), and compare(delta,H) is true [017-018].
- **What result of the study this carries:** Read.md, "In the original seven rows this is silent"; H detects the lap iff its parity to G,E,F is odd; two laps restore. Less: the programs check one H, not the general parity statement. They state nothing of selection, the tie at send five, the repair by I, the 128 or 16,512 censuses, or "two participants necessary". Read.md says so itself. The 16 and 17 theorem counts match.
- **Beyond the report:** in Nine's table, row I equals row A + delta (checked by hand; the Drive note says this, Read.md does not). `anchor = I` is read and never judged; `against` is judged only in Lean.
- **Not read:** check.py, test.py, JSON files.
