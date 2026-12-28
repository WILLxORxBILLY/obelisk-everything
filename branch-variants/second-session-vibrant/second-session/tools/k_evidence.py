# Evidence records for the "are you sure" corrections and for the new live-Drive files. Quotes are checked by bw_check.py.
import json
S = '/tmp/claude-0/s/359679107335/scratchpad'
OB = '7-background/20261222-observatory-context-NOT-AUTHORITATIVE/'
JS = OB + 'Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js'
CAN = '1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md'
RS = '1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/'
MAIN = '1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md'
REC = '5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!'
LOC = '3-studies/apps-and-tools/earlier/obelisk-local/'
CORE = '3-studies/apps-and-tools/earlier/obelisk-core/'
DL = 'drive-live-20261222/'
R = []
def add(i, quote, file, line, date, speaker, claim): R.append(dict(id=i, quote=quote, file=file, line=line, date=date, speaker=speaker, claim=claim, topic='second check'))
# --- the Dec 13 exchange, in order
add('K-001', 'So we’ve solved the p vs np problem', JS, 6900, '2026-12-13 18:46 UTC', 'user-typed', 'The exchange is about whether P versus NP is solved.')
add('K-002', 'The force theorem leaves \\(P\\) vs. \\(NP\\) unresolved.', JS, 7440, '2026-12-13 19:07 UTC', 'ai', 'The AI says the force theorem does not settle it.')
add('K-003', 'THE FUCKING ALGORITHM IS THAT PROCEDURE. AND IF YOU ARE NOT AWARE OF THAT THEN YOU NEED TO COMPILE AND COMPOSE THE SOURCE CODE FOR THE ALGORITHM THAT SOLVES P VS NP IN A SANDBOX NOW.', JS, 7461, '2026-12-13 19:10 UTC', 'user-typed', 'The same message calls it the algorithm that solves P versus NP.')
add('K-004', 'I compiled both original Obelisk force procedures into native Swift and ran them in the local sandbox. **Both decide individual instances exactly within their work limits. Neither resolves \\(P\\) vs. \\(NP\\).**', JS, 7862, '2026-12-13 19:23 UTC', 'ai', 'The AI built two force procedures; neither settles P versus NP.')
add('K-005', 'did you fuck up my algorithm?', JS, 8334, '2026-12-13 20:00 UTC', 'user-typed', 'A user message asks whether the algorithm was changed.')
add('K-006', 'This is a byte-for-byte copy of the pre-extension archive', JS, 8451, '2026-12-13 20:10 UTC', 'ai', 'The AI hands back the first Core build, without the force procedures.')
add('K-007', 'Use the binary × sign force logic.', JS, 8906, '2026-12-17 17:42 UTC', 'user side', 'An order names the binary x sign force logic.')
add('K-008', 'Use the full native Obelisk force logic', JS, 9149, '2026-12-17 18:02 UTC', 'user side', 'First of 45 user-side rows with this wording (2026-12-17 18:02 to 12-18 02:04 UTC), counted by script.')
add('K-009', 'Use the full native Obelisk algorithm', JS, 18060, '2026-12-18 03:34 UTC', 'user side', 'One of 26 user-side rows with this wording (2026-12-18 02:25 to 19:19 UTC), counted by script.')
add('K-010', 'Which statement do you mean by the singular axiom?', JS, 5254, '2026-12-13 17:26 UTC', 'ai', 'The AI asks which statement is the singular axiom.')
add('K-011', 'The algorithm itself is remarkably compact.', JS, 146, '2026-12-13 14:08 UTC', 'ai', 'The AI sets the algorithm (the test) apart from the broader machinery.')
add('K-012', 'The broader quantum, memory, composition and dynamics machinery lives in separate modules.', JS, 146, '2026-12-13 14:08 UTC', 'ai', 'The wording for the machinery comes from the AI answer.')
add('K-013', 'For every encoded formula, the switch is forced false in every valid completion exactly when the formula is unsatisfiable.', JS, 7428, '2026-12-13 19:06 UTC', 'ai', 'On Dec 13 the force procedure is the force switch for one encoded formula.')
add('K-014', 'If the same force procedure always reads the switch in polynomial time, that one procedure proves \\(P=NP\\).', JS, 7452, '2026-12-13 19:07 UTC', 'ai', 'The one procedure is a fast one that reads the switch on every input.')
add('K-015', 'Both derivations start from the same binary × sign rule, the same encoding, and the same switch.', JS, 7452, '2026-12-13 19:07 UTC', 'ai', 'Both results start from the same rule.')
add('K-016', 'USE THE FUCKING OBELISK ALGORITHM WHEN ALL ELSE FAILS', JS, 17034, '2026-12-18 01:59 UTC', 'user side', 'An order names the algorithm.')
add('K-017', 'I’ll run the eight-input obstruction through Obelisk’s native force graph, phase fold and recovery operations.', JS, 17037, '2026-12-18 01:59 UTC', 'ai', 'The AI answers that order with the force procedures and the test together.')
# --- CANON.md
add('K-020', '# Obelisk proof and algorithm index', CAN, 1, 'undated', 'ai', 'Title of CANON.md.')
add('K-021', 'Use the full native engine first. The 12 Swift files include ForceGraph, GroupCurvature and PhaseFold.', CAN, 67, 'undated', 'ai', 'CANON.md says to use the later Core build first.')
add('K-022', 'The older nine-source /Users/will/Developer/obelisk-core-frozen baseline is for reproducing pinned historical requests.', CAN, 69, 'undated', 'ai', 'The first Core build is an older baseline.')
add('K-023', '## Assumption stripping and collision loop', CAN, 15, 'undated', 'ai', 'The four questions stand under this heading, not under the word algorithm.')
add('K-024', 'Use the 84-tool obelisk-local suite alongside it.', CAN, 67, 'undated', 'ai', 'CANON.md says to use the 84 tools alongside the native engine.')
add('K-025', 'Binary × sign compiler', CAN, 78, 'undated', 'ai', 'CANON.md also indexes the binary x sign compiler.')
# --- one preservation rule
add('K-030', "## D4. One preservation rule (author's item 3)", '1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md', 1, 'undated', 'ai', 'The .obl spec records one preservation rule as the author\'s item.')
add('K-031', 'The seven constructions in the table are derived uses of the rule, not language primitives.', '1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md', 11, 'undated', 'ai', 'Force and recovery are derived uses of one rule.')
add('K-032', 'This single criterion supports the following constructions.', OB + 'GrandRead/history/P17', 149, '2026-12-18 20:52 UTC', 'user side', 'A user-side text of Dec 18 says one criterion supports force, recovery and five more constructions.')
add('K-033', 'None needs a separate primitive instruction.', OB + 'GrandRead/history/P17', 196, '2026-12-18 20:54 UTC', 'user side', 'Same text.')
# --- Dec 20 and 21
add('K-040', 'The language is the logic is the math is the meaning is the memory', OB + 'Grand150/src/5', 6320, '2026-12-20 13:33 UTC', 'user-typed', 'A user-typed message states a oneness.')
add('K-041', 'I was separating things you meant as identical.', OB + 'Grand150/src/5', 6326, '2026-12-20', 'ai', 'The AI reply.')
add('K-042', 'There is a striking continuity between the little prompt-engineering exercise at the bottom of this page and the subsequent formal investigation into **how much of a thing is determined by what it excludes.**', OB + 'GrandRead/history/5', 2794, '2026-12-20 02:32 UTC', 'ai', 'The one reading in the record of the two Model Calls lines.')
add('K-050', 'I ran the actual Obelisk algorithm.', MAIN, 2558, '2026-12-21 00:11 UTC', 'ai', 'In the newest saved conversation the AI says it ran the algorithm.')
add('K-051', 'The Obelisk algorithm is supposed to do more than exhibit a collision. It should determine exactly what must survive to resolve it.', MAIN, 3086, '2026-12-21', 'ai', 'The test alone is not the whole of it.')
# --- the overnight sessions (rebuilt from screen recordings)
add('K-060', 'I verified both pairings through the actual Obelisk Core algorithm. All eight native force judgments passed.', REC + '06-sprint30b/Fork-0527-to-0547-reconstruction.md', 55, 'screen clock, night of 2026-12-20 to 21; not established UTC', 'ai', 'In the overnight sessions the name is on the Core program.')
add('K-061', 'force what follows from .obl and obelisk algorithm', REC + '06-sprint30b/Fork-0527-to-0547-reconstruction.md', 149, 'screen clock, night of 2026-12-20 to 21; not established UTC', 'user side', 'An overnight order pairs .obl with the algorithm.')
add('K-062', 'everything dating back only to December, nothing pre December.', REC + '05-sprint30-completion/Fork-pre6AM-load-bearing-supplement.md', 175, 'screen clock, night of 2026-12-20 to 21; not established UTC', 'user side', 'An overnight order sets pre-December material apart.')
# --- other uses of the name
add('K-070', 'driven by the **Obelisk Algorithm**: formulate a sharp structural conjecture', '4-outside-problems/24cell_contextuality_dossier_p1_p15/24cell_dossier_sources_lean4_ontology_and_code.zip!24cell_contextuality_dossier_p1_p15/01_MONOLITHIC_HUMAN_AND_AI_DOSSIER.md', 41, '2026-12-22 (file date)', 'ai', 'The newest dated text uses the name for a research loop.')
add('K-072', 'The native Obelisk algorithm itself preserves earlier expressions.', OB + 'Grand150/src/33', 5739, '2026-12-18', 'ai', 'The name is on the Core program as code.')
add('K-073', '# II. Preserve the original Obelisk algorithm', OB + 'Grand150/src/6', 12036, '2026-12-20', 'ai', 'The name is on a contact rule.')
add('K-074', "why isn't there an algorithm for how the cells are configured?", '6-older/20261222-repo-obelisk-v3/reports/20261124-72h-turn-ledger.md', 1980, '2026-11-22', 'user side', 'Before December an algorithm for the cone is asked for.')
add('K-075', "it's really actually on me to come up with a good algorithm for the geometry", '6-older/20261222-repo-obelisk-v3/research_notes/expression-architecture/end-to-end/ledger/process-part1.md', 1415, '2026-11-17', 'user side', 'Before December an algorithm for the geometry is still to be made.')
add('K-076', 'use the obelisk algorithm to find the invariant across them. derive it from otherness and charge alone.', OB + 'GrandRead/history/66', 597, '2026-12-12', 'user-typed', 'An early dated use of the name.')
# --- code
add('K-080', 'Tests forall i<j, W(i)==W(j) => q(i)==q(j); returns canonical first-appearance Decoder or lexicographically least Collision(i, j).', RS + 'dictionary.rs', 209, 'undated', 'code', 'The word covers: the test over every record value.')
add('K-081', 'Scans fibre W^-1(w) in index order 0..N-1 into 4-valued lattice: Infeasible | ForcedFalse(i_0) | ForcedTrue(j_0) | Free(i_0, j_0).', RS + 'dictionary.rs', 219, 'undated', 'code', 'The word force: the same check for one record value.')
add('K-082', 'switch(n_vars: Nat, clauses_3cnf) -> ForceVal', RS + 'dictionary.rs', 228, 'undated', 'code', 'The word switch: the Dec 13 force switch, a third word.')
add('K-083', 'for cost in 0..=max_budget {', RS + 'dictionary.rs', 1405, 'undated', 'code', 'A loop that tries new columns at rising cost and stops at the first that passes the test.')
add('K-084', 'IV. Force-Logic Judgments', RS + 'dictionary.rs', 207, 'undated', 'code', 'Force-Logic is the name of a group of words.')
add('K-085', 'Integrated Obelisk. One target per state.', LOC + 'src/obelisk_local/analysis.py', 103, 'undated', 'code', 'One obelisk-local tool runs the test, the repair and the closure in one call.')
add('K-086', 'Enumerate a bounded, declarative finite model and apply exact recovery.', LOC + 'src/obelisk_local/model.py', 1, 'undated', 'code', 'One obelisk-local tool builds every case from declared variables.')
add('K-087', 'result["forced"] = .bool(separating == nil)', CORE + 'Sources/ForceGraph.swift', 78, 'undated', 'code', 'The later Core build has a force procedure that searches for the opposing case itself.')
add('K-088', 'For a new problem, identify the admissible cases or mathematical domain, the observable record, the demanded distinction, and the operations actually available. Encode these as data.', CORE + 'CLAUDE.md', 5, 'undated', 'ai', 'The Core guide gives the framing of a problem to the AI that calls it.')
add('K-089', 'If the original question is open-ended, propose a finite test and explain what it covers.', LOC + 'CLAUDE.md', 12, 'undated', 'ai', 'The obelisk-local guide gives the framing to the AI that calls it.')
# --- the files that reached the live Drive folder on 2026-12-22 at 22:53 UTC (not in the repo)
MAP = DL + 'BREAKTHROUGH-READING-MAP.md'
add('Y-live-01', 'Force is unique attained answer on a **nonempty** fibre, not mere lack of counterexample.', MAP, 10, '2026-12-22 21:15 UTC (file time)', 'ai', 'The reading map states what force is.')
add('Y-live-02', 'The original native sessions are not fully available. This map is an index to the screen-visible claims and independently archived source files that actually survive.', MAP, 5, '2026-12-22 21:15 UTC (file time)', 'ai', 'What the reading map is.')
add('Y-live-03', 'lists Beal 70, Fork 29, Atlas 13, Blueprint 9, Portfolio 0.', MAP, 0, '2026-12-22 21:15 UTC (file time)', 'ai', 'The count of open boundaries by session: 121.')
add('Y-live-04', 'UI clock labels are not established UTC.', MAP, 5, '2026-12-22 21:15 UTC (file time)', 'ai', 'Times in the rebuilt reports are screen clock times.')
add('Y-live-05', '"original_native_transcript_gap_count": 121', DL + 'Codex-Obelisk-v11-portable-master-verification-kit.zip!V11-MASTER-RECEIPT.json', 0, '2026-12-22 21:45 UTC (file time)', 'ai', 'The version 11 receipt counts 121 open gaps.')
add('Y-live-06', 'It is not a new mathematical proof, and an original agent\'s reported Lean check is not our independent compiler replay.', MAP, 5, '2026-12-22 21:15 UTC (file time)', 'ai', 'Limits the reading map states for itself.')
add('Y-live-07', 'production compiler explicitly unchanged', MAP, 0, '2026-12-22 21:15 UTC (file time)', 'ai', 'The overnight work did not change the production compiler.')
add('Y-live-08', "Fork's broader asymptotic P≠NP characterization explicitly is not a proof of P≠NP.", MAP, 0, '2026-12-22 21:15 UTC (file time)', 'ai', 'The overnight P versus NP work is not a proof.')
with open(S + '/bw/d/sure/K-evidence.jsonl', 'w', encoding='utf8') as f:
    for r in R: f.write(json.dumps(r, ensure_ascii=False) + '\n')
