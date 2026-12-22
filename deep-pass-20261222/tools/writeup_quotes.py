import json,csv,re,sys
csv.field_size_limit(10**9); S=sys.argv[1]
idx={r['label']:r['disk'] for r in csv.DictReader(open(S+'/labels.tsv',newline=''),delimiter='\t')}
O='7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/'; F='1-obl-language/20261222-repo-obelisk-obl-foundations/'
Z1='1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/'
Z2='1-obl-language/obelisk_session_c_0b90a1b2e4db364e_full_dossier.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/'
Q=[
(1,'algorithm','The algorithm is named and defined as a test.','The verifier used here tests whether a requested answer is constant on each class of cases with the same available record.','3-studies/otherness/earlier/Obeliskal-Theory/notes/Glossary.md','2026-12-12'),
(2,'algorithm','Asked to use only the algorithm, the session states the test.','The algorithm tests whether a requested answer is constant across all cases that have the same available record. If two cases share a record and require different answers, that record is insufficient.',O+'45','date unknown (session began 2026-12-11)'),
(3,'algorithm','It must also find the smallest repair.','The Obelisk algorithm is supposed to do more than exhibit a collision. It should determine exactly what must survive to resolve it.',F+'conversation/main.md','2026-12-21'),
(4,'algorithm','Question 1 of the loop.','What is forced? Give the theorem and the smallest premises used.',F+'sources/obelisk-v7/CANON.md','2026-12-17 or later'),
(5,'algorithm','Question 2 of the loop.','What is supplied? Name each choice.',F+'sources/obelisk-v7/CANON.md','2026-12-17 or later'),
(6,'algorithm','Question 3 of the loop.','What is the minimum repair? Prove a lower bound against every permitted rival',F+'sources/obelisk-v7/CANON.md','2026-12-17 or later'),
(7,'algorithm','Question 4 of the loop.','What is the next irreducible reduction? State the remaining implication with its quantifiers',F+'sources/obelisk-v7/CANON.md','2026-12-17 or later'),
(8,'algorithm','Strip away what was supplied.','Use the Obelisk algorithm. Strip everything supplied. Prove it from the actual foundations. No smuggling.',F+'conversation/main.md','2026-12-21'),
(9,'algorithm','Prefer the configuration that supplies least.','the one configuration across all possible sets that contains the least amount of axiomatic or stipulating information',O+'33','date unknown (session began 2026-12-11)'),
(10,'otherness','The starting point.','it is just charge and otherness',O+'45','date unknown (session began 2026-12-11)'),
(11,'core','No clock and no metric at the start.','NO GLOBAL CLOCK NON EUCLIDIAN METRICLESS PRIMITIVES THE GEOMETRY EMERGES AS WITH DYNAMICS',O+'15','date unknown (session began 2026-12-19)'),
(12,'algorithm','The question is given to the algorithm.','The requested answer is an input to the verifier.',O+'45','date unknown (session began 2026-12-11)'),
(13,'algorithm','The algorithm cannot choose the question.','The algorithm exposes that requirement and its exact memory cost. It cannot select the requirement by itself.',O+'45','date unknown (session began 2026-12-11)'),
(14,'history','The Dec 8 starting premises.','expressions exist. they may compete and compose.','6-older/20261222-repo-obelisk-v4/context/03-research/sources/downloads/new-project-gemini-v4-session-print.txt','2026-12-08'),
(15,'proof','The test is a proved statement in v5.','theorem recovery_iff_constant_on_fibres (read : X → Y) (target : X → Z)','6-older/20261222-repo-obelisk-v5/Obelisk/Recovery.lean','2026-12-05 or earlier'),
(16,'history','v6 took the proof over from v5 unchanged.','Proofs unchanged; only imports changed, and names that v6 had already defined are taken from v6.','2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Recovery.lean','2026-12-15 or earlier'),
(17,'core','What the Core program returns.','Produces collisions, minimum probe repair, the smallest observation-preserving finite quotient under the supplied contexts, and executable decision graphs.','3-studies/apps-and-tools/earlier/obelisk-core/README.md','2026-12-13'),
(18,'language','The small language and its outside judgement.','recover(record, query)',F+'sources/spec/D7/text.md','2026-12-18'),
(19,'language','32 words become 31; each expression is an AI session.','reducing the closed lexicon from **32 words to 31 words**',Z1+'01_ARC_OF_REASONING_AND_FORMULATION_CHRONICLE.md','2026-12-21'),
(20,'language','The 31-word version is not built.','at the Phase-1 32-word baseline. Executing the Phase-2 31-word live session harness requires three surgical changes',Z1+'05_SOVEREIGN_31_WORD_AGENT_HARNESS_SPECIFICATION.md','2026-12-21'),
(21,'history','The notebook drawing was shown on Dec 9.','including the December 9 conversation where **you showed Antigravity this very drawing**',O+'6','2026-12-19 or 20'),
(22,'missing','What makes one next step happen is open.','When several distinctions can be supplied, does the expression\'s existing construction force which one is enacted next, or is the complete collection of available interactions itself the required result?',F+'conversation/main.md','2026-12-21'),
(23,'proof','The small language is deterministic.','| The original query calculus is deterministic | **Proved** |',F+'conversation/main.md','2026-12-21'),
(24,'correction','The present state does not always force one direction.','| Every complete prior pair necessarily forces one autonomous direction | **Refuted for the existing implementation before the next request** |',F+'conversation/main.md','2026-12-21'),
(25,'missing','Not established for the axioms alone.','| The original comparison axioms alone compel autonomous execution | **Not established** |',F+'conversation/main.md','2026-12-21'),
(26,'missing','What otherness alone has not given.','The necessity of a particular transformation, physical time, gravity and full quantum mechanics from otherness alone remains unestablished.',O+'45','2026-12-18'),
(27,'language','The other .obl design of Dec 21.','so the compiler can infer minimal persistent state, certify representation changes, or emit concrete failure replays and bit-budget lower bounds',Z2+'01_MASTER_DOSSIER_DOCS/OBELISK_SESSION_FULL_DOSSIER.md','2026-12-21'),
(28,'force','The four names and the four force answers need a chosen translation.','Their relationship to the F5 charge names requires an explicit choice of frame and interpretation.',F+'conversation/main.md','2026-12-21'),
(29,'history','How the strip-away run ends.','.obl. Ground everything in .obl. Everything means not one thing overlooked in this whole session',O+'6','2026-12-20'),
(30,'language','The line that closes the PLAN session.','The language is the logic is the math is the meaning is the memory',O+'5','2026-12-20'),
(31,'language','The 32-word test.','IF YOU CANNOT LIST OUT THE 32 WORDS AND DEFINITIONS THEN YOU DONT KNOW WHAT THE FUCK UR DOING',O+'6','2026-12-20'),
(32,'algorithm','The four report sections that the loop must end with.','End your report with the four mandatory Obelisk sections: (1) What the record forced, (2) What it did NOT force (exact collision witnesses + supplied choices), (3) Exact minimum repair, (4) Next foundational reduction.',O+'29','date unknown (session began 2026-12-12)'),
(33,'algorithm','The job of the algorithm: show the recovery, or show exactly what is missing.','If it does, the Obelisk algorithm should be able to exhibit the recovery.',F+'conversation/main.md','2026-12-21'),
(34,'missing','Least cost and symmetry do not choose the next step.','This means an implementation that automatically chooses the first compatible answer would introduce an additional rule.','5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip!sources/S07.md','2026-12-21'),
(35,'algorithm','The whole algorithm, written as six steps.','The entire algorithm follows. 1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5. Derive the least additional distinction that separates them. 6. Repeat after composition.',O+'28','2026-12-18, 19:23 UTC'),
(36,'algorithm','A no, with the pair and what must be added, is a result.','A "no" with a witness, followed by an exact statement of what must be added, is the designed output of the method.','2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md','2026-12-17, 03:45'),
(37,'algorithm','It does not say whether nature supplies something.','The algorithm tests determinacy relative to supplied records and answers, not whether nature supplies a proposed operation.','3-studies/whole-picture-and-reviews/grand-synthesis-1218-d/Turns.tsv','2026-12-17'),
(38,'core','What the Core program returns, in one line.','The program in `obelisk-core` returns the collision, the minimum probe that repairs it, and the smallest observation-preserving quotient.','2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md','2026-12-17'),
(39,'algorithm','A study names the four questions the Obelisk Algorithm.','Every theorem follows the **Obelisk Algorithm** (`Obelisk.recovery_iff_constant_on_fibres` / `Comp13.universal_recovery_iff`): 1. **What is forced?** Minimal hypotheses with single-premise assumption stripping. 2. **What is supplied?** Explicit colliding witness pairs','4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-paper-discovery-20261220/works.csv','2026-12-17 or later'),
(40,'algorithm','A Lean file names the three parts of the algorithm.','Formalizes and kernel-verifies the core **Obelisk Algorithm** (`Finite.swift:collision`, SOS-DP `protection` minimum-probe repair, and `closePartition` Moore/Myhill-Nerode quotient closure)','3-studies/outside-problems/lane3-dynamic-ports-noisy-synthesis-and-approval/lean/ObeliskAlgorithmForcedSynthesis.lean','date unknown'),
(41,'algorithm','What must be kept, in one sentence.','A distinction is indispensable exactly when erasing it identifies two admissible possibilities that some required encounter can distinguish.',O+'28','2026-12-18, 19:23 UTC'),
(42,'algorithm','Take away each assumption in turn.','Remove each disputed assumption in turn and record whether the conclusion survives.',F+'sources/obelisk-v7/CANON.md','2026-12-17 or later'),
(43,'history','The first reading of the notebook page links Model Calls to the later work.','You\'re trying to obtain the identity of something through its relationships to alternatives.','4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.js','2026-12-20','6.1.5690'),
(44,'history','The same answer names the link.','There is a striking continuity between the little prompt-engineering exercise at the bottom of this page and the subsequent formal investigation into **how much of a thing is determined by what it excludes.**','4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.js','2026-12-20','6.1.5690'),
(45,'core','In Core, the crossing sign gives AND; with XOR this makes every finite yes/no function.','The crossing sign yields AND. Together with XOR and constants this expresses every finite Boolean function.','3-studies/apps-and-tools/earlier/obelisk-core/README.md','2026-12-13'),
(46,'core','Core names its source line.','The archived user statement is “the axiom is the algebra. y = binary x sign”.','3-studies/apps-and-tools/earlier/obelisk-core/PROVENANCE.md','2026-12-13'),
(47,'history','The Dec 13 session that packaged the algorithm.','Yes, Claude can run the Obelisk algorithm locally. The complete research system is still distributed across several components.','3-studies/obl-language/rust-lean-review-01a288cc/dec13-18/Sessions.md','2026-12-13'),
(48,'history','Python is not part of it.','Python never became part of the mathematical algorithm.','3-studies/obl-language/rust-lean-review-01a288cc/dec13-18/Sessions.md','2026-12-13'),
(49,'core','Core is binary x sign, compiled.','I compiled binary × sign into a standalone native executable.','3-studies/obl-language/rust-lean-review-01a288cc/dec13-18/Sessions.md','2026-12-13'),
(50,'history','The request: the algorithm in its entirety.','Include the asymptotic orthogonality machinery. What else did you miss? I said in its entirety.','3-studies/computation/pnp-resume-01a29159/orthogonality/01a26fb9.md','2026-12-13'),
(51,'core','The algebra, in one line.','the axiom is the algebra. y = binary x sign',O+'40','2026-12-12'),
]
ws=lambda t: re.sub(r'\s+',' ',t).strip()
out=open('deep-pass-20261222/claims/WRITE-UP.jsonl','w')
for row in Q:
    n,topic,c,q,f,d=row[:6]; fixed=row[6] if len(row)>6 else None
    t=open(idx[f],encoding='utf8',errors='replace').read(); L=t.split('\n'); w=ws(q)
    line=fixed or next((i+1 for i in range(len(L)) if ws(" ".join(L[i:i+12])).find(w)!=-1 and ws(" ".join(L[i+1:i+13])).find(w)==-1),None)
    out.write(json.dumps(dict(id=f'WRITE-UP-Q{n}',topic=topic,claim=c,quote=q,file=f,line=line,date=d),ensure_ascii=False)+'\n')
    print(f'Q{n}',line, '' if line else 'NOT FOUND '+q[:60])
