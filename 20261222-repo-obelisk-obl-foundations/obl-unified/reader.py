from pathlib import Path
exec(Path('layout.py').read_text())
I=Path('../obl-implementation-edition')
E=Path('../obl-complete-edition')
records=json.loads(Path('traces.json').read_text())
stats=json.loads(Path('graph_stats.json').read_text())
entries=[]
def book():
 page('','home',dark=True,title='Obelisk  /  Unified edition')
 tx(M,35,'OBELISK     /     .OBL',13,'Bold',lime)
 tx(W-M,35,'PRIVATE     20 DEC 2026',10.8,'Bold',white,'right')
 tx(M,93,'From a distinction',34,'Serif',white)
 tx(M,135,'to a working system',33,'Serif',white)
 tx(M,174,'The language, its proofs and its future use',15,'Body',lime)
 items=[('Read the argument','start'),('Four distinctions & force logic','four'),('Computation & combinatorics','syntax'),('Interaction, choice & memory','a1'),('The working handoff','task'),('Ontology, compiler & evidence','graph'),('What still requires a decision','decide'),('Reference & interactive examples','reference')]
 for i,(t,k) in enumerate(items):
  y=202+i*53;bg=lime if i==0 else '#224D4B'
  rect(M,y,L,46,bg,8);tx(M+14,y+28,t,15.3,'Bold',ink if i==0 else white,maxw=278)
  tx(W-M-13,y+28,str(numbering.get(k,'')),13,'Bold',ink if i==0 else lime,'right');hit(k,M,y,L,46)
 tx(M,655,'Tap any section. Page numbers also work offline.',13,'Body',white)
 s='01   /   Meaning'
 folio('start',s,'One bit of evidence','Linked session 01a29580  /  lines 1288 and 1331  /  F16',
 'Someone tells you that two hidden bits disagree. Can both be one? You can answer **no** without knowing either bit. Now suppose you hear that they agree. The same question has no unique answer.',
 tab('Hidden bits|Disagree?|Both one?','00|0|0','01|1|0','10|1|0','11|0|1'),
 law('A question says what to ask. A record says what is known. **Force logic** tells you what every compatible case must answer.'),
 'This is the thread through the system. A proof must cover the right cases. A program must compute the promised result. A memory must keep enough evidence to repeat that judgment after the next permitted action.',
 links=[('See the .obl test','file'),('Start at the primitives','pri')])
 folio('pri',s,'What has to be supplied','01a267c5 lines 428, 440  /  01a267dc line 260  /  F1-F4',
 '“1. positivity exists” and “two alternatives” are the early statements. “The dualities emerge” is the test of the construction. Here is the precise model used below.',
 law('**Items** belong to U. **Otherness** D takes two items and returns a bit.\nD(a,a) = 0   ·   D(a,b) = D(b,a)\nAt least one pair has D(a,b) = 1.'),
 'Existence alone permits a single silent item. A positive comparison still permits many items. Having two possible replies places no such limit on the number of things being compared.',
 '**Query.** Fix a and vary the probe x. The function qₐ(x) = D(a,x) is a question. Its ordered replies form its profile. Compare two replies under the same silent, symmetric, positive binary rule. The only table on two bits is XOR.',
 'Applying this rule pointwise to questions on a common probe is the recursive construction. Independent starting frames need alignment first.')
 folio('four',s,'The four distinctions','F5-F8  /  Distinctions.lean  /  DistinctionGroup.lean',
 law('**IS  ↔  ISN’T**\n**IS BOTH  ↔  IS NEITHER**'),
 'Take D(a,b) = 1 and rows A and B anchored at a and b. Add replies by XOR. See how each question responds on those two probes.',
 tab('Name|Question|At a|At b','is|A|0|1','isn’t|B|1|0','is both|A + B|1|1','is neither|A + A|0|0'),
 '“Is both” answers yes on each of these two probes. At a third probe where A and B agree, their sum answers no. “Is neither” is the zero question here.',
 'Coefficients (u,v) specify uA + vB. Evaluating it on (a,b) gives (v,u). This explains why “is” has charge coordinates 10 and ordered replies 01.',
 links=[('How the pairs exchange','dual'),('Compare force results','force')])
 folio('dual',s,'How the dualities act','F5 and F8  /  Distinctions.lean, exchIs and exchBoth',
 'Fix the frame and read down each column. Swapping the two replies exchanges the first pair. Swapping and complementing exchanges the second.',
 tab('Start|Swap|Swap, then flip','is|isn’t|is','isn’t|is|isn’t','is both|is both|is neither','is neither|is neither|is both'),
 'The two permutations commute. Only the first fixes 00. The second therefore needs more than linear turns, all of which fix zero.',
 law('In the real port model the four directions are (0,1), (1,0), (1,1) and (1,−1). The last is a genuine direction. Its charge label 00 is a separate convention.'),
 'On real vectors let X interchange the components and Z negate the second. XZ = −ZX. Their product squares to −I. Passing to directions hides the sign. The signed representation supplies extra structure.')
 folio('force',s,'Four possible verdicts','D4  /  F15-F16  /  Four.obl, judgments 0-7',
 'Let X contain the cases the formulation allows. For a record R and observation r, the fibre F is the set of x with R(x) = r. Collect q(x) over F.',
 tab('Support|Verdict|What to show','empty|infeasible|no match','0 only|forced 0|exists, all 0','1 only|forced 1|exists, all 1','0 and 1|free|one of each'),
 law('R = r forces q = y exactly when F is occupied and every member gives y.'),
 'A reply is possible if some compatible case gives it. It is necessary if it is the sole possibility. A search that runs out of budget returns unknown. If the observation has no compatible case, neither bit is licensed.',
 '“Free” is a definite result. The evidence permits both answers. A deterministic evaluator can certify that fact.',
 links=[('Try four observations','forceDemo0'),('Why four differs from four','support')])
 folio('support',s,'The same bits, two algebras','Composition.lean  /  distinct  /  correlation counterexample',
 'Encode a support set by two bits saying whether 0 occurs and whether 1 occurs. In this convention 11 means one question has two possible replies. The F5 profile 11 means yes on both probes.',
 law('**Combine alternative cases** by union.\n11 OR 11 = 11.\n**Fuse question profiles** by disagreement.\n11 XOR 11 = 00.'),
 'There is no relabeling that preserves both operations. Every set united with itself stays itself. Every profile fused with itself becomes zero. A bijection cannot turn four distinct fixed values into one.',
 tab('Compatible pairs|Each bit alone|XOR','00, 11|free|forced 0','01, 10|free|forced 1','all four|free|free'),
 'Keep the joint possibilities when a later query can test correlations. Individual force verdicts cannot reconstruct them.')
 folio('recover',s,'From one observation to all','F15-F17  /  Composition.lean, local_global, compose, joint',
 'Write R ⊢ q when every attained record value forces one answer to q. The following tests coincide.',
 law('R(x) = R(y)  ⇒  q(x) = q(y)\nΔq ⊆ ΔR\nq(x) = decoder(R(x)) on the admitted cases.'),
 'Δq is the set of pairs q tells apart. If each occupied fibre has one answer, store that answer against the fibre. This gives the decoder. If two cases share a record but need opposite answers, no decoder can work.',
 '**Compose.** If R determines M and M determines q, then R determines q. For several questions, R suffices exactly when it determines every component. The joint answer is the coarsest sufficient record if arbitrary labels are permitted.',
 warn('In the opening example, disagreement 1 forces product 0. Disagreement 0 groups 00 with 11. They refute recovery from disagreement alone.'))
 s='02   /   Computation'
 folio('syntax',s,'What a program can say','D1-D7  /  F9-F14  /  finite-1 is a proposed profile',
 'A formulation fixes X, the admissible cases, S, the jointly available readings, T, the required answers, A, the permitted constructions and actions, and C, the cost. Attach E to specify what a replacement must preserve.',
 law('**One kind of expression**   a query\n**input**   a supplied reading\n**other(p,q)**   p ⊕ q, disagreement\n**change(p,q)**   pq, joint positivity\n**recover(R,q)**   the external judgment R ⊢ q'),
 'Recursive comparison needs only input and other. Repeated leaves cancel in pairs. The paid product extends the functions expressible. With a unit, NOT x = 1 ⊕ x and OR = x ⊕ y ⊕ xy.',
 'The executable reader uses read for supplied columns and covers for finite recovery. Its 32 words also declare worlds, transform states, search and check claims.',
 links=[('All 32 entries','words'),('Actual source','file')])
 folio('file',s,'A complete inference','Four.obl  /  Four.json  /  pinned Rust evaluator',
 'Give the four cases the same order as on page 2. These are complete statements from the new test.',
 law('model Four { case [ff, ft, tf, tt] }\nread a = [0,0,1,1]\nread b = [0,1,0,1]\nread difference = other(a,b)\nread joint = change(a,b)\nprove force(difference,1,joint,0)\nprove force(difference,0,joint,"free")\nrefute covers(difference,joint)'),
 'The evaluator found 01 as the first witness to forced zero. For equal bits it returned 00 and 11 as opposing witnesses. In the extended test, reading 9 yields “infeasible”.',
 '**Syntax matters.** Three arguments to force ask whether a bit is fixed. Four request a specific bit or status. A forced zero proves the three-argument claim and refutes the expectation 1.',
 links=[('Try it','forceDemo0'),('Recover the product','derive')])
 folio('derive',s,'A proof or a pair','F17  /  Calculus.lean  /  Four.obl, judgments 8-12',
 'Retain a as well as the disagreement d. Since b = d ⊕ a, the product is a when d = 0 and zero otherwise. One repair is a · (1 ⊕ d). The evaluator also synthesized the equivalent a ⊕ da.',
 law('For finite, jointly available Boolean reads S, S⊥ consists of pairs hidden by every read. S⊥⊥ consists of questions constant on those pairs. With constants, XOR and product, that is exactly the set of derivable questions.'),
 'Proof by construction. Split on each read. At a leaf, emit its common target bit. An empty leaf can use 0. A mixed leaf gives a collision. Join subterms with\nno ⊕ p · (yes ⊕ no).',
 'The reverse follows by induction. Each gate preserves agreement on its inputs. The proof grants no cheap search or independent access to the target values.')
 folio('cost',s,'The price of a distinction','F9-F11  /  Adder.lean  /  Composition.lean, one_required',
 'The sign construction tests whether x differs from x(−1)^y. Only a positive mark can change, and only when y is one. The difference bit is xy. The pairing construction β(pA,qB) = pq needs controllable placement on both axes.',
 law('**Three-input adder**\nsum = a ⊕ b ⊕ c\ncarry = a ⊕ (a ⊕ b)(a ⊕ c)'),
 'Guess the majority equals a. Flip only when b and c both disagree with it. One product suffices. At c = 0 the carry is ab. XOR expressions with constants have even parity on this four-row square. The product has one positive row. One product is necessary.',
 tab('Future question|Classes|Fixed bits','parity|2|1','total count|4|2','count and a|6|3','restore a,b,c|8|3'),
 'Count shared products once only where reuse is permitted. Request count, energy and proof effort are separate costs.')
 folio('complete',s,'Exactly how complete?','D5  /  F9-F11 and F17  /  Blueprint, chapter 4',
 'Two independent input bits support four linear functions. Adding a unit gives eight affine functions. Products and a unit give all sixteen Boolean functions. Generalize by forming an indicator for each occupied pattern that should return one and XORing the indicators.',
 '**Without a unit**, any term vanishes at the all-zero input. For a nonempty bank this is the only extra obstruction after recovery. Extend the decoder by zero off the occupied patterns. Its Boolean polynomial then has zero constant coefficient whenever zero maps to zero.',
 law('With m occupied patterns and constants there are 2^m recoverable Boolean targets. A nonempty bank without a unit gives half that many if zero occurs.'),
 'Finite terms terminate. Uniform unbounded computation also needs an effective step law, iteration and growing storage. A bounded test, a cheap circuit and a procedure for discovering its own next goal make three different claims.')
 folio('comb',s,'How three reports force four','Exchange Dynamics, Changes.lean and ChargeBridge.lean',
 'Take all unordered pairs of distinct ports with a disjoint pair available. Against one fixed reference, a pair is identical (I), overlapping (O) or disjoint (D). Keep the singleton tests that change between observations.',
 'The possible undirected changes are empty, IO, OD and DI. In that order they correspond to is neither, isn’t, is and is both in the chosen charge frame.',
 tab('+|0|IO|OD|DI','0|0|IO|OD|DI','IO|IO|0|DI|OD','OD|OD|DI|0|IO','DI|DI|OD|IO|0'),
 'Require the composition of successive changes to equal the endpoint change. The middle test cancels. Any two nonempty changes share a middle label. Repeats handle zero. The 27 triples therefore determine all 16 entries.',
 warn('The fixed reference and endpoint rule matter. With four report labels two changes can be disjoint. No common middle then fills that entry.'))
 folio('rank',s,'What the comparison sees','F4-F8  /  Critical cover  /  eight-port census',
 'Fuse rows by XOR and identify sums agreeing on every probe. Compare sums by adding every cross-comparison once. A zero row pairs silently with each generator, so changing representatives has no effect.',
 law('In two coordinates β((a,b),(c,d)) = ad ⊕ bc. The pairing is alternating. Removing invisible differences makes it nondegenerate. A positive pair splits off a plane. Repeat to see why finite rank r is even and gives 2^r profiles.'),
 'A different count concerns detection. If d XOR-closed binary tests are necessary to detect every required difference, all 2^d − 1 nonzero reports must occur in a shortest cover. A missing nonzero vector could be made a coordinate axis and dropped without losing detection.',
 'Eight ports give 63 nonzero even subsets modulo complement. Detecting all 28 pairs takes three bits, all 35 balanced splits four, and every nonzero class six. Detecting a difference can cost less than naming it.')

 s='03   /   Action and memory'
 folio('a1',s,'A1  ·  What can happen?','F18-F19  /  Rigidity.lean  /  ArkenOS lines 239 and 1014',
 'A generated query can be evaluated. Execution also needs an actor, boundary, legal input, orientation and effect. The alternating form supplies an available transformation.',
 law('T_a(x) = x + β(a,x)a\nA silent comparison preserves x. A positive comparison adds a. Since a is silent to itself, repeating the turn cancels the change.'),
 'Expanding β after a common turn cancels the cross terms. This gives T_a T_x = T_y T_a for y = T_a(x). Passing (a,x) to (y,a) preserves the composite transformation.',
 'On the separated space, preserving every comparison and respecting the symmetries that fix the only marked actor leaves identity or its turn. Requiring activity rules out identity for a visible actor.',
 warn('The algebra does not choose to move the actor, swap on silence, admit an encounter or create a participant. Those belong to the execution law.'))
 folio('a2',s,'A2  ·  What must be done?','D7 and F22  /  current decision 04  /  First.lean',
 'A live participant accepts a question under a grant, or an authorized standing rule does so. The event names the audience, budget, deadline, stopping rule and required successor abilities. This is the proposed activation boundary.',
 law('Start with situations in which the obligation is satisfied. Add a situation if a legal affordable action takes **every attainable reply** to an already winning situation. Repeat by remaining budget.'),
 'Cut a successful plan after its first step and each branch must still succeed. Conversely join successful subplans under the same first action. This proves the recursion for a finite budget, with the acting party limited to what it can observe.',
 'Zero viable actions gives an obstruction. One forces the next move if progress is obligatory. Several leave a choice. Rank by declared cost only after this filter. An uninformative first reply can be essential preparation.')
 folio('trace',s,'Why a past is a query','F20-F22  /  historical state and continuation quotient',
 'An enacted interaction has an occurrence. Ordered occurrences form a history h. Leave a future sequence t open and read what happens.',
 law('Q_h(t) = view(ht)\nQ_ha(t) = Q_h(at)'),
 'Concatenation proves the second line. Histories that agree on all permitted future observations still agree after a common action. Include visible refusals, not just successful calls. This makes the update well defined.',
 'State is the class of such histories. Memory retains the distinctions the next legal use needs. A reusable record preserves enabledness and the successor record. Reversibility requires enough information in the backward direction too.',
 '**F22 boundary.** A loader can store a finite truth table and let future requests read any row. This realizes a query as a state under a supplied protocol. The table supplies no reason for the first call. F23 and F24 remain withdrawn.')
 folio('turns',s,'When one bit costs a whole state','TwoTurns.lean, full_record  /  F8 + F15 + F18 + F21',
 'Store a profile before learning which zero, one or two turns will precede one fixed Boolean question. In a full finite separated alternating space V, allow every axis.',
 tab('Question|Required records','constant|1','zero vs active|2','differs on two active points|size of V'),
 'A hidden pair through two turns forces constancy on every nonzero point. The class hidden at depth one can then reach every active target with one more turn.',
 'The earlier Lean theorem proves the full-record implication. Of 65,536 questions on 16 points, 55,522 already separate all points with one turn. Another 10,010 need two. Four are exceptional.',
 warn('For restricted axes, smaller records can work. On the four-profile plane the question “is the input A+B?” needs 2 classes now, 3 with turn A, and 4 with both A and B available.'),
 links=[('See the proof','proof'),('Run the handoff','task')])
 folio('rule',s,'One rule, two directions','Composition.lean  /  audience, joint and separation',
 'Let q be what the recipient needs, P the distinctions the recipient may learn, V the complete visible transcript and H the future behavior a custodian must restore.',
 law('**Public correctness and privacy**\nΔq ⊆ ΔV ⊆ ΔP\n**Private continuation**\nΔH ⊆ Δ(V,S)'),
 'A public view exists exactly if P preserves q. Necessity follows by inclusion. For sufficiency choose V = q, assuming direct release is possible. Private information S must separate every unresolved pair that H can distinguish. If V is fixed, the least unrestricted private alphabet has size',
 law('max over attained v of the number of different H values among cases with V = v.'),
 'Any smaller alphabet merges a required pair. Conversely number the different futures within each public class, reusing codes across classes. This assumes the successor still has V and the correct decoding convention. It does not price the work to acquire S.')
 folio('price',s,'What changes the price?','Blueprint chapters 8-10  /  GrandRead, Duties  /  finite contracts',
 'If each requested transition is injective on the promised behavioral states, the transcript and final state together recover the initial state. Reverse the recorded steps. Losing the device removes one side of that equality.',
 'An observer who may issue more requests learns their possible replies. Permission must cover those observations, including the route, timing, price, errors and stopping point wherever they are visible.',
 '**A fixed window differs from a renewable one.** For nonnegative (x,y), advance to (x+1,y−1) for y positive and to (0,x+1) otherwise. Ask whether y is zero. The first two hit positions are y and x+2y+2. Clipping them at 16 gives 73 distinct 16-reading windows.',
 'Restoring 16 fresh readings after every step would answer indefinitely. Hit gaps grow without bound. A deterministic finite closed machine eventually cycles, so no fixed finite store keeps that larger promise.')
 s='04   /   A working handoff'
 folio('task',s,'The same answer, different futures','Task 85  /  original menu  /  new loss experiment',
 'A world contains ten yes/no comparisons among five positions. Eight starting worlds are admitted. Ask for the original comparison between positions 0 and 3. Public requests can only compare neighbors.',
 law('Request j reads positions j and j+1.\nOn zero the pair stays put.\nOn one it changes from (x,y) to (x+y,x).\nThe target remains the original comparison.'),
 'Read 21 as contact 2 followed by contact 1. The first reply is always 1. This prepares the second, which gives the answer. Both 726 and 924 return 11.',
 tab('World|Checkpoint|Next ask 0|New state','726|404|0|404','924|665|1|715'),
 'One public answer cannot select the right future. Each answer leaves four possible checkpoints. An authorized successor needs two extra bits plus that answer.',
 links=[('Try the decision','lab0'),('How worlds are encoded','encoding')])
 folio('contract',s,'Which promise is being made?','GrandRead, Duties  /  TwoTap  /  order 12 means 1 then 2',
 '**Keep the device.** With strict public disclosure, task 85 can answer by request two, make contacts 1 and 2 ready by three, and restore the original table by six. Letting the recipient use a contact changes the last deadline to seven investigator requests.',
 '**Change the contact.** If contact 3 must be ready instead, two best deadline triples are (2,4,6) and (3,3,6). The best individual deadlines cannot all occur in the same plan.',
 law('**Lose the device.** Fix two public calls. Before loss, buy private readings to resume the earlier public checkpoint in software. The realized row is hidden. No physical undo is required.'),
 'In that last contract, order 12 guarantees the left contact and costs up to eight clean private calls. Order 21 guarantees the right and costs seven. These prices answer a different question from physical restoration.')
 folio('new',s,'What if one reply is wrong?','New computation  /  bounds.json  /  worst private requests',
 'Only a private report can fail. The device follows the true comparison. A lost bit is marked. A wrong bit is unmarked.',
 tab('Order|Fault|Fixed|Adaptive','12|none|8|8','21|none|7|7','12|erasure|9|9','21|erasure|8|8','12|wrong bit|10|10','21|wrong bit|10|9'),
 'A fixed route may depend on the public answer. An adaptive route may also use earlier private reports. At a cap of nine, with one possible substitution, only order 21 with private adaptation works.',
 warn('If bystanders may see the requests and must learn only the public answer, that nine-call strategy is unavailable. Hiding only the replies is insufficient.'),
 links=[('Check the bound','lower'),('Change the budget','lab0')])
 folio('lower',s,'How nine and ten were proved','study.py + extra.py  /  independent implementation review.py',
 '**Fixed word.** Four possible checkpoints give four reply strings. Correcting a single unmarked flip requires every pair to differ in at least three positions. At distance two a common one-flip report exists. At distance three the possible received strings are disjoint.',
 'Search by current ordered tables and the six remaining pairwise separation counts. Each step can reduce a count by at most one. For order 21 both answer branches have zero viable length-nine words. At length ten the counts are 80 and 185.',
 '**Adaptive word.** Track each possible checkpoint, its present table and remaining error allowance. For each request propagate the true update. Admit either the true report or a wrong one if allowance remains.',
 'Stop when one checkpoint remains. A request wins if every inhabited report branch wins. Both answer branches fail at depth eight and pass at nine. A second implementation checked all twelve order, answer and fault combinations. These are finite searches.')
 folio('trace85',s,'Follow a wrong first reply','New controller  /  traces.json  /  first private reply flipped',
 'Start in world 726. Order 21 yields public replies 11 and checkpoint 404. The private controller sees the answer 1 and its own incoming replies. The world number is hidden.',
 tab('Step|1|2|3|4|5|6|7|8|9','Ask|0|0|0|2|1|0|3|2|1','True|0|0|0|1|1|1|1|1|0','Heard|1|0|0|1|1|1|1|1|0'),
 law('The first report is wrong. The final received history still forces **checkpoint 404**. The private record translated into the existing decoder is 111.'),
 'A fresh recipient asks contact 1. The result is 1 and state 116. This resumes the checkpoint just after the public calls. It does not substitute the later state reached during diagnosis.',
 'Even with no faults, 726 and 924 take private routes 02103210 and 00003211. Making those routes visible splits an answer class.',
 links=[('Inspect all eight worlds','world0'),('Verify the decoder','convert')])
 folio('convert',s,'A one-product migration','Composition.lean, roundtrip and one_required  /  Resume.obl',
 'The new controller labels a checkpoint within its answer class by the low and high bits l,h of its menu index. The earlier TwoTap software expects the bits u,v from two selected replies. Both formats occupy exactly three bits including q.',
 law('u = l ⊕ q · (1 ⊕ h)\nv = u ⊕ h\n\nRecover h = u ⊕ v, then l = u ⊕ q · (1 ⊕ h).'),
 'One shared product suffices. Set l to zero. On the four q,h inputs, u is positive only at 10. XOR and constants always have even parity on this square. Zero products are impossible on these inputs.',
 'For 726 the menu code 100 becomes 111. Decoding 100 directly under the other convention would restore 665. All eight codes are valid. The record has no spare error flag.',
 warn('This converts checkpoint representations. It does not recreate the old measurement history. Preserve the actual route and its proof separately.'))
 folio('run',s,'What actually ran','Four.obl  /  Resume.obl  /  Planes.lean  /  review.log',
 'A generated Boolean circuit receives the public answer and nine possible private report positions. Each next request depends only on the earlier prefix. After stopping, unused positions are ignored. A host must still perform the authorized requests.',
 tab('Check|Result','Four-case judgments|13 accepted','Policy judgments|32 accepted','Inputs × output bits|1,024 × 32','Valid padded inputs|84','Impossible padded inputs|940','Distinct successor tests|32'),
 'A second reader checked all 911 columns, prefix dependence and compatible cases. Lean verified 32 bit-vector equalities. The translation code remains trusted.',
 'A new process reproduced all 320 results across 80 local trials. Early stops leave 72 distinct runs.',
 links=[('Inspect the traces','world0'),('What was proved','audit')])

 s='05   /   The research system'
 folio('graph',s,'What exists in the system?','October S39-S53  /  D1, F13-F14  /  live identity proposal',
 '**Content** is what manifests. In the early ontology an **expression** is how content manifests relative to a reference A at a moment. A **state** is the collection of expressions then present. A record observes a state. An agent is a pattern that tends to return to a reference state after disturbance.',
 '**In the language**, a pure expression is a query. In the live design, an expression is also the name for a continuing participant with a private history. Keep those uses typed. A participant can enact the same term twice. Two participants can agree on every tested query and retain different rights.',
 law('Identity needs separate answers for the source occurrence, meaning under a formulation, enactment, participant and authorized successor.'),
 'Each owner controls a private revision history. Equal meanings allow reuse of pure work when the declared costs and observations permit it. They never grant authority to merge owners.',
 links=[('Reference and fields','fields'),('Life of a claim','lineage')])
 folio('lineage',s,'Capture the claim as it happens','unified.sqlite  /  ordered roles  /  source-to-goal binding',
 'Begin at the actual occurrence. Preserve speaker, source version, position, clock if available, and permitted audience. Keep the interpretation as its own revisable claim.',
 tab('From|Relation|To','Occurrence|expresses|Claim version','Claim|scoped by|Formulation','Inference|uses slot i|Prerequisite','Program|implements|Construction','Check|tests|Bound goal','Event|emits|Receipt','Release|requires|Active grant','Successor|continues|Prior revision'),
 'A node names one version. An inference carries ordered operand slots, so two uses of the same input survive simplification. A support edge needs a rule. A quotation only establishes what was said.',
 'Attach corrections by new edges. Record dissent, withdrawal, approval and proof separately. Rebuild the current view without destroying what a prior reader saw.')
 folio('revision',s,'What a revision invalidates','weave.py  /  review propagation exercised on actual new slots',
 'Suppose a developer changes the mask q · (1 ⊕ h) that converts the checkpoint code. Start at its definition. Follow consumers through every ordered dependency marked for review.',
 law('**Observed traversal**\nflipmask → left and right → goals 30 and 31 → checked outputs → migration → restart → pilot recommendation.'),
 'The other 30 output checks have no data dependence on the mask. The four-case inference is independent. A changed source digest still requires a fresh package binding before reusing any proof.',
 f'At this cut the combined view contains **{stats["objects"]:,} objects and {stats["uses"]:,} ordered slots**. It joins a read-only baseline to {stats["node"]:,} new objects. These counts include records and checks, not just mathematical claims.',
 'For older work, interpretation c34 points to a finite example. The example alone cannot prove the general finite-derivability theorem. Link the quantified argument separately.')
 folio('compiler',s,'The compiler and its boundary','Implementation audit  /  proposed finite-1 release',
 '**Write the task in .obl.** Bind the dialect, ordered cases, permitted inputs and outputs, cost and equality. Reject a missing capability, mixed case keys or a dependency cycle before evaluation.',
 '**Use Rust for the host.** Parse into a typed syntax tree, preserve source spans and operand order, then lower pure expressions to a shared acyclic graph. Account for each paid product and each actual external call separately.',
 '**Use Lean for checking.** Bind the exact target, hypotheses, row order, version, polarity and proof environment. A translator must show that the formal claim says what the source asked. Python independently tests finite cases and searches. These roles do not make a translator automatically trusted.',
 law('The 32-word historical reader remains versioned. The first proposed profile supports explicit case banks, aligned bit reads, XOR, product, tuples, covers and force. A separate guarded profile admits interactions.'),
 links=[('Word definitions','words'),('Release checks','audit')])
 folio('determinism',s,'What deterministic means','Implementation audit part 3  /  first-edition recommendation',
 'Fix the semantics, typed inputs, model version, observation record, order of events, policy and tie rule, logical budget and numerical representation. An accepted execution must yield one canonical semantic trace or typed failure.',
 'A deterministic answer can be “free”, “refused” or “unknown”. A fresh model call, a physical sample or an arriving external reply is a new observation. Replay uses the recorded input. An unobserved choice cannot be recovered from a seed it never used.',
 law('R = [0,1,1,0] and q = [0,0,1,1].\nThe first conflict seen during arrival is (1,2). The lexicographically least pair is (0,3). Both refute recovery. Only one matches the proposed witness convention.'),
 'Use exact counts, reject overflow, pin case order and serialize observations canonically. Keep wall time and local paths outside semantic bytes. Cross-engine agreement on every supported case remains a release test.')
 folio('permanent',s,'What can continue indefinitely?','F22  /  continuation contract  /  proposed transaction design',
 'Commit the event, result or refusal, evidence references, parent revision and rights together. Validate the parent before accepting a write. Preserve branches under new descendant identities. A local retry must not silently repeat an uncertain remote effect.',
 '**At every transfer**, state what may be lost. Provision a separately identified decoder, legal rights, schema, proof and rollback evidence. Have the receiver answer an unannounced request after the old process is gone. Compare the next authorized state as well as the visible answer.',
 law('If each transfer preserves every promised observation and maps each allowed successor to another related state, induction preserves the promise through any finite chain.'),
 'This is the precise sense of continuity. A new question can split an old class. Restore from licensed evidence, recollect the distinction or report the gap. No finite summary guarantees every unanticipated use.')
 folio('decide',s,'Where authority still enters','Release gates 1-6  /  recommendations, no owner signature',
 '**1   Activation.** Require explicit acceptance or a scoped standing grant. Specify who can bind the owner, settle ties and stop work.',
 '**2   Audience.** Default to answer-only public disclosure. Decide who may see route, timing, costs, combined transcripts and future calls.',
 '**3   Succession.** Designate a custodian and decide which losses, retention rules and changes of provider preserve identity.',
 '**4   Release.** Approve the language fragment, numerical limits, checker assumptions and error rules after independent conformance.',
 '**5   History.** Assign authority for ratification and publication. Preserve qualified findings and withdrawn claims in their original scopes.',
 '**6   Discovery.** Choose an unseen challenge, matched rivals and an outcome before testing. Physical claims need calibrated controls.',
 links=[('20 decisions','decisions'),('33 questions','questions')])
 folio('settlement',s,'What I would implement first','Conclusion  /  private finite pilot  /  no live effects enabled',
 'Start with a private research transaction. A researcher supplies a question and evidence. The system produces a scoped answer or a precise obstruction. A different authorized process must reuse it for a new request after the original process is removed.',
 law('**Admission test**\nIdentify the cases. Compute what is forced. Exhibit the proof or collision. Price every viable action. Preserve the authorized future. Give the recipient exactly the permitted view.'),
 'The new controller is a concrete instance. Under a nine-request private cap and one possible wrong report, it can choose order 21 only if the route remains private. When the route is exposed, it must ask for a changed contract or stop.',
 'Preserve this distinction in the product. A proof answers what follows. An obligation says what must be achieved. A grant says who may act. The record connects them to the next use.',
 links=[('Test the decision','lab0'),('Reference and scope','reference')])
 reference()
