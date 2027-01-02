import json
root='scratch/lw/files/4f1680ff0f0e77e70aa219abef0d41fea240a289/new/paper-frontier/'
R=[]
def q(f,line,start,end,kind,claim):
    L=open(root+f,encoding='utf-8').read().split('\n')
    t='\n'.join(L[line-1:])
    i=t.find(start); assert 0<=i<=len(L[line-1]),(f,line,start)
    j=t.find(end,i); assert j>=0,(f,line,end)
    sp='Lean file' if f.endswith('.lean') else 'program file' if f.endswith('.obl') else 'report of a study'
    R.append(dict(id='LN-04-%03d'%(len(R)+1),quote=t[i:j+len(end)],file='later/4f1680ff0f/new/paper-frontier/'+f,line=line,date='not stated in the file',speaker=sp,claim=claim,study=f.split('/')[0] if '/' in f else 'paper-frontier',kind=kind))
A='22/Access.md'
q(A,7,'* **Cases and equality.**','three different requirements.','definition','Setup: a signed binary extension with two cases e and e+r, target the sheet bit. Equality of projected grades, signed algebra elements and acquisition records are three different requirements.')
q(A,8,'Keep only comparison against $V$','All readings agree.','countermodel','If only comparison against the old space V is kept (with positive production, turns by bank actors and refusal tracking), the two cases give identical readings.')
q(A,8,'This quotient is a congruence','already supplies the missing distinction.','countermodel','The quotient is a congruence only for one resident and fixed in-bank actors; a second off-sheet resident or a signed phase sensor changes the contract.')
q(A,9,'**Repair.**','The two occupied cases prove necessity.','supplied','One binary comparison against the off-sheet axis e, at one new axis and one read, is necessary and sufficient to separate the two cases.')
q(A,9,'If $e$ is available only as a moving input','provide this extension.','open','With only a moving e and no off-sheet reference the obstruction survives; the report says no original encounter is proved to provide the extension.')
q(A,18,'**The maximum necessary word length','discarded repetition correction.','result','In the model of charged real turns, the coherent live sign space needs words of length exactly two; the old normalized trace signs are cancelled by the repetition correction (written proof, single-turn cocycle in Lean, not rerun).')
q(A,26,'At budget $b<m$','$2\\,\\mathrm{wt}(r)\\le b<m$.','result','With a supplied complex representation and ordinary channels, below the shortest word length m deterministic words have minimum half diamond distance 1/sqrt2 to the target; classical mixtures at least 1/2 (written proof).')
q(A,28,'The construction buys a random bit','fall outside it.','status-or-limit','The bound grants no physical clock or test resources; free gates, quantum control, postselection and nonuniform promises are outside it.')
q(A,49,'A frame visit is not a simultaneous measurement','common-source actuation.','status-or-limit','The frame-tour price counts reconfiguration only; no native or algebraic check establishes common-source actuation.')
E='22/Echo.md'
q(E,5,'Assume ordinary black-box calls','or access to its environment.','supplied','Echo model: ordinary black-box calls to a stable channel on the full nondegenerate extension, no controlled invocation, no environment access.')
q(E,12,'**One use is useless in the worst case.**','with equal weights is','countermodel','One use of the box cannot beat guessing in the worst case when both b and b+r are allowed.') if False else None
q(E,12,'**One use is useless in the worst case.**','even on an entangled input.','countermodel','One use is useless in the worst case: averaged over b and b+r the two channels coincide exactly, even with entanglement (written proof).')
q(E,12,'This is a mathematical hard distribution','derived physical probability.','status-or-limit','The equal-weight average is a proof device, not a derived physical probability.')
q(E,16,'Supply a self-adjoint Pauli involution','plus stability of the operation.','forced','Exactly two stable uses with a supplied off-sheet Pauli P give the sign bit with certainty; the price is preparation, read and stability of the operation.')
q(E,18,'If the calibration may be chosen anew','any retained laboratory state.','countermodel','If the hidden calibration may be redrawn adversarially each call, no finite number of adaptive ordinary calls suffices in the worst case.')
q(E,31,'Allow exactly two uses','$$P_{\\rm worst}=\\max(p,1-p).$$','result','With a supplied drift probability p independent of the case, the optimal worst-case success of two uses is max(p,1-p), even adaptively (written proof).')
q(E,35,'A deterministic F18 call','temporal correlation.','status-or-limit','A deterministic call or native certificate does not itself supply a channel, preparation or temporal correlation.')
S='22/Stock.md'
q(S,9,'Starting with units, allow storage','separate dispatch permission**.','supplied','A produced direction a+b (B(a,b)=1) may be used as one new turn only under a separate dispatch permission; production and invocation are charged separately.')
q(S,13,'For **any** set of allowed charged nonradical directions','up to order. Its directions commute.','result','For any allowed charged nonradical directions, implementing rr^t (r radical, Q(r)=1) takes at least seven turns, with equality exactly for the seven r+u over a three-space U on which Q vanishes; written proof with Lean for the moment and rank-two steps.')
q(S,29,'All 2,048 input masks give the right result.','Work optimality of the 37-node witness is open.','result','On Sparse A the seven-turn certificate uses 37 binary preparations at depth five, every deletion fails on half the inputs; five is the minimum depth, work optimality open (by the report).')
q(S,47,'These are algebraic gate counts.','reading all entries','status-or-limit','The counts are algebraic gate counts.')
q(S,47,'Parallel depth counts binary production','quadratic lower bound reappears.','status-or-limit','Depth excludes core search, label access, fanout, acquisition and moving an actor; expanding a derived turn into original words brings back the quadratic lower bound.')
P='22/Splice.md'
q(P,32,'**Unrestricted theorem.**','This proof only needs $C_{128}=169$.','result','The normalized Sparse A optimum lies in [149,169], so B(12) >= 149, with no tree assumption; computational proof resting on C_128=169.')
q(P,26,'Supplying arbitrary guards is justified','as physical probes.','status-or-limit','Arbitrary guards test one linear map; there is no operational right to use off-image columns as physical probes.')
q('22/Handoff.md',15,'A repeat bit is a computable history statistic.','retaining these distinctions.','status-or-limit','A repeat bit can be computed from history but is not automatically an accessible state variable.')
q('22/Handoff.md',29,'The required preparation and terminal read','remains open.','open','Access to the off-sheet involution from a positive encounter is not derived.')
q('22/README.md',33,'The exact channel bounds assume','no physical execution.','status-or-limit','The channel bounds assume the specified quantum access model; nothing was physically executed.')
C='23/Collision.md'
q(C,9,'For all seven the common perpendicular','on the simultaneous ordered frame.','forced','Seven readers on the simultaneous ordered frame force the frame by charge (rigidity of a linear isometry fixing the panel).')
q(C,10,'* On one charged case the same record','reader 1 differs. The native force verdict is free.','countermodel','The same seven readers on a single charged case leave 28 colliding pairs, e.g. 2 and 146; force is free.')
q(C,10,'Adding reader 1 recovers','every lift sign free.','forced','Reader 1 recovers the charged case; grade comparisons alone leave every lift sign free.')
q(C,12,'A force test over single columns','one common isometry.','definition','Change of target: a force test over single columns loses the constraint that one common isometry acts on all of them.')
q(C,16,'Thus the eight rotations','stipulated coherent controls.','supplied','The eight rotations generating the signed kernel are stipulated coherent controls.')
q(C,32,'There are 28 by transitivity','squared length four.','result','The wedges of roots over the 28 collision pairs of a singular s form an orthogonal basis of the determinant-twisted exterior square W (even-lattice proof, exhaustive check reported).')
q(C,49,'This proves absence without an irreducible-character table.','irreducible-character table.','result','No five grade factors contain the missing 28-dimensional representation W (written proof).')
q(C,66,'These probes need **no spectator system**','adaptive assistance.','result','Twelve calls (grade) and thirteen (signed) are reached without a spectator system beyond 48 or 52 queried qubits; exact costs even with adaptive assistance.')
F='23/Frontier.md'
q(F,5,'An unknown stable $g$','No controlled access to the unknown unitary or free inverse.','supplied','Model: unknown stable g in a finite group, forward calls only, clean ancillas, known gates and measurement, fixed maximum of calls, no postselection, no controlled access or free inverse.')
q(F,12,'**Simultaneous theorem.**','worst case. Uniform averaging here is a proof of the minimax bound. No source probability follows.','result','The exact upper frontier of full versus coset identification is attained by one parallel probe and measurement, for average or componentwise worst case; no source probability follows (written proof).')
q(F,38,'Scalar sign cannot be learned','by this access.','countermodel','The scalar sign cannot be learned by this access.')
q(F,64,'**Signed cost is $2b+1$.**','fewer calls cannot help.','result','For a real orthogonal error basis with the full sign kernel, signed cost is 2b+1 where b is the first tensor power of the grade permutation containing every irreducible.')
q(F,64,'A real orthogonal basis and the complete character kernel','their own reduction.','status-or-limit','The derivation needs a real orthogonal basis and the complete character kernel; quaternionic or incomplete banks need their own reduction.')
V='23/Price.md'
q(V,23,'The exact-grade endpoint gets only $255/256$ signed.','At thirteen both scores reach one.','result','On the original eight-port bank at twelve calls exact grades give signed success only 255/256; signed error can be 784/89181388800 at the cost of grade; thirteen calls give both exactly.')
q(V,29,'Thus any seven independent signed readings','costs thirteen.','result','Any seven independent sign readings with all grades cost exactly twelve; one preparation serving two later choices that together span eight costs thirteen.')
q(V,31,'For example the single Boolean question','can cost twelve.','countermodel','The single yes/no question whether b=0, asked with the grade, costs thirteen although seven linear bits cost twelve.')
q(V,45,'**Grade costs $m$ and signed costs','exactly at even $m$.','result','In the promised split shear family of dimension 2m (m>=2, full kernel), grade costs m calls and signed costs 2 floor(m/2)+1.')
q(V,51,'This sharpens the trivial free-basis construction','full orthogonal groups follows.','status-or-limit','The scaling bounds are upper bounds in general; no all-rank equality for the full orthogonal groups follows.')
q(V,57,'For the original eight the physical assumption','on arbitrary entangled inputs.','supplied','Physical assumption: stable forward access to one unknown four-qubit unitary channel on arbitrary entangled inputs.')
q(V,59,'No low-depth preparation','cannot learn it at any budget.','status-or-limit','No preparation, noise robustness, physical occurrence or causal bearer follows; redrawing the kernel erases the signs.')
T='23/Transport.md'
q(T,5,'For the normalized fixed-roster problem','Denser rosters and the exact second term in the general asymptotics remain open.','result','151 <= Sparse A <= 169, so B(12) >= 151, for the normalized fixed-roster problem; computational proof, exact optimum open.')
q(T,41,'Slide any missing three to the **second** gap.','perfect alternation is forced through the five.','forced','Exhaustive window tests plus gathering force perfect alternation in any shortest solution of price at most 149.')
q(T,49,'At 151 the inherited cap is 21.','would not settle that budget.','open','The method does not settle 151; a certified C_131>151 and a larger schedule exclusion are needed.')
H='23/Handoff.md'
q(H,9,'Restrict the target to one charged item','No physical identity, trigger or signer follows.','countermodel','On one charged item the seven rows fail; on the simultaneous frame the same panel is rigid; no physical identity, trigger or signer follows.')
q(H,17,'Neither step derives Hilbert space','from the fold.','status-or-limit','Neither step derives Hilbert space, an occurrence distribution, a historical source identifier or an installed channel from the fold.')
q('23/README.md',16,'No new physical primitive has been enacted.','publication-priority claim.','status-or-limit','No new physical primitive was enacted; gate operations, ancillas and measurement are permissions of the query theorem.')
q('23/README.md',22,'The group and quantum arguments are written proofs.','the query theorem.','status-or-limit','Lean does not certify the enumerators or the query theorem; group and quantum arguments are written proofs.')
q('22/Seven.lean',37,'theorem rankTwo','≠ (false,false,false,true) := by','result','Lean statement: in the rank-two model no word of legal directions takes the diagonal state to r alone (file present, not rerun).')
q('23/Joint.lean',66,'theorem exactGrade','a=0 := by omega','result','Lean statement: arithmetic only, perfect grade score forces zero weight on the deficient block (file present, not rerun).')
q('22/Spin.obl',59,'refute derive([a0','"free")','countermodel','Program: the eleven old comparisons do not derive the off-sheet axis read, and force on it is free.')
q('22/Spin.obl',61,'prove derive([a0','axisRead)','supplied','Program: with the axis read added to the record the axis read is derived.')
q('23/Frame.obl',134,'refute force(empty','),0)','countermodel','Program: reader p11 is not forced equal between the original frame and its turn by 22.')
q('23/Frame.obl',174,'prove force([t2','"free")','countermodel','Program: seven readers leave the reader-1 value free on the twin pair 2 and 146.')
with open('scratch/lw/cards/LN-04.evidence.jsonl','w',encoding='utf-8') as o:
    for r in R: o.write(json.dumps(r,ensure_ascii=False)+'\n')
for r in R: print(r['id'],r['file'].split('frontier/')[1],r['line'],r['quote'][:60].replace('\n',' '))