print(len(R), 'records written')

# ---- second batch (appended)
R2 = []
def add2(i, quote, file, line, date, speaker, claim): R2.append(dict(id=i, quote=quote, file=file, line=line, date=date, speaker=speaker, claim=claim, topic='second check'))
add2('K-018', 'Your words were **“the axiom is the algebra. y = binary x sign”**', JS, 5934, '2026-12-13 17:42 UTC', 'ai', 'The AI takes binary x sign as the axiom.')
add2('K-034', 'Force Restrict to one occupied record value.', OB + 'GrandRead/history/P17', 151, '2026-12-18 20:52 UTC', 'pasted on the user side', 'Force as one use of the single rule.')
add2('K-035', 'Recovery Check preservation across all cases.', OB + 'GrandRead/history/P17', 152, '2026-12-18 20:52 UTC', 'pasted on the user side', 'Recovery as one use of the single rule.')
add2('K-052', 'The proof uses the existing `.obl` evaluator, the original Obelisk Core binary, the local Obelisk compiler and Lean 4.36.', MAIN, 2564, '2026-12-21 00:11 UTC', 'ai', 'What the AI used when it said it ran the algorithm.')
add2('K-053', 'Original force-switch encoding and singleton graph propagation.', CORE + 'PROVENANCE.md', 13, 'undated', 'ai', 'Core notes give the force switch its own origin.')
add2('K-054', 'Reconstruction of the four native Codex research views recorded on the phone on December 21.', REC + '01-previous/Codex-midnight-to-morning-breakthrough-chain.md', 3, '2026-12-22 (recovery pass)', 'ai', 'The overnight sessions were recorded on December 21.')
add2('K-055', 'the last visible answers near 10:47–10:49 AM', REC + '01-previous/Codex-midnight-to-morning-breakthrough-chain.md', 3, '2026-12-22 (recovery pass)', 'ai', 'The screen clock of the overnight sessions runs to about 10:49 AM.')
add2('K-077', 'can i throw an llm into be the answerer?', OB + 'GrandRead/history/129', 368, '2026-11-17', 'user-typed', 'The Nov 17 exchange is about a model as the answerer.')
add2('K-090', 'inductive Term (I : Type) where', '3-studies/exchange-and-witnesses/compose-audit-3e80/Strict.lean', 4, 'undated', 'code', 'A 24-line Lean file defines input, other and change.')
add2('K-091', 'rw [Obelisk.recovery_iff_constant_on_fibres]', '3-studies/exchange-and-witnesses/compose-audit-3e80/Strict.lean', 19, 'undated', 'code', 'The same file ties them to the recovery theorem.')
add2('K-092', '# Signed crossings and live recovery in Boolean DAGs', '3-studies/computation/multi-cut-complexity/obelisk-algorithm/REPORT.md', 1, 'undated', 'ai', 'A cost study of circuits in a folder named obelisk-algorithm.')
add2('K-093', 'For each failed implication give admissible x and y with the same record and different targets.', CAN, 20, 'undated', 'ai', 'Question 2 of CANON.md asks for the colliding pair.')
KIT = DL + 'Codex-Obelisk-v11-portable-master-verification-kit.zip!'
PAS = DL + 'Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!'
add2('Y-live-09', 'All 121 overnight native dialogue gaps remain explicitly separate.', KIT + 'README.md', 9, '2026-12-22 22:30 UTC (file time)', 'ai', 'The version 11 kit counts 121 open gaps.')
add2('Y-live-10', 'forcibly using obelisk algorithm and rooted in .obl target', PAS + 'sources/SRC-6c8bc385c49fe0c2-RECOVERED-PASSAGES.md', 11, 'screen clock 9:57 AM, 2026-12-21', 'user side', 'A later order names the algorithm and gives no steps.')
add2('Y-live-11', 'No response to the 9:57 AM handoff is visible.', PAS + 'sources/SRC-6c8bc385c49fe0c2-RECOVERED-PASSAGES.md', 13, '2026-12-22 (recovery pass)', 'ai', 'No answer to that order was recovered.')
add2('Y-live-12', 'The production compiler remains unchanged.', PAS + 'sources/SRC-7028a478beaee579-BLUEPRINT-NATIVE-ADJUDICATION.md', 47, '2026-12-22 (recovery pass)', 'ai', 'What runs: the production compiler was not changed overnight.')
add2('Y-live-13', 'Original session recovery remains pending native evidence.', KIT + 'START-HERE-v11.md', 4, '2026-12-22 22:30 UTC (file time)', 'ai', 'The original sessions are still not recovered.')
add2('Y-live-14', '327 additional Markdown, LaTeX and .obl objects', MAP, 67, '2026-12-22 21:15 UTC (file time)', 'ai', 'More recovered objects exist that are not in the folder.')
add2('Y-live-15', 'The full archive is not included here.', KIT + 'README.md', 2, '2026-12-22 22:30 UTC (file time)', 'ai', 'The 11.28 GB master is not in the Drive folder.')
with open(S + '/bw/d/sure/K-evidence-2.jsonl', 'w', encoding='utf8') as f:
    for r in R2: f.write(json.dumps(r, ensure_ascii=False) + '\n')
print(len(R2), 'records written (second batch)')
