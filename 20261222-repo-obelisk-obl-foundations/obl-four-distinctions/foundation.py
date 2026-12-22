def folio(key,section,name,source,*parts,links=()):
 global Y
 page(section,key,'home','Index',title=name)
 def makeparts(size):
  items=[]
  for a in (('head',name),)+parts:
   if type(a)==str:a=('txt',a)
   kind=a[0]
   if kind=='tab':
    items.append((kind,a[1:],(len(a)-1)*(size+12)+11))
   else:
    h=kind=='head';card=kind in ('law','warn');w=L-22 if card else L
    pr=para(a[1],size*1.72 if h else size,ink if kind!='warn' else '#823B20','Serif' if h else 'Body',1.12 if h else 1.29)
    items.append((kind,pr,pr.wrap(w,3000)[1]+(31 if card else 13)))
  return items
 Hmax=558 if links else 607
 size=16
 while True:
  items=makeparts(size)
  if Y+sum(i[2] for i in items)<=Hmax or size<=12:break
  size-=.25
 if size<14 or Y+sum(i[2] for i in items)>Hmax:print('fit',key,size,Y+sum(i[2] for i in items))
 for kind,z,h in items:
  if kind=='tab':
   for j,row in enumerate(z):
    cells=row.split('|');wi=L/len(cells)
    rect(M,Y,L,size+11,sea if not j else mint if j%2 else light,4)
    for i,v in enumerate(cells):tx(M+(i+.5)*wi,Y+size+3,v,min(14,size-1),'Bold' if i==0 or not j else 'Body',white if not j else ink,'center',wi-6)
    Y+=size+12
   Y+=11
  elif kind in ('law','warn'):
   rect(M,Y,L,h-12,mint if kind=='law' else warm,8);draw(z,M+11,Y+8,L-22);Y+=h
  else:draw(z,M,Y,L);Y+=h
 if Y>Hmax:bad.append(('height',key,Y))
 if links:rowbtn(556,links,h=40)
 tx(M,613,source,10.6,'Bold',mut,'left',L)
