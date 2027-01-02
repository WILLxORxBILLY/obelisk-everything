import json
H='1db9f9efbe3ca4ad3026c415d450723660b5b024'
R=f'scratch/lw/files/{H}/'
B='new/observer-composition/'
S='new/observer-composition'
recs=[]
def q(path,a,b,claim,kind,study=S,speaker='report of a study',date='not stated in the file'):
    full=B+path
    t=open(R+full,encoding='utf-8').read()
    i=t.find(a); assert i>=0,(path,a)
    j=t.find(b,i); assert j>=0,(path,b)
    s=t[i:j+len(b)]
    recs.append(dict(id=f'LN-20-{len(recs)+1:03d}',quote=s,file=f'later/{H[:10]}/{full}',line=t.count('\n',0,i)+1,date=date,speaker=speaker,claim=claim,study=study,kind=kind))
m='REPORT-50.md'; s50=S+' (Report 50)'
q(m,'Consider how a live recipient','no probability, dimension of memory or commutativity hypothesis enters this calculation.' if False else 'enters this calculation.','Report 50: identifying direct reversal and independent triangular return with doing nothing, the group of closed recipient paths on the original eight has exactly two elements; the nonidentity is six alternations of two residents. By the report.','result',s50)
q(m,'There is a decisive qualification.','can reveal a third answer.','The grade program also models every closed path as identity; a receiver needs one distinction to avoid collapse. Under the local laws, sensitivity to any closed path at a launch equals sensitivity to the six-turn exchange.','status-or-limit',s50)
q(m,'The two supplied eight-slot openings','Every hit preserves charge.','The openings, binary form B and charged grades are supplied; Q is 1 on the opening and hits preserve charge.','supplied',s50)
q(m,'1. **Recipient locality.**','Some closed path changes the residual state at the launch being tested.','The contract of the theorem: recipient locality, independent-triangle return, and optional sensitivity.','definition',s50)
q(m,'Requiring that service across all sectors is extra.','on an arbitrary hidden register.','Cleanup across all sectors is an extra demand; no F-rule imposes it on a hidden register.','supplied',s50)
q(m,'**Theorem.** With conditions 1 and 2','has exactly two elements.','Return theorem (conditions 1 and 2): every transport is set by one involution g; a transitive nontrivial return orbit has exactly two elements. Written proof plus exact finite certificate.','result',s50)
q(m,'**Sharp audit.**','force all the others, allowing arbitrary reversible transports.','Exactly 3,241 independent triangular identity tests are necessary and sufficient to force the rest, for arbitrary reversible transports.','result',s50)
q(m,'A one-point fibre and the regular double cover','why no unconditional physical phase, detection or progress follows.','Countermodels: one-point fibre agrees with the double cover on grades; dropping locality or inverse compatibility breaks the result; a stalled realization satisfies all conditional equations. So no unconditional phase, detection or progress.','countermodel',s50)
q(m,'**Scope.** Six plus admits binary quotients','in the other dimensions.','Only six-minus and eight-plus force exactly binary returns when a nontrivial return is required (classification of nonsingular binary forms, 2m>=6).','result',s50)
q(m,'Fix an actual resident, restore the other seven','priced separately.','Crossing price setting: one resident, other seven restored exactly, only positive offers across the cut counted.','definition',s50)
q(m,'Thus the largest eigenvalue equals eight','universal group of order two.','The largest price-kernel eigenvalue equals eight exactly in six-minus and eight-plus, the same two cases where the universal group has order two.','result',s50)
q(m,'No physical real vector space was assumed.','assumed.','The rank-seven price kernel giving 28 equiangular lines is derived under preservation by seven offers and least scalar rank, with no physical real space assumed.','status-or-limit',s50)
q(m,'**Uniqueness.** In any faithful real line realization','forces $c^2=1$.','Uniqueness of the root realization holds inside faithful real line realizations by orthogonal root reflections with this grade action.','result',s50)
q(m,'The conclusion concerns the emergent connection.','is still needed.','A means of comparing the two returns at the same physical site is still needed.','open',s50)
q(m,'For either bank the grade-return histories induce exactly','different pairs of terminal sign corrections.','Root-reflection and signed-product actions are independent: 2^15 pairs of terminal sign corrections at grade return, on either bank. Conditional on the supplied sign services.','result',s50)
q(m,'**Three unordered pairs' if False else 'There is a sharp negative result even when','three-edge star of the four active slots.','One fixed compiler realizes all six Report 47 commands on all 54 cuts through any three-edge star, on both banks.','result',s50)
q(m,'A cut, a causal role, a path class','are four different demands.','Cut, causal role, path class and particular physical meeting are four different demands.','status-or-limit',s50)
q(m,'Inaction, two hits and the six hits','canonical group of possible differences.','Inaction, two hits and six hits can return the same complete ordered grades; grade-only continuations agree.','countermodel',s50)
q(m,'**They cannot compel a receiver','protected routing or a physical quantum process is needed for either conclusion.','The eight cannot compel a receiver to distinguish the two elements; if one difference is independently retained, the whole reversible service obeying the laws is fixed on that orbit; with none, the one-point action is lawful.','forced',s50)
a='compulsion/ATLAS.md'; sa=S+'/compulsion (ATLAS)'
q(a,'The supplied comparison table and charged opening','are input data.','Comparison table, charged opening and the chart/comparison laws used with F5-F8 are input data.','supplied',sa)
q(a,'F18 governs an invoked update.','The grade action is a proper quotient of that service.','F18 governs an invoked update, F19 gives no obligation to invoke it; the new path quotient is a choice of which returns compose to identity.','definition',sa)
q(a,'Only the grade turn is used in the data portion','is a consequence of the dictionary.','Neither a residual-state action nor material identification follows from the vocabulary.','status-or-limit',sa)
f='compulsion/Frames.md'; sf=S+'/compulsion/Frames'
q(f,'**Minimum 491,520 states.**','at every launch.','Joint frame minimum 491,520 states (19 bits): a deterministic register with one coherent group action, separating every kernel difference of both the signed product and orthogonal lifts. Uses an external GAP subgroup list.','result',sf)
q(f,'Equipping it with the orthogonal lift of the entire frame is an explicit additional demand.','demand.','The orthogonal lift of the entire frame is an additional demand, not given by the grade program.','supplied',sf)
q(f,'**External input.**','of order 174,182,400.','The lower bound rests on an external classification input (ATLAS maximal subgroups from GAP CTblLib).','status-or-limit',sf)
q(f,'Executing the grade calls gives no automatic table lookup','nor a minimum for recording all histories.','The controller sits beside the native program; grade calls give no lookup, state installation, clock, issuer, source attachment or readable flag.','status-or-limit',sf)
q(f,'Thus each command requires in this implementation','attempted turns}.$$','Ternary realization: each command takes 113 attempted F18 turns on 120 writable roles, with installed schedule and legal misses.','result',sf)
q(f,'A detached controller supplied the same commands','remains an independent causal requirement.','Countermodel: a detached controller given the same commands passes every check while the intended recipient is idle; binding the advance to the encounter is an independent requirement.','countermodel',sf)
b='compulsion/bypass/README.md'; sb=S+'/compulsion/bypass'
q(b,'**For the eight, any six specified pair contacts','full positive contact menu was available.','Any six pair contacts can be forbidden with every ordered roster still attainable (also under undo); seven pair types are the minimum that certifies something listed happened from a changed exit. Exact grades at declared boundaries only.','result',sb)
q(b,'The replacing word may depend on the actual start','rules out a claim of historical necessity.','The replacement word may depend on start, action and exclusions; its existence rules out a claim of historical necessity.','status-or-limit',sb)
u='compulsion/bypass/Uniform.md'; su=S+'/compulsion/bypass (Uniform)'
q(u,'**Three unordered pairs are necessary and sufficient','can be removed even before the launch is chosen.','Three unordered pairs, any star, are necessary and sufficient to reproduce the six-letter service on both banks with words fixed before launch.','result',su)
q(u,'It neither forces issuance','the construction does not apply.','The compiler forces no issuance or physical route; if only positive requests can be issued and a miss aborts, it does not apply.','status-or-limit',su)
w='compulsion/flow/README.md'; sw=S+'/compulsion/flow'
q(w,'**Restoring seven residents gives','exactly seven dimensions.','Restoring seven residents gives an exact price 0,1,2,3 (shells 1,27,27,1) for changing the eighth; the least-rank preserved kernel distinguishing antipodes is 3-2d, positive semidefinite in seven dimensions.','result',sw)
q(w,'In particular the seven conditions','obey it.','Preservation of a read under the seven offers is a premise about the proposed read, not a demand on any physical instrument.','supplied',sw)
q(w,'Even an indefinitely extended terminal interrogation','is an additional resource.','The antipodal transfer x to x+u is invisible to every later internal comparison; exposing it needs access to the old operand, an extra resource.','countermodel',sw)
q(w,'Thus even though a particular encounter may admit','without that condition.','Compulsory participants and exact costs are conditional on the specified grade output; nothing forces an interaction without it.','forced',sw)
g='compulsion/sign/README.md'; sg=S+'/compulsion/sign'
q(g,'The **extra** signed contract','$a^2=-1$.','The signed lift (central sign, anticommutation, skew actors) is an extra contract.','supplied',sg)
q(g,'A **relay** is','while its coefficient matrix is triangular.' if False else 'triangular.','Any acyclic contact word can be respelled, on all inputs, so no written slot ever acts (given needed shortcuts); yet a simple attainable exit on E forces a relay despite triangular coefficients.','result',sg)
q(g,'**Closure criterion.**','however long.','Closure criterion: the bank is admitted iff some valid history has no relay; a nonempty remainder forces a relay in every implementation.','result',sg)
q(g,'A stopping world need never reach','no progress rule.','The relay inference contains no progress rule; a stopping world need never reach the exit.','status-or-limit',sg)
for ln,a_,b_,cl,k in [
 ('compulsion/formal/Transport.lean','theorem transport (c : E','x = if bit c w then B.step g x else x := by','Lean: given a Bank with fill/undo/tree hypotheses, edges clear or linked to g and back g linked to g, every word acts as g or identity by a bit. File present, not rerun.','result'),
 ('compulsion/formal/Price.lean','theorem twenty_four','24 ≤ p.length :=','Lean: under the Frame hypotheses, a word sending all duals to their negatives at rank 8 has length at least 24. Not rerun; no sorry seen.','result'),
 ('compulsion/formal/Ternary.lean','theorem four (x y : Trit)','if left then (flip y,x) else (y,flip x) := by','Lean: the four-offer pulse on the abstract trit table exchanges and negates one output. Not rerun.','result'),
 ('compulsion/formal/Radial.lean','/- These are consequences','Lean.','Lean radial file assumes the shell identities and derives the projector; it searches no matrix spectrum.','status-or-limit')]:
    q(ln,a_,b_,cl,k,S+'/compulsion/formal','Lean file')
