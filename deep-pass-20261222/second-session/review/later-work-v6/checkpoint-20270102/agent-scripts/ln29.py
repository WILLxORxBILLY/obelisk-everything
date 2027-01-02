import json
B='scratch/lw/files/'
A='3f2d344766a88c07b5568ca13008cf9a9458459b'; T='e30ad1e4532dcc3625d6ed24664d9848241fd1c5'
R='new/relational-origin/'; K='new/track-t/'
RS='report of a study'
out=[]; bad=[]
def q(c,path,start,end,kind,claim,speaker=RS):
    pre=R if c==A else K
    s=open(B+c+'/'+pre+path,encoding='utf-8').read()
    i=s.find(start)
    if i<0: bad.append(('start',path,start)); return
    j=s.find(end,i)
    if j<0: bad.append(('end',path,end)); return
    quote=s[i:j+len(end)]
    study=(pre+path).rsplit("/",1)[0] if path.startswith("exchange/") else pre.rstrip("/")
    out.append({"id":"LN-29-%03d"%(len(out)+1),"quote":quote,"file":"later/%s/%s%s"%(c[:10],pre,path),"line":s[:i].count('\n')+1,"date":"not stated in the file","speaker":speaker,"claim":claim,"study":study,"kind":kind})
# 87
q(A,'REPORT-87.md','**Under the one-dependency','per comparison table.','result','Origin 87: under the one-dependency assumptions of 86, unique selection of the next hit happens only in the chordless odd ring with two adjacent hot contacts; every other active state has two first hits that extend forever. Status: written proof.')
q(A,'REPORT-87.md','**Theorem.** The zero row has no move.','at most $3s$.','result','The pointwise theorem: with charged actors having only the all-ones relation, nondegenerate span, an outside mobile x and s>=3, the first viable hit is unique iff the actor graph is a simple cycle with exactly two adjacent marked vertices. Written proof; finite audit to seven actors.')
q(A,'REPORT-87.md','Nondegeneracy does real work.','outsider hot only on an adjacent pair of the first.','countermodel','Dropping nondegeneracy: with two independent charged triangles the pure ring survives inside a larger menu.')
q(A,'REPORT-87.md','Both laps now fail already','restores both directions.','countermodel','In the six-actor two-triangle model with only a combined relation, no infinite viable hit remains; one external reader restores both directions, by permission and a wider extension.')
q(A,'REPORT-87.md','**Actuation.** These are implications','physical issue of that word.','supplied','Progress is not forced: the results are about permissible continuation tests; occupied products, permission and physical issue are not supplied by the comparison graph.')
q(A,'REPORT-87.md','[Origin 85](REPORT-85.md) imposed','number of new contacts is supplied.','status-or-limit','Unlike Origin 85, report 87 imposes no obligation to use the last new pair and no bound on new contacts.')
q(A,'OVERLAP.md','A lap around a proper cycle','An exterior distinction can *remove* necessity from the next act.','result','A proper lap is recorded by the exterior, which makes both directions possible: a further outside distinction can remove the necessity of the next act.')
q(A,'OVERLAP.md','A guard evaluated at a consistent cut,','separate operational facts.','status-or-limit','Guard evaluation at a consistent cut, serial reading by an exclusive writer and a continuing actuator are three separate facts.')
# Fork / Overlap lean
q(A,'overlap/Fork.lean','-- A stable relation E','hot x = hot y := by','result','Lean statement: an equivalence relation stable under the turn that determines the bit read also determines the hot (neighbour) bit. Lean file present, not rerun.','Lean file')
# 89
q(A,'REPORT-89.md','**A single live comparison suffices','it forces their relative motion.','result','Origin 89: under its contract, one live comparison coordinates two separately changing residents and forces their relative motion.')
q(A,'REPORT-89.md','This is a conditional rigidity theorem.','that a write takes place.','forced','The order of productive writes is derived; that any write happens is not derived.')
q(A,'REPORT-89.md','1. Allow a finite nonempty product X','after the unsigned classification.','definition','The reuse test of 89: independent product of grades, local decisions from own comparisons plus one shared bit, exactly one side grants a hit, the map is a permutation using every actor, and joint signed return at first repeat.')
q(A,'REPORT-89.md','**Theorem.** Under 1–2, the granted side','even with arbitrary local logic and arbitrarily long proposed tours.','result','Rigidity theorem under tests 1-2: the granted side is the shared bit M or its complement globally, each local cycle has |A| steps, contact has a fixed cyclic form, and actors XOR to zero. Partly Lean (sensitivity, polarity).')
q(A,'REPORT-89.md','**Classification.** In every admissible block','the exterior components give charge one.','result','For a chordless odd ring of actors with two exterior residents, X uses stride t and Y stride -t; the converse holds when exterior components give charge one. Written proof.')
q(A,'REPORT-89.md','**The sign selects the grant.**','two role assignments.','forced','Signed joint return forces which polarity takes the positive comparison for a given directed role, but leaves two role assignments.')
q(A,'REPORT-89.md','* Stride three leaves two-subsets.','The following positive preparations establish attainability.','result','Under the eight-root E/U setup of section 4, stride three on the seven-ring survives (comparison zero exactly at d=±1, closures stay 120); the other strides and the clique are rejected in the surrounding lines.')
q(A,'REPORT-89.md','The use of the product as an actual seventh','never seven freely chosen signs.','supplied','The product used as a seventh actor is an extra supplied incidence; six independent actors cannot pass.')
q(A,'REPORT-89.md','At equal projected rows, the two current','cannot choose exactly one at this cut.','countermodel','At equal projected rows exchanging the residents preserves the whole comparison table, so no comparison-equivariant selector can choose exactly one: source or role identity is not forced.')
q(A,'REPORT-89.md','Two complementary fixed roles suffice,','This can be a wired difference.','supplied','Role assignment must be supplied: two fixed complementary roles suffice and a two-valued retained distinction is necessary.')
q(A,'REPORT-89.md','The empty trace and indefinitely stalled','identity of an equal-profile bearer is established by this theorem.','status-or-limit','89 does not establish activation, one-use delivery, the ninth working connection or bearer identity; empty and stalled traces satisfy the static laws.')
# 90
q(A,'REPORT-90.md','**Yes, with a precise test','never permitted while the poll ran.','countermodel','Origin 90: a depth-optimal decision valid for a frozen resident can authorize a move that was never permitted while the reads ran; seven-ring implementation.')
q(A,'REPORT-90.md','**Path criterion.** A decision tree','with the stated freeze property.','result','Path criterion: a retrying decision tree is a safe one-use authorization iff every positive constant input is accepted and no accepting transcript can be read along a path outside the granted set D. Written proof, Lean for the instance.')
q(A,'REPORT-90.md','Quiescent completeness is weaker','need never realize even one hit.','status-or-limit','Safety does not give progress: unbounded attempts at the disabled side, cancellation or a stopped world need never realize a hit.')
q(A,'REPORT-90.md','This is a paid local contract,','shared instruction position occur in it.','supplied','The interrupted-read result uses a supplied paid contract with owners, committed single reads and atomic replacement; no snapshot or shared instruction position.')
q(A,'REPORT-90.md','Thus its sign relative to that section','cannot be recovered from its comparisons.','countermodel','The relative sign of Y against a fixed signed section is determined by the full pair; a single expression\'s absolute sign cannot be recovered from its comparisons.')
q(A,'REPORT-90.md','In particular the cost is','with the matching decision lower bound checked separately.','result','placeholder')
q(A,'REPORT-90.md','For worst serial depth D with no direct joint probe,','\\lceil\\log_2 w\\rceil.$$','result','Bounds on the worst serial read depth on every odd ring of this kind, giving cost of order log(l+1)+l/w. Written proof.')
q(A,'REPORT-90.md','* At a fixed local row both outcomes','worst depth three for both owners at every row.','result','Cost: a single direct live comparison decides exactly; with raw actor reads only the worst depth is three, by exhaustive search on the seven-ring.')
q(A,'REPORT-90.md','**Exact finite algorithm.**','to the actual histories.','definition','The decision synthesis tracks still-possible passing states and still-possible no-grant histories: the fibre test applied to histories, not only single states.')
# 91
q(A,'REPORT-91.md','**At every cut of either original-root','None works when they are silent.','result','Origin 91: at every cut of either E or U execution exactly one ten-case geometry is common to the two return maps when the residents are other, none when they are silent.')
q(A,'REPORT-91.md','The test can be evaluated from the present grades.','does not experimentally certify that they were executed.','status-or-limit','The geometric equivalence is computed from present grades; the return maps are potential returns and it does not certify that they were executed.')
q(A,'REPORT-91.md','Relative geometry has been recovered','remain independent obligations.','open','Boundary of 91: general chart selection from bare otherness is unproved; role-exchange symmetry remains; access, role retention, one-use authorization and actual continuation are separate obligations.')
q(A,'REPORT-91.md','* Concordance rejects the second model','exactly the same equivalence as the integer labels.','correction','A peer program (Concordance.obl) is rejected by the pinned original Rust interpreter at line 117; it passes only after a bridge splits its models and re-encodes the target. Checked by a run reported in the study.')
q(A,'REPORT-91.md','This accounts for all 4,687 obligations.','native source or dependency was modified.','correction','Of 4,687 peer obligations only 3,364 run in their original unsplit files.')
q(A,'INTERLOCK.md','**The bit that grants the next hit','the fact of a physical act open.','result','Summary of 89-91: the granting bit is the test for a common ten-case geometry of the return words; role assignment and physical act stay open.')
q(A,'INTERLOCK.md','The general odd-ring, group and resource arguments','not claimed fully formalized.','status-or-limit','Lean covers only some finite parts; the general odd-ring, group and resource arguments are written mathematics.')
q(A,'HANDOFF-91.md','The foreign acquisition theorem takes','even with the common chart in hand.','open','The acquisition theorem pays for a current remote comparison, one-use grant and atomic replacement; the minimal remaining obstruction is a role-exchange fixed point.')
q(A,'interlock/Service.lean','theorem safe :','poll false i j k = false := by','result','Lean statement: the repaired tree never passes when three successive reads lie on an allowed ungranted path. Lean file present, not rerun.','Lean file')
q(A,'interlock/Pair.lean','theorem unique_step',"(i k : I) (same : a i = a k) : i = k := by",'result','Lean statement of displacement uniqueness under step, diagonal, separation, transitivity and no-complement hypotheses. Lean file present, not rerun.','Lean file')
q(A,'interlock/InterruptedE.obl','prove force(frozen,1,other(want,old),0)','prove force(safe,1,want,1)','countermodel','Program judgments: the old rule agrees with the wanted answer on the stationary cases, but over all listed histories the wanted answer is free where the old rule passes, while the repaired rule forces it on both values. As written; not rerun.','program file')
# Track T
q(T,'README.md','**Strictly ascending rings and arithmetic mean faces do not force pooled observability.**','does not settle the standard arithmetic grid.','countermodel','Track T at g=0: strictly ascending rings with mean faces need not be observable from the pooled reading; first counterexample at three rings; the standard arithmetic grid is not settled.')
q(T,'README.md','**Open boundary.**','all rational strictly increasing rings.','open','Open: all-n joint and late-rung claims for the grid r_i=2i+1, the exceptional strengths beyond n=2, physical realization, and joint observability for all rational increasing rings.')
q(T,'COUNTEREXAMPLE.md','**Theorem (real weights, g = 0).**','The very last predicted increment, one, never occurs.','result','For n=3..6 there are certified real ring profiles whose two sheets have exactly one jointly invisible dimension. Computer-assisted proof by the report.')
q(T,'COUNTEREXAMPLE.md','These examples refute the proposed universal lemma','all rational rings.','correction','The examples refute the universal lemma proposed in the v6 OPEN file section T; they do not decide the grid, affine family or rational rings.')
q(T,'COUNTEREXAMPLE.md','One more scalar channel nonzero on this line','a bit does not suffice.','result','Repair: one more scalar channel nonzero on the blind line is necessary and sufficient; one bit suffices only for two alternatives.')
q(T,'LOCAL.md','**Theorem.** For each certified counterexample','on a sufficiently small ball with','result','Near each certified counterexample a punctured ball is fully observable and the weakest singular value vanishes linearly; local, mean faces, g=0.')
q(T,'LOCAL.md','Thus algebraic recovery on rational data','even at this fixed size.','status-or-limit','Exact recoverability on rational data has no uniform noise floor even at fixed size (n=3 neighbour with inverse gain above 10^23).')
q(T,'TRANSPORT.md','**Theorem.** If r_i=c(i+α)','all nonflat affine tapers.','result','For affine tapers r_i=c(i+alpha) with mean faces, the stacked rank is n+k(n-1) for k<=floor(n/2), at g=0. Written proof.')
q(T,'TRANSPORT.md','This is an all-size necessary and sufficient test,','nonvanishing on the unit grid at every n.','status-or-limit','The joint test is all-size necessary and sufficient but does not prove nonvanishing on the unit grid at every n.')
q(T,'STABILITY.md','Use a known linear generator','No stochastic noise assumption is needed.','supplied','The noise results use a known generator, positive volumes and a chosen state norm and sensor norm, stated as additional measurement conventions.')
q(T,'exchange/FIXED.md','1. There are at most D=','any countable collection of hosts.','result','Theorem 1: for every n>=2 and strictly ascending rings with mean faces, at most D exchange strengths g are noninjective; at all others one trace determines the whole initial state. Written proof.')
q(T,'exchange/FIXED.md','This is generic in the **one physical model parameter**','for the passive record.','status-or-limit','The genericity is not a claim at g=0, g=1 or every rational g on the grid, nor a bound on passive saturation time.')
q(T,'exchange/CYCLES.md','2. **For rational rings and rational strengths','derivative measurement, internal meter or reset occurs in this prescription.','result','Theorem 5: for rational rings and strengths an explicit rational two-strength periodic schedule gives exact recovery from cycle-end readings within J=n^2-n+2 cycles.')
q(T,'exchange/CYCLES.md','This result is about exact records.','resolution or tolerance guarantee.','status-or-limit','The periodic schedule is exact-arithmetic only, with no resolution or tolerance guarantee.')
q(T,'exchange/CONTROL.md','This is a linear inverse on amounts','**a larger controlled record**.','result','Theorem 2: with nonincreasing positive increments, a list of mixed-derivative words of length at most n+2 inverts the state, but it is a larger controlled record built from several histories.')
q(T,'exchange/CONTROL.md','This proves constancy on i+j≥n−1 as well.','exceptional g.','result','Theorem 3: on every increasing profile, n successive tests of equal partner density alone leave exactly the one-dimensional stationary constant family.')
q(T,'exchange/PERSISTENCE.md','Let x=r₁/r₀>1','Everywhere else it follows 2,3,4,5,6.','result','At two rings the pooled record fails for exactly one nonnegative exchange strength per ratio, strictly between 0 and 1: adding exchange can create a blind direction.')
q(T,'exchange/README.md','The added generator B=L(1)−L(0)','difference equals (h−g)RAB.','result','A change of exchange strength does not show in a pooled snapshot or first derivative of the same state; it first shows in the second derivative.')
q(T,'exchange/README.md','The language layer acts on attained comparisons.','and sign discrimination.','supplied','In the native comparison the arena, initial alternatives, switch, reference subtraction and sign discrimination are all supplied.')
q(T,'exchange/README.md','Exact root preparation, reference subtraction,','outside the interpreter.','status-or-limit','Preparation, subtraction, timing, thresholds and actuation are outside the interpreter run.')
q(T,'LEDGER.md','No real distance, Hilbert norm,','follows by just naming an other.','supplied','Naming an other yields no distance, norm, probability, host, generator, meter or firing clock.')
q(T,'HANDOFF.md','For equivalence of distinctions alone','on the attained image.','result','Transport lemma: to carry only the distinctions to another apparatus it is necessary and sufficient that the two stacked kernels on the attained family agree.')
q(T,'exchange/switch.obl','refute covers([value,slope],leftbit)','prove covers([value,slope,release],rightbit)','result','Program judgments: value and slope alone do not cover the three bits; adding the release read covers all three. As written; receipt reported, not rerun.','program file')
out=[r for r in out if r['claim']!='placeholder']
for n,r in enumerate(out,1): r['id']="LN-29-%03d"%n
with open('scratch/lw/cards/LN-29.evidence.jsonl','w',encoding='utf-8') as f:
    for r in out: f.write(json.dumps(r,ensure_ascii=False)+'\n')
print(len(out),bad)
for r in out: print(r['id'],r['file'].split('/')[-1],r['line'],r['quote'][:60].replace('\n',' '),'||',len(r['quote']))