def law(s):return ('law',s)
def warn(s):return ('warn',s)
def tab(*t):return ('tab',)+t
def foundations():
 page('','home',dark=True,title='Obelisk  /  Foundations')
 tx(M,32,'OBELISK     /     .OBL',12,'Bold',lime)
 tx(W-M,32,'PHONE EDITION',11,'Bold',white,'right')
 tx(M,86,'Foundations',40,'Serif',white)
 tx(M,121,'How a distinction becomes a computation',15.4,'Body',lime)
 for i,(t,k) in enumerate([('Primitives & the four distinctions','pri'),('Force logic & the calculus','force'),('Ontology & relationships','onto'),('Definitions & the 32 words','defs'),('Combinatorics & fusion','comb'),('What one question forces','two'),('A1, A2 & the source record','action'),('Full blueprint & experiments','archive')]):
  y=151+i*59;rect(M,y,L,51,lime if i in (0,5) else '#204A4A',8)
  tx(M+13,y+31,t,16,'Bold',ink if i in (0,5) else white,'left',277)
  tx(W-M-14,y+31,str(numbering.get(k,'')),14,'Bold',ink if i in (0,5) else lime,'right');hit(k,M,y,L,51)
 tx(M,650,'20 DEC 2026     /     PRIVATE     /     OFFLINE',11.5,'Bold',lime)
 s='01   /   Primitives'
 folio('pri',s,'What you start with','F1-F3  /  01a267c5 lines 428, 440  /  01a267dc line 260',
 'Your first two statements were “1. positivity exists” and “two alternatives”. You then specified that “the dualities emerge”. The comparison model makes the assumptions needed for that construction explicit.',
 law('**F1-F2  ·  The comparison model**\nTake items U. A comparison D gives a bit for any pair. D(a,a) = 0. D(a,b) = D(b,a). Some pair gives 1.'),
 'These are separate commitments. Bare existence also admits a single item with no positive comparison. Even an observed difference does not by itself specify binary replies, reciprocity or recursion.',
 '**F3  ·  The query** fixes one end. Hold a still, vary x, and ask qₐ(x) = D(a,x). Its answers over all admitted x form its profile.',
 links=[('Four distinctions','four'),('Grammar','grammar')])
 folio('alternatives',s,'When is there one other?','OneOther.lean  /  Fundamental.lean  /  v8 §1',
 'In the earlier unary reading, start with one inhabitant a and an operation s. Require s(x) = y exactly when x ≠ y.',
 law('Then s(a) differs from a. Every item different from a equals s(a). Exactly two items exist and s(s(a)) = a.'),
 'That premise is stronger than a positive edge. Even a unique positive partner per item allows two disjoint pairs. It does not make every distinct item your partner.',
 '**A second route.** On the two replies 0 and 1, silence fixes both diagonal entries. Symmetry and one positive comparison fix both off-diagonal entries at 1. This table is XOR.',
 warn('Applying that same table recursively to answers is a construction rule. A bit-valued D on a larger U need not be inequality.'))
 folio('grammar',s,'The recursive language','D1-D7  /  F3, F4, F9  /  ArkenOS author, line 239',
 'D1 calls a query “something that can cause a computation relative to an argument.” In the finite reading it is a total bit-valued function of that argument.',
 law('**D2-D3  ·  Recursive comparison**\ninput            an available named reading\n[p,q]             other(p,q) = p ⊕ q\n\n**D5  ·  Paid extension**\np · q              change(p,q) = p AND q'),
 '**D4, D7  ·  External judgment**\nrecover(R,q) asks if equality of the retained record guarantees equal answers. It checks a relation between functions.',
 '**D6  ·  Reductions**\nCharge, fusion, turn, memory and force each need a construction. None adds a leaf to this grammar. A finite term ends even though there is no fixed depth limit.',
 links=[('Why pay for AND?','gate'),('Recovery','recover0')])
 folio('four',s,'The four distinctions','F5-F7  /  full names used here  /  ordered probes a, b',
 law('**is  ↔  isn’t**\n**is both  ↔  is neither**'),
 'Choose a,b with D(a,b) = 1. Let A = D(a,−) and B = D(b,−). Ask each question twice, first against a and then against b.',
 tab('Distinction|Query|At a|At b','is|A|0|1','isn’t|B|1|0','is both|A + B|1|1','is neither|A + A|0|0'),
 '“Is both” answers yes to each probe. “Is neither” answers no to each. Each individual comparison still gives exactly one bit.',
 'Here + is disagreement. A and B disagree at each of the two probes. At a third probe where they agree, A + B returns 0. The chosen frame matters.',
 links=[('The two exchanges','exchanges'),('Three representations','frames0')])
 folio('pairing',s,'What fusion preserves','F6-F8  /  v8 §1  /  row-space construction',
 'Write r(a) for the full row of replies. Let V consist of finite XOR sums of rows, identifying sums that agree on every probe. Zero = p + p. Fusion adds rows and cancels repeated entries.',
 law('**Pairing β**\nTo compare two sums, XOR all cross-comparisons D(a,b), once per occurrence on each side. On the plane,\nβ((u,v),(s,t)) = ut ⊕ vs.'),
 'Changing a sum by a zero row has no effect against any generator, hence against any sum. Symmetry gives the other argument. Self-comparison cancels in pairs. A profile silent to all generators is zero.',
 'Thus β is well defined, alternating and nondegenerate on V. The original items may still share a row. V is a space of responses. Its elements need not have original bearers.')
 folio('exchanges',s,'The two exchanges','Distinctions.lean  /  DistinctionGroup.lean  /  F5',
 'Read each column down to see what moves and what stays fixed.',
 tab('Start|Exchange 1|Exchange 2','is|isn’t|is','isn’t|is|isn’t','is both|is both|is neither','is neither|is neither|is both'),
 law('**1    is  ↔  isn’t**\nSwap the probes. (u,v) → (v,u)\n**2    is both  ↔  is neither**\nSwap and complement. (u,v) → (1−v,1−u)'),
 'Either order complements both bits. The first exchange preserves addition. The second moves zero, so no composition of linear turns alone can perform it.',
 'On signed ports, swapping components and reversing the second sign in opposite orders gives opposite vectors. The two orders agree on directions.',
 links=[('Signed ports','frames0'),('Sign and fusion','sign0')])
 folio('gate',s,'Where the product enters','D5  /  F9-F11  /  Calculus.lean, signed_and',
 'Two independent bit reads give four XOR functions, or eight affine functions with a unit. Each affine truth table has even parity. AND has one positive row, so it cannot be among them.',
 law('**Signed construction**\nCompare x with x(−1)^y. A zero mark cannot change. A unit mark changes exactly at y = 1. Thus the difference bit equals xy.'),
 '**Pairing construction.** If β(A,B) = 1, then β(pA,qB) = pq. The extra capability is preparing both controlled operands on the same input. A fixed-axis comparison is linear.',
 '**Cost.** Count one shared product once when reuse is legal. The product supplies a new function. It does not supply 1 on an all-zero input.',
 links=[('Boolean formulas','boolean'),('Finite derivation','calculus')])
 s='02   /   Force logic'
 folio('force',s,'What follows here?','D4  /  F15-F17  /  ForceDictionary.lean, evalForce',
 'Fix admissible cases X, a record R, its observed value r and target query q. Keep the compatible cases F = {x in X with R(x) = r}. Collect their actual q answers.',
 tab('Answers|Verdict|Evidence','empty|infeasible|no case','0 only|forced false|all 0, occupied','1 only|forced true|all 1, occupied','0 and 1|free|opposite pair'),
 law('**R = r forces q = y** exactly when F is occupied and every case in F has answer y. A single opposite case refutes the requested answer.'),
 'Unknown describes a checker that did not finish. A missing value is different from a proof of emptiness. A free answer is compatible with two completions, each of which has one ordinary bit.',
 links=[('Worked case','worked'),('Proof calculus','calculus')])
 folio('worked',s,'One plane, one question','Example 04  /  SovereignQuotients  /  new reading table',
 'Let C = A + B. Read p = β(A,x), q = β(B,x) and ask t = pq. Retain p alone.',
 tab('x|p|q|t','0|0|0|0','A|0|1|0','B|1|0|0','C|1|1|1'),
 '**If p = 0**, the possible cases are 0 and A. Both give t = 0. False is forced even though q is free.',
 '**If p = 1**, B and C agree on p and disagree on t. They refute recovery. A reported p = 9 has no possible case.',
 law('Retain (p,q) and each row stands alone. The decoder for t is one change. Now keep just t and authorize a turn. Will that one bit still do?'),
 links=[('Follow the turn','reuse0'),('All four names','four')])
 folio('recover0',s,'What follows everywhere?','D4  /  F15  /  Perp.lean, exact_recovery',
 law('**R ⊢ q**\nFor every x,y in X,\nR(x) = R(y)  ⇒  q(x) = q(y).'),
 'Write Δq for pairs separated by q. The same rule reads Δq ⊆ ΔR. Every distinction required by q must survive R.',
 '**Proof.** On each occupied value r, pick the common q answer. That gives a decoder f with q(x) = f(R(x)). Conversely any such decoder gives equal outputs on equal records. No choice on an empty value matters.',
 '**Minimum.** For a family of targets, group cases by their joint answers. Every adequate record must separate those groups. Storing the group achieves the bound.',
 warn('One fibre may force true and another false. Global recoverability never requires one answer everywhere.'))
 folio('calculus',s,'How to build the proof','F17  /  Calculus.lean, branch_eval and proof_or_collision',
 'Let S be finitely many jointly available Boolean reads. S⊥ is the set of pairs agreeing on every read. S⊥⊥ consists of the questions that agree on all those pairs.',
 law('**With constants, XOR and change**\nq belongs to S⊥⊥ exactly when a finite formula over S computes q on X.'),
 '**Necessity.** Agreement survives each gate. Induction over the formula proves the claim.',
 '**Construction.** Split the cases by one read p. Recurse on both sides. At a leaf use the common target bit, or 0 if empty. A mixed leaf supplies a collision. Join the two formulas by',
 law('branch(p, yes, no)\n= no ⊕ p · (yes ⊕ no).\nAt p = 0 keep no. At p = 1 cancel no twice.'))
 folio('limits0',s,'What an obstruction proves','Limit.lean  /  F17  /  signed Boolean calculus',
 '**Insufficient observations.** A collision rules out every function of the record. Adding gates cannot repair it.',
 '**Insufficient operations.** Given p and q, the record determines pq. XOR alone still cannot express it. The obstruction is the allowed fragment.',
 '**Insufficient support.** All coordinates of a stream determine whether any 1 occurs. Any finite formula reads only finitely many coordinates. A spike beyond them defeats the formula.',
 law('Finite S permits the proof even on arbitrary X. Computing which branches are empty on an infinite X can require a separate argument. On a supplied finite table the recursion is executable.'),
 'A decoder constructed from a target column certifies that column. The origin and correctness of the target still need evidence.')
 folio('joint0',s,'Why force needs joint cases','F16  /  worked correlation counterexample',
 'Suppose two reports each say p is free and q is free. Does disagreement follow? Keep the compatible pairs together.',
 tab('Possible (p,q)|p XOR q|p AND q','00, 11|forced 0|free','01, 10|forced 1|forced 0','all four|free|free'),
 'Both one-bit reports are identical in every row. A rule using only those reports would have to give the same verdict three times. It cannot be exact.',
 law('For each retained value, keep the joint image J of the reads. To evaluate any formula, apply it to every tuple in J, then collect the answers.'),
 'This is minimal for all Boolean tests. If two images differ at tuple u, the test “equals u” can return 1 on only one side. Constants, product and negation express that test.')
 folio('switch0',s,'What “always” can mean','ForceSwitch.lean, contract, supplied, oneEdge, inevitable',
 'In the switch construction a completion exists at s exactly when s = 0 or the supplied formula is satisfiable. The false setting is always possible.',
 tab('Constraints|Switch values|Force','no solution|0|false','has solution|0 and 1|free'),
 'Therefore “is false inevitable?” has a definite answer. A satisfying instance leaves the switch itself undecided. Requiring the opposite setting turns completion into the original existence problem.',
 warn('A determinate question, a uniquely forced value, a chosen witness and an efficient procedure are four different claims.'),
 'For example, a rule allowing either of two solutions establishes feasibility. It supplies no preference between the solutions and no obligation to act.')
 folio('cohen0',s,'Which kind of forcing?','Cohen.lean 68-83, 153-208  /  Modal.lean  /  F16',
 '**One fibre.** Restrict admissible cases by the record. Further restriction preserves a forced answer whenever the new fibre remains occupied.',
 '**Partial assignments.** In the Cohen construction, extensions preserve assigned sites. At a fresh independent site either bit may still be written. The coordinates and admissible extensions are extra structure.',
 '**Connection.** Use equal-record pairs as letters. A diagonal pair gives disagreement 0. A collision gives 1. Thus both bits are available exactly when recovery fails. Independent copies let those choices recur.',
 '**Modal version.** Quantify over maximal compatible families. This needs a specified compatibility relation. None of these constructions supplies the first physical event.',
 links=[('Ontology','onto'),('Execution','action')])

 s='03   /   Ontology'
 folio('onto',s,'What is an expression?','October S39-S42, S46-S48, S51-S53  /  historical scope',
 '**In the October model**, A fixes the local space of reference. Content is what occupies it through expressions. An expression is how that content manifests relative to A at a moment. A state is the set of expressions present then.',
 'Content fixes a ray. Its expressions can differ in departure. Greater departure corresponds to lower compatibility. A compatibility score does not prove an implication.',
 '**An agent** is a cluster whose expressions form a pattern tending toward a reference state and returning after disturbance. Whether it persists across observations is empirical.',
 law('Keep the content, its manifestation, its reference and the observation distinct. Changing A can change what a manifestation means.'),
 links=[('State Law','state0'),('Live expression','live0')])
 folio('state0',s,'A record of a moment','October S42, S44-S47, S50  /  State Law',
 'An invocation names one reference A or none. A window (t′,t] lies inside it, cut whenever operation L1 changes. The first record supplies the starting gap. Moments need order, with no fixed clock.',
 '**L1** says whether A operates. **L2** is a supplied degree in [0,1]. A known positive L2 requires operation and known zero requires inactivity. Flag a contradiction before giving a verdict.',
 '**L3** normalizes starting residual volume minus ending volume. A smaller gap is positive. No change gives zero. The volume encloses expressions and excludes the reference cone. The drawing and normalization rules remain choices.',
 law('No A gives Absent. Inactivity gives Inoperative. Missing evidence while operative gives Unsigned. Otherwise V(W) = L2(W) · L3(W).'),
 'These are measurement outcomes. F16 instead classifies possible completions of a target.')
 folio('fields0',s,'What the two fields mean','October S40, S49  /  v7 core, Primitives.lean 38-66',
 'The early reference model has three paired axes. Material to constitutive runs from base to apex. Local/global and input/output supply the other poles. Input implies no required height.',
 'In the later metric-free model θ names a meridian. The apex is (r,h) = (0,1). Below it, 0 ≤ h < 1. Put u = 1 − h and v = r ≥ 0.',
 tab('Condition|Region','v < u|interior','v = u|lateral interface','v ≥ u|exterior site','u ≤ v ≤ 1|admissible cell'),
 'The two setpoints (u,h) and (v,1−v) must lie in the closed cone. At v = u they coincide. The exterior test includes the boundary. A site at v > 1 misses the vertical bound.',
 links=[('Count the cells','cells0'),('Ground a claim','ground0')])
 folio('ground0',s,'How a meaning is grounded','Construction  /  F12, F15  /  v7 two-setpoint test',
 'A field name on a node does not connect a source to a theorem. Supply a map from each admissible source case to the formal inputs. State how to read the output back.',
 law('For every admitted x, require\ndecode(run(encode(x))) = target(x).\nCarry units, thresholds and scope with the map.'),
 'Example at h = 0.4. Sites r = 0.8 and r = 1.2 both satisfy the exterior test r ≥ 0.6. Their vertical setpoints have heights 0.2 and −0.2. Only the first is a cell.',
 'A representation retaining only “exterior” fails. The two cases are a certificate. Retaining also r ≤ 1 repairs exactly this question on the stipulated below-apex domain.',
 warn('An exact encoding proves the stated correspondence. Whether the measurements fit this geometry still needs observation.'))
 folio('live0',s,'Three uses of “expression”','S47-S48  /  D1, F13  /  Nov 27 and Dec 19-20 originals',
 '**Manifestation.** In the earlier ontology an expression belongs to content, a reference and a moment. The record is an observation of state.',
 '**Term.** In D1 an expression is a query. Reusing its value can be safe when no additional trace, permission or resource matters.',
 '**Participant.** In the live design an expression is a continuing agent session. It may carry private history, authority, obligations and open questions. Two sessions with identical readings can remain two participants.',
 law('A participant enacts a term at an event. The event creates a record. A record can ground a claim. A claim can constrain a later event.'),
 'A source span can express all three meanings. Keep separate identifiers and say explicitly which correspondence is claimed.')
 folio('edges0',s,'From formulation to proof','Proposed research schema  /  compare blueprint §9',
 'One claim can have several proofs. A proof can use a premise twice. Give each inference its own ordered list of premise slots.',
 tab('Object|Relation|Object','Occurrence|expresses|Claim version','Claim|scoped by|Formulation','Inference|uses slot i|Premise','Inference|concludes|Claim version','Check|verifies|Exact statement','Event|emits|Receipt','Revision|supersedes|Older version'),
 'Preserve the source bytes, span, speaker and edition. A citation locates text. An inference requires a rule and premises. A check records the exact assumptions, result and checker.',
 'A correction affects the paths that use it. Recheck dependent inferences. An independent proof can still support the same conclusion. Keep the earlier event visible.',
 links=[('Graph explorer','graph'),('Blueprint §9','s9')])
 folio('chain0',s,'One claim through the graph','Worked dependency example  /  F5, F9, F10, F15',
 '**Claim.** A + B supplies 1. Bind the ordered pair a,b, its positive edge and the two-case domain. The evaluation table proves this scoped claim.',
 '**Use.** An inference builds NOT p as (A + B) ⊕ p. Its first premise is that the chosen unit is 1 on every admitted input. Record the premise and the occurrence of p in separate slots.',
 '**Revision.** Add c with D(a,c) = D(b,c). At c, A + B gives 0 and the compiled negation gives p itself. Preserve the original two-case theorem. Reject its unrestricted reuse.',
 law('The same witness defeats the proposed unit and its downstream negation. A separate supplied unit restores negation without changing the history of the failed extension.'))
 s='04   /   Definitions'
 folio('defs',s,'Which words are primitive?','D1-D7  /  F1-F22  /  implementation dictionary',
 'In the small language, start from an input query, compare recursively with other, and admit change for paid products. Check recover outside the expression. All 32 implementation words have their own entries.',
 links=[('32 definitions','d4'),('D1-D7 and F1-F22','spec0')])
 for j,(label,key) in enumerate([('Objects, charges and pairing','four'),('Formulation and targets','form0'),('Six senses of equality','equal0'),('Boolean definitions and costs','boolean'),('Derive, force and recover','force'),('Word groups and compiler','dialect0')]):
  tocrow(j,key,label,261+46*j,h=41)
 folio('form0',s,'Define the problem first','F12  /  original five components',
 law('**Formulation  F = (X, S, T, A, C)**\nX   admissible cases\nS   available questions or reads\nT   required outcomes\nA   permitted constructions and actions\nC   resource accounting'),
 'For the plane example, X is {0,A,B,A+B}. S supplies p and q. The target is pq. Allow XOR and product. Charge each distinct shared product once. The optimum is one product.',
 'Drop q and the pair B, A+B makes the task impossible. Keep q and drop products and the parity proof blocks it. Allow a new turn after compression and the required record grows.',
 warn('A declared equality or evidence policy can be attached to the formulation. Adding a new field to the five components is a design extension.'))
 folio('equal0',s,'What does “same” mean?','F13-F14  /  equality depends on what can be used',
 'A derivation is a justified construction under a formulation. [[a,b],b] and a give identical answers. The first may have used b twice.',
 tab('Equality|Required agreement','Syntactic|Construction','Extensional|Every admitted answer','Mechanical|All authorized futures','Trace|Required port history','Resource|Relevant costs','Contextual|All allowed contexts'),
 '**Example.** A double turn restores the value but occupies two places in an enacted history. An observer that counts turns or a rule that consumes a permission distinguishes it from doing nothing.',
 law('Choose the equality before merging nodes. A common value can be shared while preserving two uses, two speakers or two proof obligations.'))
 folio('trace0',s,'How a trace becomes a query','F20-F22  /  equality of future behavior',
 'A trace h is an ordered history of enacted actions. The empty history is ε. Leave a possible future t open as its argument.',
 law('Q_h(t) = view(ht)\nQ_ha(t) = Q_h(at)'),
 'The second identity follows by regrouping concatenation. If two pasts have equal future queries they still agree after the same action, because every test after a is already a test beginning with a.',
 '**State** is the class of histories with equal future queries. **Memory** retains the distinctions required to identify that class. **Reuse** requires permissions and successor records to agree.',
 'Include refusal or the legal domain in the view. Comparing only mutually successful requests can erase the right to act. The quotient defines an update once an action occurs.')
 folio('boolean',s,'Ordinary gates and cost','F9-F11  /  full adder identity',
 'Here + means XOR. Juxtaposition means a paid product. A unit must be supplied or derived on the whole admitted domain.',
 tab('Question|Expression|Products','false|x + x|0','NOT x|1 + x|0','equal|1 + x + y|0','x OR y|x + y + xy|1','NAND|1 + xy|1','if x then y else z|z + x(y + z)|1'),
 law('**A full adder**\nsum = a + b + c\ncarry = a + (a + b)(a + c)'),
 'Expand the product and use a² = a. The result is ab + ac + bc. At c = 0 this is ab, so zero products cannot suffice. One is optimal for independent inputs.')
 folio('dialect0',s,'The 32-word surface','Candidate dictionary  /  dictionary.rs and parser audit',
 '**Declare**   model, port, line, case, word, bit, read. Bind scope, admissible data and observations.',
 '**Compute**   compare, other, change, branch. Use supplied tables or derived operations.',
 '**Transform**   turn, braid, produce, witness, compose, compile, enact. Each needs its own carrier, input and failure behavior.',
 '**Judge**   covers, force, switch, perp, cancel, derive, reuse, reversible. Check what is determined and what survives further use.',
 '**Search or certify**   build, encode, decide, perp_inf, prove, refute. A stated expectation and a verified certificate are different artifacts.',
 law('Use .obl for the task, Rust for deterministic elaboration and execution, Lean for checking the specific formal claim. Keep the source-to-claim map.'),
 links=[('All definitions','d4'),('Runtime','s8')])

 s='05   /   Combinatorics'
 folio('comb',s,'Before there are numbers','Profiles.lean  /  Realization.lean  /  all pairs admitted',
 'Make every pair of distinct ports available, including two disjoint pairs. Compare two unordered pairs. Ignore any common renaming of their endpoints.',
 tab('Report|Example|Shared ends','I  identical|ab, ab|two','O  overlap|ab, ac|one','D  disjoint|ab, cd|none'),
 'This list is exhaustive. Match the common ends first, then the unmatched ones. Any two examples with the same pattern differ only by renaming.',
 law('**Why reports cannot compose**\nab → bc → ab gives O,O and ends at I.\nab → bc → ac gives O,O and ends at O.\nab → bc → cd gives O,O and ends at D.'),
 'The same two reports permit every answer. A composition law needs a different record.',
 links=[('Construct the record','changes0'),('Fusion table','table0')])
 folio('changes0',s,'What changed?', 'Changes.lean  /  ChargeBridge.lean  /  F5 coordinates',
 'Hold ab fixed. Observations ab, ac and cd now realize I, O and D against a common reference. On moving from r to s, keep the singleton tests whose answers changed.',
 law('Δ(r,s) = {r} symmetric difference {s}.\nA repeat gives zero. Otherwise exactly two labels change. Reversal gives the same record.'),
 tab('Change|D,I bits|Name|F5 replies','empty|00|is neither|00','IO|01|isn’t|10','OD|10|is|01','DI|11|is both|11'),
 'The three membership bits have even parity. Keeping D and I recovers O as their XOR. Identify OD with A and IO with B. The two F5 readings are the coefficients in reverse order.',
 'This is a construction from available pairs, a fixed reference and an undirected change record. Those choices carry information.')
 folio('table0',s,'Why the law is unique','Changes.lean, endpoint rule  /  27 chains checked',
 'Require m(Δ(r,s), Δ(s,t)) = Δ(r,t). In symmetric difference, the two copies of the middle test cancel. This proves existence.',
 tab('+|0|IO|OD|DI','0|0|IO|OD|DI','IO|IO|0|DI|OD','OD|OD|DI|0|IO','DI|DI|OD|IO|0'),
 '**Uniqueness.** Two nonempty changes share a label. Put it in the middle. A zero change repeats an endpoint. Thus the 27 chains constrain all 16 entries, leaving no freedom.',
 'Count them. Three chains give (0,0). Nine input pairs occur twice. Six ordered distinct active pairs occur once. Total 3 + 18 + 6 = 27.',
 warn('With four report labels, two changes can be disjoint. No common middle then exists. The endpoint argument alone misses those entries.'))
 folio('sign0',s,'What fixes the sign?','ChargeBridge.lean  /  Changes.lean  /  signed lift example',
 'Two changed-label sets have odd intersection exactly when they are distinct and nonempty. In the two coordinates this gives β((a,b),(c,d)) = ad + bc. Here + is XOR.',
 law('A square sign uses Q(x + y) = Q(x) + Q(y) + β(x,y). Choose Q(A) and Q(B). Then Q(0) = 0 and Q(C) = Q(A) + Q(B) + 1.'),
 'Four choices remain. Requiring the same value on all three active labels forces that value to 1. Renaming the original endpoints preserves I,O,D and cannot impose that extra symmetry.',
 '**One lift.** Multiply labels by fusion with sign (−1)^f, where f = ac + bd + ad. Bilinearity gives associativity. Reversal changes the exponent by β. Every active square has negative sign.',
 'The extra sign can preserve an order effect invisible after the label alone is retained.')
 folio('rank0',s,'How many queries exist?','F4, F7-F8  /  direct count of four-item tables',
 'For n labeled items, self-silence fixes the diagonal. Symmetry leaves n(n−1)/2 free bits. Exclude the all-zero table to witness positivity.',
 law('If the comparison table has binary rank r, the generated XOR profiles number 2^r. Choose the coefficients of a basis independently.'),
 'Why even rank? Split off A,B with β(A,B) = 1. Subtract β(x,B)A + β(x,A)B from each x to leave a part silent to both. The remaining space is nondegenerate. Repeat in twos.',
 tab('Four items|Tables|XOR profiles','rank 0|1 excluded|1','rank 2|35|4','rank 4|28|16'),
 'A rank counts independent rows. It does not count the number of programs, histories or available participants.')
 folio('critical0',s,'The critical exponential','Critical cover §1  /  XOR-closed tests  /  nonempty demand',
 'Let W be the differences that must register. Use binary tests closed under XOR. A cover gives every member of W a nonzero string. Suppose the shortest cover has d bits.',
 law('Every shortest cover exhibits all 2^d − 1 nonzero strings. Even a longer cover cannot use fewer different reports.'),
 'Suppose v ≠ 0 is missing. Pick a position j with v_j = 1. XOR column j into every other column where v has a 1. Drop column j. Only zero and v could now become zero. Neither occurs.',
 'Repeat while possible. No step increases the number of reports. The final saturated width is at least d. A shortest cover attains the bound.',
 warn('At d = 2 the third active answer is compulsory somewhere. The theorem says nothing about meeting all three at one event.'))
 folio('eight0',s,'What eight ports can cost','Binary exponential  /  new enumeration of all 2,825 kernels',
 'Take the even subsets of eight ports, treating complements alike. Parity removes one bit. The complement identification removes another. Six bits remain.',
 'The 63 nonzero classes consist of 28 pairs and 70/2 = 35 balanced splits. A linear record hides a subspace K. It detects every required difference precisely when K avoids the required set.',
 tab('Required|Bits|Best kernels','all pairs|3|30','all splits|4|56','all nonzero|6|1'),
 'To reproduce the count, begin with zero and repeatedly add one new direction, discarding duplicate spans. Counts by dimension are 1, 63, 651, 1,395, 651, 63, 1. Keep the largest avoiding subspaces.',
 law('Detection and identification differ. Three bits can flag every pair against zero. Eight strings cannot individually name 28 pairs.'))
 folio('cells0',s,'Counting the two fields','One-law combinatorial study  /  Choice and Incidence',
 'An independent model takes one binary choice on labels. In every triple, repeats allowed, some entry wins against each entry in either order.',
 'Repeated entries force symmetric selection from the pair. A triple of distinct entries forbids a cycle. Hence wins are transitive and give a total order. Choosing the earlier label in any order works.',
 law('Use n ordered levels with apex first. A position has labels (u,v). Below the apex u is not first. Diagonal positions give n−1 boundary sites. Strict exterior has (n−1)(n−2)/2 cells. Interior has n(n−1)/2 sites.'),
 'The strict exterior plus boundary equals the interior count. Swapping positions fixes the diagonal. Identifying the levels with admissible setpoints uses the order and cutoff.',
 warn('An order was encoded by the choice law. Plain symmetric comparison alone admits many incompatible orders.'))
 folio('history0',s,'What fusion forgets','Self-reference  /  Memory.lean  /  comparison-memory',
 'Fix a nonzero result y in a nondegenerate binary space of dimension r. Its positive parent pairs are (x,x+y) with β(x,y) = 1. Half the vectors qualify. Thus 2^(r−1) ordered and 2^(r−2) unordered pairs give the same result.',
 'At rank four that is eight ordered pairs or four unordered. The turn about y fixes the result and swaps its parents. A result alone cannot name the first parent.',
 law('Let s be the fused sum of a list. Let m be the parity of all positive comparisons between positions, counted once per unordered pair. Joining (s,m) with (t,n) gives\n(s+t, m+n+β(s,t)).'),
 'The empty list and A,B,A+B both sum to zero. Their m bits differ. Observing m now and after every one-item extension recovers m and all comparisons with s. Exactly one extra bit is needed for this use.')
 folio('nine0',s,'Why a return can take nine','Self-reference  /  rotated return and second closure',
 'A pure XOR history cancels two copies of the same item. Repeating the same translation cannot make a nine-cycle. Change what is retained and what is transported.',
 'Each triple has even parity, so its possible states are 000, 011, 101 and 110. Take three triples P,Q,R. Rotate the three slots by ρ.',
 law('Update (P,Q,R) → (ρR,P,Q).\nThree updates rotate every triple. Nine restore them. Only 000 stays fixed under one rotation. The 63 nonzero states form seven nine-cycles.'),
 'Among 6 × 6³ block-preserving permutations, choose a block three-cycle in 2 ways, two slot transfers in 6² ways and their final composite three-cycle in 2 ways. That gives 144 of 1,296.',
 warn('The transport rule is additional structure. Also demanding even columns at every step forces R = ρR, then every block zero.'))

 s='06   /   What one question forces'
 folio('two',s,'One bit can require the entire state','TwoTurns.full_record  /  F8 + F15 + F18 + F21',
 'Take a full finite nondegenerate alternating binary space V. Every turn T_a(x) = x + β(a,x)a is available. Store a record before learning which zero, one or two turns will precede a fixed Boolean question q.',
 law('**Exact minimum record alphabet**\n1 if q is constant.\n2 if q distinguishes only zero from nonzero.\n|V| if q differs on at least one nonzero pair.'),
 'These are the only possibilities. In the last case even an unrestricted nonlinear record must preserve every point. Two turns suffice in every dimension. Sometimes one fails.',
 warn('This is a statement about the information needed for a promised set of futures. It gives no reason for an encounter to occur. Restrict the actors and intermediate answers appear.'),
 links=[('Proof','proof1'),('Four-case example','reuse0')])
 folio('reuse0',s,'Watch a record break','SovereignQuotients  /  extension to two allowed actors',
 'Return to t = pq, true only at C = A+B. T_A fixes 0,A and exchanges B,C. T_B fixes 0,B and exchanges A,C. Keep the question fixed and vary the allowed action.',
 tab('Input|t now|after A|after B','0|0|0|0','A|0|0|1','B|0|1|0','C|1|0|0'),
 '**Now only.** Two distinct answers, so one bit suffices.\n**Allow A.** Three different pairs (now, after A). Repetition adds nothing since two A turns cancel.\n**Allow A and B.** All four rows differ.',
 law('The question never changed. The required state grew from two classes to three to four because different continuations became available.'),
 links=[('Test a record','demo0'),('Proof','proof1')])
 folio('proof1',s,'Proof 1  /  A hidden pair','Two-turn theorem  /  finite dimension at least two',
 'Write x ~ₖ y when every common word of at most k turns gives equal final q values. This is equality of answer lists, hence an equivalence relation. The minimum record size is its number of classes.',
 'Suppose x ≠ y and x ~₂ y. After any one common turn their images are equivalent at depth one. The empty word also gives x ~₁ y. Let H be their depth-one class.',
 law('We will show H spans V and contains three points u,v,u+v, allowing repeats. These two facts force q to be constant on every nonzero point.'),
 '**If x = 0**, turns fix x. Every v with β(y,v) = 1 belongs to H, since T_(y+v) sends y to v. This affine half spans V. Its differences give the kernel and any one of its members completes the span. Zero itself belongs to H.',
 'Interchange x and y if y = 0.')
 folio('proof2',s,'Proof 2  /  Fill the span','Two-turn theorem  /  two distinct nonzero points',
 'Now x,y are independent over the binary field. Put k = β(x,y). The map L(v) = (β(x,v),β(y,v)) is onto because the two linear forms are independent.',
 law('Every v with L(v) = (1,k) belongs to H. The turn about x+v takes x to v and fixes y since β(y,x+v) = k+k = 0. Exchanging x and y gives the fibre (k,1) too.'),
 'Differences within a full fibre span ker L. If k = 0 the two fibres project to 10 and 01. If k = 1 the original x and y project to 01 and 10. In both cases H spans V.',
 '**A triple inside H.** For k = 1, the fibre 11 contains x+y. For k = 0, choose v in the fibre 10. Then v+x is in that same fibre, so x,v,x+v are all in H.')
 folio('proof3',s,'Proof 3  /  Every answer','Two-turn theorem  /  conclusion and sharpness',
 'For any actor a, at least one of u,v,u+v pairs silently with a. Three ones cannot satisfy linearity. So T_a fixes a member of H. All members of H agree after T_a. Their common answer must equal q on H.',
 law('For any w ≠ 0 choose v in H with β(v,w) = 1. Such v exists since H spans V and β is nondegenerate. T_(v+w) sends v to w. Thus q(w) is the common answer.'),
 'A hidden pair at depth two therefore forces constancy on nonzero points. Conversely every turn is invertible and fixes zero. If the active values are constant, only zero can differ. This proves all three counts.',
 '**Sharpness.** In dimension four choose distinct nonzero x,w with β(x,w) = 0. Ask whether the point equals w. No single turn takes x to w, so 0 and x agree through depth one. Two turns separate them.')
 folio('census0',s,'Check every Boolean question','Fresh enumeration  /  verify.py  /  finite evidence',
 'On 16 points there are 2^16 Boolean targets. Starting with the target labels, replace each label by its old value and the ordered labels of all turn successors. Group equal tuples and repeat to stability.',
 tab('Smallest sufficient depth|Targets','0, constant|2','0, zero vs active|2','1, full separation|55,522','2, full separation|10,010'),
 'The counts sum to 65,536. In dimension two, the analogous split is 2, 2, 12, 0. These counts were computed directly from the transition tables, without using the proof to generate the outcomes.',
 law('For N points, exactly 2^N − 4 Boolean targets require full separation in positive even dimension. The exceptions are the two constants and the two orientations of the zero test.'))
 folio('limited0',s,'If only named turns are legal','Critical study  /  horizons and linear questions',
 'For a linear question β(j,x), pull it back through T_a. The new question is β(j,x) + β(j,a)β(a,x). Comparing with the unchanged question exposes a exactly when β(j,a) = 1.',
 'Connect positive pairs among the allowed axes and the root j. The span L_h of questions available by depth h is exactly the span of the root and axes within h edges. Each pullback adds only an adjacent axis. Conversely subtracting a question from its pullback recovers each next neighbor.',
 law('On the full nondegenerate space the number of required records is 2^d for d = dim L_h. Equal records can hide only differences silent against L_h. Joint basis readings attain the bound.'),
 'For restricted initial states count the classes actually reached. If actions depend on permissions, include the domain of each action in the record test.')
 folio('named0',s,'A second, slower example','Critical study  /  direct named-turn enumeration',
 'Take four independent names A,B,C,D with every distinct pair positive. Let j = A+B+C. For x = aA+bB+cC+dD, β(j,x) = d. Only the four named turns are available.',
 tab('Before reading|Answer','no turn|d','D|a+b+c+d','A then D|a','B then D|b','C then D|c'),
 'Depth zero sees one independent bit. Depth one sees two. Depth two sees all four. This gives 2, 4 and 16 record classes. Zero and A+B agree until the test A then D.',
 law('Allowing every axis and allowing the named axes are different contracts. A model can generate a composite question without authorizing the corresponding action.'),
 links=[('Interaction','action'),('Experiments','labs')])
 s='07   /   From algebra to action'
 folio('action',s,'A1  /  What happens?','F18-F19  /  Rigidity.lean  /  actor-only hypotheses',
 'Choose a marked actor a. Its turn adds a to the target x precisely when the comparison is positive. The actor is silent to itself, so the comparison bit survives. A second turn cancels the first.',
 law('T_a(x) = x + β(a,x)a\nβ(T_a x,T_a y) = β(x,y)\nT_a T_x = T_y T_a   where y = T_a(x)'),
 'The two cross terms in the middle identity cancel. Conjugating the target turn by the actor gives the final identity. Passing (a,x) to (T_a x,a) preserves the total action.',
 'Under the separated, actor-only symmetry and preservation assumptions of the full proof, identity and turn remain. Requiring nontrivial action selects turn. Admission, direction and actual occurrence still need a rule.',
 links=[('A1 proof','s3'),('A2 selection','select0')])
 folio('select0',s,'A2  /  Who accepts the task?','D7  /  F22  /  proposed execution contract',
 'A proof that a solution exists cannot assign an obligation to a participant. In a live system a named participant or an already authorized standing rule must accept it. Keep the authority, target, permitted actions, disclosure and stopping condition in the acceptance event.',
 law('After acceptance, retain only actions for which every possible reply leaves a permitted way to finish within the remaining budget. Work backward from successful leaves.'),
 'No surviving action means obstruction under the contract. One means the first move is forced if work must proceed. Several mean a choice remains. A tie rule is a policy.',
 'The author separated execution and selection. Optimus supplied the labels A1 and A2. The accepted sequence ends at F22. F23 and F24 were withdrawn.',
 links=[('A2 proof','s4'),('Six decisions','d1')])
 folio('sources0',s,'Where the definitions came from','Provenance  /  source names and section anchors',
 '**October.** RULINGS.jsonl, S1-S53 and relay U1. All 54 source lines matched the prior hashes. S42 and S44-S53 govern the historical definitions here. S52 distinguishes approval from ratification. ONTOLOGY.md is a proposed diagram.',
 '**December 11-13.** Sessions 01a267dc, 01a267b6 and 01a26848. The force exchange at lines 3790-3888 distinguishes recovery from a logical calculus. The YES Exchange Dynamics, Logical Calculus and Self-Reference studies retain the arguments.',
 '**December 18-20.** ArkenOS elemental transcript lines 239, 249, 1014, 1167 and 1455. Specification ORDER lists D1-D7 and F1-F22. The numbered definitions and later explanatory notes have distinct authorship.',
 'Use the source anchors at the foot of each page to match a result to its assumptions. The earlier research edition follows these checks.',
 links=[('Verification','audit0'),('Research','archive')])
 folio('audit0',s,'What was checked this time','Verification scope  /  no external upload or frozen writes',
 '**New work.** The two-turn argument is a mathematical proof in prose. A separate finite calculation checked all Boolean tables at ranks two and four, including their minimum class counts. Lean 4.36 checked the general full-record implication in TwoTurns.lean.',
 '**Fresh finite checks.** All 27 chains, their 16 fusion constraints, the pairing and signed lift, the branch and adder identities, all 64 comparison tables on four names, 2,825 subspaces for eight ports, the named-turn example and all 63 nonzero rotated states.',
 '**Historical sources.** The October comparison checks source identity. Reading historical definitions and saved proofs does not certify every upstream result. This revision did not rerun the frozen builds or every conversation.',
 law('Scope matters. A conditional theorem about all allowed turns gives a bound for that formulation. It does not ratify a physical law, autonomous policy or new primitive.'),
 links=[('Lean result','formal0'),('All research','archive')])

 folio('formal0',s,'What Lean checked','TwoTurns.lean  /  full_record  /  Lean 4.36.0, import Init',
 '**Input.** A set of profiles with addition and a symmetric, alternating, additive comparison β. Equal comparison rows identify the same profile. A profile is active if some comparison with it is positive.',
 law('Suppose q differs on two active profiles. If R(x) = R(y) implies equal q answers after every common pair of turns, then x = y.'),
 'The formal argument allows arbitrary query outputs and record types. A zero turn is available as the turn about z+z. Thus two slots also test shorter histories. Finiteness is needed for the numerical census only.',
 'The proof constructs a comparison that both separates x,y and sees a chosen active point. It uses that comparison to find a fixed class member for each turn and to reach each active target.',
 'The checker reported propext, Classical.choice and Quot.sound. The sharp example and the small exceptional counts are separate arguments.',
 links=[('Written proof','proof1'),('Finite results','census0')])
 page('Reference    /    Definitions','spec0', 'defs','Definitions',title='All decisions and foundation items')
 title('D1-D7 and F1-F22',25)
 fixed(M,105,L,'Select an entry for its definition and use. The numbering follows the ArkenOS specification.',14,mut,58)
 ds=[('D1  Query','pri'),('D2  Other','grammar'),('D3  Grammar','grammar'),('D4  Recover','recover0'),('D5  Change','gate'),('D6  Reductions','defs'),('D7  Language','grammar'),('F1  Items','pri'),('F2  Otherness','pri'),('F3  Query','pri'),('F4  Recursion','grammar'),('F5  Distinctions','four'),('F6  Neutrality','pairing'),('F7  Fusion','pairing'),('F8  Pairing','pairing'),('F9  Product','gate'),('F10  Logic','boolean'),('F11  Program','boolean'),('F12  Formulation','form0'),('F13  Derivation','equal0'),('F14  Equality','equal0'),('F15  Preservation','recover0'),('F16  Force','force'),('F17  Derivability','calculus'),('F18  Turn','action'),('F19  Crossing','action'),('F20  Trace','trace0'),('F21  Future query','trace0'),('F22  State','trace0'),('32 words','d4')]
 for j,(nm,k) in enumerate(ds):
  btn(M+114*(j%3),164+45*(j//3),108,40,nm,k,2 if j<7 else 0 if j<22 else 3,12.6)
 for i in range(4):
  page('Try it    /    Preserve the answer','demo'+str(i),'reuse0','Example',title='Test a record' if i==0 else None)
  title('Which cases merge?',26)
  fixed(M,109,L,'Ask whether the input is C. Choose which turns may happen before the answer is needed. Equal rows can share one record.',15,mut,87)
  rowbtn(199,[('None','demo0'),('A only','demo1'),('B only','demo2'),('A and B','demo3')],i,43)
  cols=[0]+([1] if i&1 else [])+([2] if i&2 else [])
  groups={};colors=[mint,warm,'#DFE9FA','#EBE1F4']
  for j,bits in enumerate([(0,0,0),(0,0,1),(0,1,0),(1,0,0)]):
   token=tuple(bits[z] for z in cols)
   g=groups.setdefault(token,len(groups))
   rect(M,283+j*40,L,36,colors[g],5)
   for l,word in enumerate(['0ABC'[j],*(str(v) if p in cols else '-' for p,v in enumerate(bits)),str(g+1)]):
    x=M+(l+.5)*L/5
    if j==0:tx(x,271,['Input','Now','After A','After B','Group'][l],12.2,'Bold',mut,'center')
    tx(x,307+j*40,word,15,'Bold',ink,'center')
  tx(M,478,str(len(groups))+' record classes',20,'Bold',sea)
  fixed(M,495,L,['0, A and B all answer no. Only C answers yes. One bit works for this promise.','A turn about A sends B to C. B must split off. Zero and A still agree forever under A.','A turn about B sends A to C. A must split off. Zero and B still agree forever under B.','Every row differs. A record must now distinguish all four cases even though the final answer is one bit.'][i],15,ink,90)
  rowbtn(574,[('Original question','worked'),('General proof','proof1')],h=37)


 folio('frames0','01   /   Primitives','What the four names denote','Distinctions.lean  /  DistinctionGroup.lean  /  F5',
 'In the charge basis, (u,v) denotes uA + vB. On the ordered probes (a,b), its replies are (v,u). Each anchor is silent to itself and positive to the other.',
 tab('Name|Charge|Replies|Real port','is|10|01|(0, 1)','isn’t|01|10|(1, 0)','is both|11|11|(1, 1)','is neither|00|00|(1, −1)'),
 'The real ports are four directions. In that model “is neither” has a nonzero representative. The correspondence uses names and exchanges. Reducing (1,−1) modulo two would merge the last two directions.',
 warn('Force asks a different question. A 00 profile gives two definite negative replies. An empty set of compatible cases gives no reply. Likewise 11 differs from a single question with two possible outcomes.'),
 links=[('Four distinctions','four'),('Force logic','force')])