q('compulsion/controls/ESilent.obl','v0 = turn(p0,p3)','v2 = turn(v1,v0)','Program file: native control runs literal turns on the eight; its judgments are prove force(one,1,okN,1). Not rerun.','status-or-limit',S+'/compulsion/controls','program file')
al='compulsion/peer/Algorithm.md'; sl=S+'/compulsion/peer/Algorithm (literal comparator ledger)'; d='Jan 1, 2027 (M section corrected Jan 2)'
def qa(a_,b_,cl,k): q(al,a_,b_,cl,k,sl,date=d)
qa('| J1 | **Native comparison sees only','the XOR of the four parent comparisons.','J1: native comparison sees only the parity of the four parent comparisons (Lean row and .obl cited).','result')
qa('| J2 | **The four parent comparisons','No three of them are enough.','J2: four parent comparisons are necessary and sufficient to certify the commute class; needs parent receipts.','result')
qa('| J4 | **The literal sign is a function','not of the state.','J4: the literal relative sign is a function of the issue record, not of the native state; two-contact register costs floor(L/2) products.','result')
qa('| J8 | **Source identity must be in the record.**','(opposite parent sign) is invisible to the endpoint and to a profile record.','J8: a substituted source with the same profile is invisible to endpoint and profile record; source identity must be recorded.','countermodel')
qa('**Inability (derived).**','the state after a word of contacts carries the grade permutation and nothing more (J3).','Inability result: under the listed native operations the state after contacts is the grade permutation only.','result')
qa('This is arithmetic on a record.','authenticate an occurrence.','The sign register replays issued contacts; it does not observe a present sign or authenticate an occurrence.','status-or-limit')
qa('So the existing primitives do not force a jointly observable relative sign.','relative sign.','Countermodel to closure: same native state, opposite literal sign, so existing primitives do not force a jointly observable relative sign.','forced')
qa('So the double-cover bit on the actual fixtures needs supplied premises','plus parent receipts.','On the actual fixtures the sign bit needs a supplied signed structure or complex phase plus parent receipts.','supplied')
qa('| M8 | **The literal layer is real','no-go for full density.**','M8: the literal contacts carry an antiunitary reality, a no-go for full density in SU.','result')
qa('So the gate set is universal for quantum computation in encoded form','as real-amplitude quantum computing is.','M10: with supplied two-sector controls and routing, closure is USp or SO and universal in encoded form for even mark numbers 2k>=4; induction step formal, by the ledger.','result')
qa('A quantum-advantage claim from these primitives therefore needs two supplied premises','(or an encoding that avoids it).','Ledger reading: advantage needs supplied coherent two-sector control and a non-real phase or an encoding avoiding it.','supplied')
qa('*Corrected Jan 2, 2027:* the Jan 1 version','and I withdraw it.','The ledger withdraws its own Jan 1 numerical note that a Lie algebra reached all 64 dimensions of u(8).','correction')
e='compulsion/peer/Ellis.md'; se=S+'/compulsion/peer/Ellis (run 92, who reads)'; de='Jan 2, 2027'
def qe(a_,b_,cl,k,sp='report of a study'): q(e,a_,b_,cl,k,se,sp,de)
qe('Agent-written, Jan 2, 2027. Ellis','Billy: "Force the reader".','The report quotes a typed message attributed to Billy.','typed-message')
qe('**Nobody reads how a thing was made.','another past knows better.**','Nobody reads how a finished thing was made; what looked like a reading is a meeting with a double that a past knowing more can tell apart.','result')
qe('- **If anything tells the two apart','tells it by itself. [Lean: `first_reader`]','If anything tells a double from its original, some start thing unknown to the past is behind it. By the report, Lean.','result')
qe('> **Theorem.** Take a past that knows four points or more.','[Lean: `shows_itself`]','In a start of links, a past knowing four or more points sees every outside link answer unlike all its links.','result')
qe('**So "something reads" comes off the list of supplied things.**','Both were on the list before.','"Something reads" is removed from the supplied list; it follows from no past knowing all the start and the start branching, both still supplied.','supplied')
qe('- **The minus.** The three photons need something more','by any comparison.','Open: nobody inside sees the plus or minus of a finished thing.','open')
qe("**So run 91 said it badly.**",'for no W reads [x, y] so.' if False else 'But no W reads [x, y] so.','Corrects Ellis run 91: no thing reads how [x,y] was made; only the word "reading" was wrong, and the trade of the branch for two readings is off.','correction')
o='compulsion/peer/Origin88.md'; so=S+'/compulsion/peer/Origin88 (handoff 87-88)'
q(o,'A conditional converse' if False else 'At a nonzero row only a chordless cycle','no obligation to realize it.','Conditional converse to 86: at a nonzero row only a chordless cycle with an adjacent hot pair has a unique indefinitely extendible first act; the pair-only law has no obligation to realize it.','forced',so)
q(o,'Price the actuator, the observer access','certifies an external act.','No clean return certifies an external act.','status-or-limit',so)
rc='releases/Receipt-c45a7298.md'
q(rc,'Checks included 27 Lean declarations','and 42 browser layouts.','Release receipt: 27 Lean declarations, 36 native programs, 476 reversed verdicts, both 491,520-state traversals, by the receipt. Not rerun.','status-or-limit',S+'/releases')
q(f,'Immediately this proves that carrying','over a fixed common grade realization.','Product lift and orthogonal lift are independent: neither recovers the other, over a fixed common grade realization.','result',sf)
open('scratch/lw/cards/LN-20.evidence.jsonl','w').write(''.join(json.dumps(r,ensure_ascii=False)+'\n' for r in recs))
print(len(recs))
for r in recs: print(r['id'][-3:],r['study'].split('/')[-1][:20],r['quote'][:60].replace('\n',' '),'|',len(r['quote']))