def reference():
 page('Reference','reference',title='Reference and experiments')
 title('Inspect the result')
 for i,(name,k) in enumerate([('Force a result on four cases','forceDemo0'),('Change budget or visibility','lab0'),('Try a successor request','world0'),('Read the two-turn proof','proof'),('Ground the two fields','fields'),('32 words with source examples','words'),('D1-D7 and F1-F22','register'),('18 invariant tests','invariants'),('20 decisions and acceptance tests','decisions'),('33 original questions','questions'),('Evidence and limits','audit')]):
  tocrow(i,k,name,110+i*45,h=41)
 s='R  /  Force lab'
 tests=[('difference = 1','01, 10','0 only','Forced false','difference,1,joint,0','Neither case has two ones. The three-argument test succeeds because the bit is fixed.'),('difference = 0','00, 11','0 and 1','Free','difference,0,joint,"free"','The two completions disagree on joint. This is also the collision that defeats global recovery.'),('difference = 9','empty','empty','Infeasible','difference,9,joint,"infeasible"','Nine is never a disagreement bit. No case witnesses either Boolean answer. A three-argument force claim fails.'),('joint = 1','11','1 only','Forced true','joint,1,a,1','Both inputs must be one, so a is forced true. The same observation also forces b.')]
 for n,(r,x,z,v,c,f) in enumerate(tests):
  page(s,'forceDemo'+str(n),'reference','Reference',title='Force lab' if not n else None)
  title('What follows?')
  fixed(M,115,L,'Choose an observation. The first three ask whether both bits are one. The fourth asks for the first bit.',14.8,ink,90)
  rowbtn(202,[('XOR 1','forceDemo0'),('XOR 0','forceDemo1'),('XOR 9','forceDemo2'),('AND 1','forceDemo3')],n,44)
  rect(M,266,L,147,mint,9)
  tx(M+14,297,r,15,'Bold',sea);tx(M+14,338,v,24,'Serif')
  tx(M+14,371,'Cases     '+x,15,'Body');tx(M+14,396,'Answers     '+z,15,'Body')
  tx(M,451,'prove force('+c+')',14,'Bold',clay,maxw=L)
  fixed(M,474,L,f,15,ink,115)
  rowbtn(563,[('Source and syntax','file'),('Global test','recover')])
 s='R  /  Budget lab'
 for j in range(8):
  p=9+j%2;visible=(j//2)%2;left=j//4;best=10 if visible or left else 9
  page(s,'lab'+str(j),'reference','Reference',title='Budget lab' if not j else None)
  title('Can a successor resume?',25)
  fixed(M,104,L,'Two public requests. At most one unmarked private reply error. Choose the obligations.',15,ink,65)
  for a,(cap,labels,val) in enumerate([('Private request cap',['Nine','Ten'],j%2),('Private request route',['Hidden','Visible'],visible),('Ready contact after two calls',['Either','Left required'],left)]):
   tx(M,185+83*a,cap,13,'Bold',mut)
   rowbtn(197+83*a,[(label,'lab'+str((j&~(1<<a))+(l<<a)))for l,label in enumerate(labels)],val,39)
  ok=best<=p
  rect(M,423,L,117,mint if ok else warm,9)
  tx(M+13,455,('Feasible' if ok else 'Blocked')+'   /   '+str(best)+' needed',19,'Bold',sea if ok else clay)
  msg=('Only order 12 guarantees the left contact. It takes ten in the worst branch.' if left else 'The route must be fixed for each public answer. Both orders need ten.' if visible else 'Order 21 adapts privately and needs nine. At ten, order 12 is also feasible.' if p==10 else 'Only order 21 with private adaptation fits the nine-request cap.')
  fixed(M+13,470,L-26,msg,14,ink,70)
  rowbtn(562,[('Why this bound?','lower'),('All six costs','new')])
 folio('encoding','R  /  Checkpoints','How to read a world','task 85  /  five slots  /  low bit first',
 'Number sites 0 through 4. Read the ten bits of a world from least to most significant in this edge order.',
 law('01   02   03   04   12   13   14   23   24   34'),
 'For world 726 the bits are 0,1,1,0,1,0,1,1,0,1. The third bit answers the original question. Contact 2 reads edge 23. Contact 1 next reads the updated edge 12. Each positive reply changes the ordered pair by the stated rule.',
 'The continuation restores the table after those public calls. It can receive any of the four next requests. Repeating contact 2 tests a different successor promise from restoring the starting device.',
 'All following tables use the one-error controller with public order 21. These are simulated inputs. No grant to use a live system is implied.',
 links=[('Try world 726','world0'),('Public contract','task')])
 for j,row in enumerate(records[::10]):
  page('R  /  Checkpoints','world'+str(j),'reference','Reference',title='Eight checkpoint records' if not j else None)
  title('Restore a checkpoint',25)
  for i,r in enumerate(records[::10]):btn(M+i%4*85,110+45*(i//4),80,40,str(r['w']),'world'+str(i),1 if i==j else 0,14)
  tx(M,231,'Public replies  '+row['pub']+'     /     Stored bits  '+row['key'],15,'Bold',sea)
  tx(M,268,'Checkpoint  '+str(row['checkpoint']),23,'Serif')
  fixed(M,295,L,'Compare the clean route with the route after one wrong first report. Both recover this checkpoint.',14.5,ink,68)
  tx(M,373,'Clean     '+row['word']+'      Error     '+records[10*j+1]['word'],14,'Bold')
  for i,z in enumerate([['Next ask','Reply','Next state']]+[[str(k),str(v[1]),str(v[2])]for k,v in enumerate(json.loads(Path('continuations.json').read_text())[j*40:j*40+4])]):
   rect(M,395+31*i,L,29,sea if i==0 else light,4)
   for colno,t in enumerate(z):tx(M+56+112*colno,415+31*i,t,14,'Bold',white if i==0 else ink,'center')
  rowbtn(566,[('World encoding','encoding'),('Convert record','convert')])

 folio('proof','R  /  Two turns','Why a hidden pair matters','TwoTurns.lean  /  equivalent class argument, part 1',
 'Let x and y be distinct points still indistinguishable after every common sequence of at most two turns. Let H be their class under tests of depth at most one. Whenever the same turn is applied to both and fixes one, the other image belongs to H.',
 'If x = 0, all vectors v with β(y,v) = 1 belong to H. Turning by y+v takes y to v and fixes zero. This affine half spans the space. Zero is already a fixed member for every turn.',
 'Otherwise x,y are independent. Write k = β(x,y) and L(v) = (β(x,v),β(y,v)). The two linear forms are independent, so L hits all four values.',
 law('The whole fibre (1,k) lies in H. T_(x+v) takes x to v and fixes y. Reversing their roles puts the fibre (k,1) in H as well.'),
 links=[('Finish the proof','proof2'),('Result','turns')])
 folio('proof2','R  /  Two turns','Why two turns suffice','TwoTurns.lean  /  full_record, part 2',
 'Differences within a fibre span the kernel of L. For k = 0 the two fibres already hit 10 and 01. For k = 1, x and y hit them. Thus H spans the space.',
 'If k = 1, then x,y,x+y belong to H. If k = 0, choose v in fibre 10. Then x,v,x+v belong to H. In such a triple every actor is silent to at least one member by linearity. Every turn fixes some member of H.',
 law('All of H agrees after each turn, and that turn fixes a member. Hence the common answer cannot change. For any nonzero w, some v in H sees w by nondegeneracy and span. Turning by v+w carries v to w.'),
 'Thus the question is constant on nonzero points. Contraposition proves the claim. One turn can fail. Choose distinct, mutually silent nonzero x,w in dimension four. “Equals w?” cannot separate x from zero in one turn.')
 folio('fields','R  /  Ontology','A measurement has a reference','October S39-S53  /  State Law and measurement scope',
 'One invocation uses one reference A or none. Material to constitutive runs from base to apex. Local/global and input/output supply the other poles. Input does not determine height. Content fixes a ray. Departure changes compatibility. Compatibility does not prove entailment.',
 'Moments require order. Within an invocation cut windows at changes of operation L1. L2 is supplied. Known positive L2 requires operation. Known zero requires inactivity. Flag an incompatible pair before any verdict.',
 'With readable endpoints, L3 normalizes starting residual volume minus ending residual volume. A shrinking gap is positive. The drawing and normalization rules require choices. On a valid reading, V = L2 · L3.',
 'No reference gives Absent. An inactive reference gives Inoperative. Missing evidence while operative gives Unsigned. Each belongs to this measurement model, distinct from the support of a logical question.',
 links=[('Ground the fields','geometry'),('Signed and physical','quantum')])
 folio('geometry','R  /  Ontology','How to ground a field claim','Primitives.lean, radial and vertical setpoints  /  v7',
 'In one meridian, below the apex (0,1), put u = 1−h and v = r with 0 ≤ h < 1 and r ≥ 0. Interior has v < u. The boundary has equality. Exterior sites have v ≥ u. Cells require both setpoints (u,h) and (v,1−v) in the closed cone.',
 'At h = 0.4 the sites r = 0.8 and 1.2 both pass the exterior test. Only the former has a nonnegative vertical setpoint height. The exterior bit loses cell membership. Adding the bound r ≤ 1 repairs the record on this domain.',
 law('Supply a map from cases to inputs, a decoding of outputs and the claim that the decoded result agrees with the intended target on every allowed case. A collision refutes a proposed correspondence.'),
 'A setpoint can locate an emitter. Granting a reading there is a new observation capability. The geometric definition by itself does not install a sensor.')
 folio('quantum','R  /  Realization','Where a sign becomes observable','Blueprint `14  /  real and signed representations',
 'For a finite bit query q, a reversible interface sends (x,y) to (x,y ⊕ q(x)). Two calls restore the input. In a phase realization, multiplying by (−1)^q(x) composes by XOR.',
 'For a single binary slot write W(x,z,p) as i to power p times X to power x times Z to power z. Multiplying by W(u,v,r) adds 2zu to the phase modulo four, in addition to p+r. Reversal detects zu ⊕ xv.',
 law('Choose X,Z or iX,iZ. The comparison bit agrees. The generator squares differ. A channel that erases overall sign cannot reveal that difference from an uncontrolled call.'),
 'A physical claim needs preparation, a calibrated common reference, coherent control when required, readout and loss controls. Separate exact distribution from sampled event. A generated instruction file alone cannot certify the apparatus.')
 folio('views','R  /  Research','Which connections are legitimate?','GrandRead, Integration  /  revised portfolio  /  Blueprint ``7,14',
 'Comparison relates items. Contact joins participants through typed ports. Causation records what one event consumed from another. Evidence records what supports a claim. A three-way shared port can be lost by keeping only its pairwise edges.',
 '**Memory versus entropy.** A rare permitted continuation can require an extra class even if its average contribution is tiny. A fixed-width guarantee counts distinctions. Entropy requires a distribution. Neither alone proves a uniform computational lower bound.',
 '**Discovery versus reconstruction.** Register unknown targets and rival procedures before revealing outcomes. Charge the same probes, prior information and stopping budget. A rival found afterward belongs in the next trial.',
 'A concept from an earlier study belongs in the language when it has a construction, a needed operational role or an explicit model assumption. Similar labels alone provide no transport of proof.')
 words()
def many(start,caption,rows,count):
 for i in range(0,len(rows),count):
  chunk=rows[i:i+count]
  title0=caption+'   /   '+str(i+1)+'-'+str(i+len(chunk))
  k=start if i==0 else start+str(i)
  parts=[('law' if j%2==0 else 'txt','**'+h+'**\n'+t) for j,(h,t) in enumerate(chunk)]
  folio(k,'R  /  '+caption,title0,'Private reference  /  proposals retain their original scope',*parts)
def words():
 F=(E/'Foundations.md').read_text()
 w=[l.split('|') for l in (E/'lexicon.txt').read_text().splitlines()]
 ex=dict(re.findall(r'#### \d+ · `(\w+)`.*?~~~obl\n(.*?)\n~~~',F,re.S))
 assert len(w)==len(ex)==32
 page('R  /  Dictionary','words','reference','Reference',title='32-word dictionary')
 title('The 32 words')
 fixed(M,112,L,'Tap a word for its meaning and source example. Fragments require their original model and surrounding declarations.',14.7,ink,80)
 for i,(key,_,_) in enumerate(w):
  btn(M+(i%4)*85,192+46*(i//4),81,40,key,'term'+str(i//2),2 if i//4%2==0 else 0,13)
 btn(M,568,L,38,'What the grammar accepts','grammar',1)
 folio('grammar','R  /  Dictionary','What a file declares','Legacy reader  /  parse_program  /  proposed finite-1 limits',
 'Begin with a model and its declarations. A case list fixes row order. A read binds an input column or names a computed expression. Bind an expression before using it. A declaration does not allocate a live participant.',
 law('An expression can name a value, supply a literal or ordered list, or call an available operation with arguments. A judgment uses prove or refute with a supported predicate and arguments.'),
 'The legacy parser recognizes more than the finite pilot. It separates declarations and judgments internally. Retain the original statement order, spans and operand occurrences for audit. Reject mixed domains even if they have the same length.',
 'Type a bit, a profile, a record, a transition and a force verdict separately. Resolve one spelling under one dialect. Unsupported calls require an explicit failure before execution.',
 links=[('Dictionary','words'),('Example','file')])
 for j in range(0,32,2):
  parts=[]
  for i in (j,j+1):
   a,b,c=w[i]
   if a=='force':c='Group cases by the observed value. Three arguments ask whether a bit is fixed. A fourth requests 0, 1, “free” or “infeasible”.'
   if a=='prove':c='Assert the positive polarity of a stated judgment. A native pass and an independently checked theorem are separate evidence.'
   parts.extend(['**'+str(i+1)+'   '+a+'**\n'+c,law(' '.join(ex[a].split()))])
  folio('term'+str(j//2),'R  /  Dictionary',w[j][0]+'  ·  '+w[j+1][0],'Legacy snippets  /  implementations may have narrower scope',*parts,links=[('All words','words'),('Program','file')])
 page('R  /  Register','register','reference','Reference',title='D1-D7 and F1-F22')
 title('Foundational register',25)
 fixed(M,106,L,'Tap a definition. D7 supplies the language. F22 ends the retained sequence.',15,mut,66)
 items=[('Query','pri'),('Other','syntax'),('Grammar','syntax'),('Recover','recover'),('Change','cost'),('Reductions','views'),('Language','syntax'),('Items','pri'),('Otherness','pri'),('Query','pri'),('Recursion','syntax'),('Distinctions','four'),('Neutrality','four'),('Fusion','comb'),('Pairing','rank'),('Product','cost'),('Logic','syntax'),('Program','file'),('Formulation','syntax'),('Derivation','derive'),('Equality','equal'),('Preservation','recover'),('Force','force'),('Derivability','derive'),('Turn','a1'),('Crossing','a1'),('Trace','trace'),('Future','trace'),('State','trace')]
 for j,(nm,k) in enumerate(items):
  btn(M+114*(j%3),164+45*(j//3),108,40,('D'+str(j+1) if j<7 else 'F'+str(j-6))+'  '+nm,k,2 if j<7 else 0 if j<22 else 3,12.6)
 folio('equal','R  /  Definitions','What is allowed to change?','F13-F14  /  equality chosen for the use at hand',
 'A derivation gives a construction and justification in a formulation. Other(other(a,b),b) returns a. It may still consume two observable uses of b.',
 tab('Equality|Agreement required','Syntactic|Same construction','Extensional|Same case outputs','Mechanical|Same legal futures','Trace|Same observed history','Resource|Same relevant costs','Contextual|All allowed contexts'),
 'An optimizer may replace the full adder if the contract asks only for sum and carry and the new cost is allowed. It cannot claim the product trace is identical.',
 'A source occurrence, a reusable node and a paid execution have separate identities. Record two incoming slots even when they point to the same node. Only share pure values when the selected equality permits it.')
 inv=[l.split('|')[1:3] for l in F.split('## Principles translated into tests')[1].splitlines() if re.match(r'\| \d\d ·',l)]
 assert len(inv)==18
 many('invariants','Invariants',[(a.strip(),b.strip()) for a,b in inv],3)
 dec=json.loads((I/'decisions.json').read_text())
 many('decisions','Decisions',[(d['id']+'  '+d['topic'],d['text']+'\n**Test**  '+d['acceptance']) for d in dec],2)
 Q=[l.split('|')[1:4] for l in (I/'Decisions.md').read_text().splitlines() if l.startswith('| [O')]
 assert len(Q)==33
 many('questions','Questions',[(a.split(']')[0].strip()[1:]+'   '+b.strip(),c.strip())for a,b,c in Q],3)
 folio('audit','R  /  Evidence','What was checked here','Two sessions  /  source and method notes follow',
 '**Fresh native evidence.** The pinned Rust evaluator accepted 13 Four judgments and 32 Resume judgments. The separate checker evaluated 932,864 named bit cells and tested causality on all 1,024 padded inputs. It also searched the fixed and adaptive budgets independently.',
 '**Lean 4.36.** Composition proves the local/global equivalence, composition, audience, joint records, supplement criterion, distinction of the two algebras, opening example and reversible one-product migration. Planes checks 32 equalities on 1,024-bit vectors using ordinary kernel reduction.',
 'The general two-turn proof came from the earlier edition. The search optima are computational results. Neither proof of the full parser nor verification of a production host follows.',
 'The historical reader needs independent checks of witness ordering, integer boundaries, partial actions, polarity and width. Comments in an exported target do not implement the promised transition.',
 links=[('Historical coverage','history'),('Trace a case','trace85')])
 folio('history','R  /  Evidence','Where the evidence stops','Implementation edition, Coverage  /  graph snapshot',
 'The linked session 01a29580 was reviewed through its fourth answer at line 1331. The main thread contributes the corrections through the repeated session identifier. The settlement uses the 29 retained D and F items, the four-name correction and the later handoff results.',
 'The earlier bridge linked 394 spans, 407 interpretations, 224 programs and 3,936 finite obligations. Of 99 flagged translations, 91 still need review and 8 advanced within scope. The other 308 lie outside that backlog. A finite check does not prove its surrounding prose.',
 'Earlier screens covered 1,824 Codex files, 3,855 distinct Claude Code versions, 463 Cursor composer IDs and 448 Grok databases. Counts overlap. Hermes, Letta, ArkenOS, Antigravity, Gemini and local exports also informed earlier work. I did not reread every session or attachment.',
 'Earlier experimental and physical interpretations remain conditional. The graph retains both versions when a ruling changes.')
 folio('last','R  /  Sources','How to trace this edition','Obelisk  /  private unified edition  /  20 December 2026',
 '**Authored sources**   October RULINGS, especially S42 and S44-S53. December 11 original 01a267c5 and continuation 01a267dc. ArkenOS elemental transcript lines 239, 249, 1014, 1167 and 1455, with spec ORDER and D1-F22.',
 '**Linked session**   01a29580-eb43-7032-baef-a5c4079e66b5. Answers at lines 935, 963, 1280 and 1331. The last answer places force before the dictionary. The main thread supplies the full distinction names.',
 '**Research**   Four distinctions and TwoTurns, Complete edition and Adder, Implementation edition and TwoTap, GrandRead Duties, Critical cover, Distinctions and the October ontology. The implementation graph remains read-only.',
 '**New study**   Four and Resume sources, Composition and Planes proofs, independent checks, graph overlay, interactive tables and this synthesis are in obl-unified.',
 links=[('Return to cover','home'),('Decisions','decide')])
def render():
 global C,n,dest,links,bad,pageMeta
 n=0;dest={};links=[];bad=[];pageMeta=[];entries.clear()
 C=Canvas(file,pagesize=(W,H),pageCompression=1,invariant=1)
 C.setTitle('Obelisk | From a distinction to a working system')
 C.setAuthor('Obelisk research')
 book()
 C.save()
 print(n,'pages',len(links),'links',bad[:16])
 return dest.copy()
numbering={'last':1}
numbering=render()
assert numbering==render()
Path('tmp/pdfs/plan.json').write_text(json.dumps(dict(pages=pageMeta,dest=dest,links=links,flags=bad)))
with open('Read.md','w') as f:
 print('# Obelisk • Unified edition\n\nFor the interactive examples use the phone PDF.\n',file=f)
 for k,s,t,src,parts,edges in entries:
  print('## '+str(dest[k])+'  '+t+'\n',file=f)
  for p in parts:
   if isinstance(p,str):print(p+'\n',file=f)
   elif p[0]=='tab':print(p[1]+'\n'+'|'.join(['---']*len(p[1].split('|')))+'\n'+'\n'.join(p[2:])+'\n',file=f)
   else:print('> '+p[1].replace('\n','\n> ')+'\n',file=f)
  print('*'+src+'*\n',file=f)

