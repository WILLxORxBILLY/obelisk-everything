import json
B='scratch/lw/files/3614ce96426a8a2e9baaaf0bd9dec5416ea8b47f/new/multiscale-learning/'
L='later/3614ce9642/new/multiscale-learning/'
S='new/multiscale-learning'
R=[]
def r(f,a,b,kind,claim):
    t=open(B+f,encoding='utf-8').read()
    i=t.index(a); j=t.index(b,i)+len(b)
    st=S+('/'+f.split('/')[0] if '/' in f else '')
    sp='Lean file' if f.endswith('.lean') else 'program file' if f.endswith('.obl') else 'report of a study'
    R.append(dict(id='LN-07-%03d'%(len(R)+1),quote=t[i:j],file=L+f,line=t.count('\n',0,i)+1,date='not stated in the file',speaker=sp,claim=claim,study=st,kind=kind))
T='THEOREM.md'
r(T,'**Result.** Under','price.','result','Study I headline: for six active triples the predictive state has 8, 32, 127 or 4,096 classes by addressing; the source calls this a conditional realization and formal memory price only.')
r(T,'**Interface theorem, general part.** Exact','inverse actions.','result','Exact reduced steps and reads on the image of C exist iff the view R is constant on C-fibres and C after each generator is constant on C-fibres (deterministic labelled steps; written proof).')
r(T,'Agreement of all **answers** alone','condition 2.','countermodel','Keeping all future answers needs only that C is finer than future equivalence; this does not make C itself updatable.')
r(T,'Use the supplied F8','used here.','supplied','The supplied boundary: F8 alternating comparison B and F18 updates; permissions, selection and occurrence are extra; no real scalar product, sampling law or geometry at this layer.')
r(T,'There are n separate instances.','to every member.','supplied','Study I assumes n separate instances, full preparation domain, and synchronous block commands.')
r(T,'An aggregate across distinct','is a choice.','supplied','The public boundary (one joint parity, no individual data) is realizable algebraically but admitting it is a choice.')
r(T,'**Claim.** At this scale','Yⱼ = XOR (hᵢ ⊕ tᵢ).','result','On the active orbit the exact future-answer quotient is the global parity p plus two parities X, Y per block (written proof).')
r(T,'Consequently two steps suffice','after AD.','result','Two further steps separate every pair of inequivalent records, and one step is not enough in the stated example.')
r(T,'This implements the comparison','recovered follows.','definition','The report calls this the comparison, collision, minimum repair, closure algorithm; it claims no recovery of chronology.')
r(T,'From E, 12,01,12','extra receipt.','countermodel','Two histories with identical ordered exits differ in whether the new profile was used, so chronology needs an extra receipt.')
r(T,'    N = 2·4ᵏ','.','result','Exact class count with u singleton blocks and w larger blocks (k blocks in all).')
r(T,'For w>0 the minimum fixed','anew.','result','With at least one block of size three or more the minimum binary state is exactly 2k+1 bits; narrower acquisition means recounting.')
r(T,'With w>0 at both scales, merging','before the merge.','result','Merging k blocks into l loses exactly 2(k−l) bits on the full domain; they cannot be rebuilt from the parent.')
r(T,'the optimal mean squared sign error, allowing a real predictor, is\n','different coarse','result','placeholder') if False else None
r(T,'**Sharp approximation price.**','1 − min(M,h)/h.','result','With uniform fine codes and uniform independent character probes, the best mean squared sign error with M extra labels is 1 − min(M,h)/h; the uniform weights are a choice.')
r(T,'A previously unknown full code','fixed word.','result','The unknown code is acquired by one read plus two reads per block, 3k block actions (open) or 6k (restored).')
r(T,'This proves the 6k bound.','terminal word.','status-or-limit','The 6k lower bound holds for fixed schedules and does not price adaptive restoration with a state-dependent last word.')
r(T,'**Analytic contract.** Move now','and units.','supplied','The geometric lift needs an added real chart, metric, complex amplitudes, calibrated instruments and units.')
r(T,'The binary symplectic form, Euclidean','primitive probability.','status-or-limit','Binary symplectic form, Euclidean perpendicularity and invisible directions are of different types; nothing here supplies a primitive probability.')
r(T,'This corrects the reversed','v3\'s scale note.','correction','The report corrects a reversed power in the displayed section 1 identity of the v3 scale-covariance note.')
r(T,'At the return cut the coarse','three coordinates exactly.','result','In the six-port fixture one extra binary label is necessary and sufficient to predict the sign for a fixed public bit u and two preparations.')
r(T,'A two-variable input table can','internal mechanism.','status-or-limit','A two-variable input table mimics the replies, so they identify no unique internal mechanism.')
r(T,'Set τ=(1+√5)/2','m,n integers, and window [0,1) on the second coordinate.','supplied','Section 8 chooses a golden-ratio model-set hierarchy of addresses; the report calls it only a candidate.')
r(T,'* At closure,','the unrestricted linear lower bound can fail.','result','Least linear repair: close the retained rows under all adjoint edge maps; it is necessary and sufficient on a full-dimensional convex domain and can fail on a restricted nonconvex one.')
r(T,'Both have the same trace,','motion 1/2.','countermodel','Two states with equal trace, diagonal, real coactivity and spatial density differ in motion, so those records do not fix the L3 quantity.')
r('SOURCE.md','T1 Clifford choice and T2','interface.','status-or-limit','The recorded v6 theorems are said not to select this carrier.')
r('SOURCE.md','**What this increment adds.**','superior learning is claimed.','status-or-limit','Study I claims no priority, physical realization, exclusive mechanism or better learning.')
r('Scale.lean','theorem distinguish (r s : Block)','r = s := by','result','Lean: equal parity m and equal three probe reads force equal blocks (file present, not rerun).')

F='02/LIFT.md'
r(F,'A command applies one letter','are premises.','supplied','Study II assumes masked synchronous commands, one visible joint bit, nondestructive paid reads and no side channels.')
r(F,'**Theorem.** The coarsest state','Z = Σ ch.','result','On all eight incidence patterns the coarsest future-predictive state is p plus three pair-product sums per address atom.')
r(F,'With at least two sites in every atom, all 3k+1','separately addressable.','result','With at least two sites per atom the 3k+1 bits are independent and are learned with 3k+1 reads and at most 10k commands, grades returned.')
r(F,'For independent disjoint block buttons','two lower bounds.','result','For disjoint blocks restoring costs exactly 8k (incidences) or 10k (ordered grades) even with feedback; bounds do not cover quotient-only restoring.')
r(F,'In the earlier active-only contract','active-count parity.','correction','The two-bit-per-block price of study I holds only in the active-only contract; in general there is a third hidden bit.')
r(F,'An explicit collision even','flips p under D.','countermodel','Two blocks with zero first moments of c, h, t still differ under D, so first moments are not enough.')
r(F,'Minimality follows','exactly 3(k−l) repair bits.','result','Arbitrary later splitting of l blocks into k atoms of two or more sites needs exactly 3(k−l) repair bits.')
r(F,'A quantitative Dec21 version','1−b(d)/(3k+1).','supplied','The loss number 1−b(d)/(3k+1) rests on a uniform accounting over codes and a chosen test panel.')
r('02/Lift.lean','theorem inject (x y : Cell)','x=y := by','result','Lean: the four reads of view are injective on the four-bit cell (file present, not rerun).')
O='02/OVERWRITE.md'
r(O,'**Finding.** With an exactly','receiving pair.','result','With a dark receiving pair, coupling 0.2 cannot overwrite an arbitrary old sign at any drive; a separate discrete certificate gives a reusable gate.')
r(O,'**Theorem.** Some finite drive','g>M.','result','In the ideal continuous control model with the first pair held dark, some finite drive overwrites every stale state iff g > M = 0.5627071537... (written proof).')
r(O,'This is an added full-field control','uncontrolled interior residue.','supplied','The discrete gate needs an added full-field clamp that knows the present mean.')
r(O,'**Actual read.**','xy · r > .007.','result','Certified mean response xy·r > .007 in the frozen discrete model at g=2, by Arb enclosures per the report.') if False else None
r(O,'This is a guarantee for a finite **mean response**.','nearly a coin toss.','status-or-limit','The .007 margin is a mean; one noisy tap at this separation is nearly a coin toss.')
r(O,'At tagged field return L2=η/256=0','next predicted responses.','countermodel','At field return all quiet lens readings agree while the four cases give opposite next responses.')
r(O,'Logical reversal returns','past analog coordinates.','status-or-limit','Logical reversal returns the code only, not dissipated fields, work or analog coordinates.')
r('02/HANDOFF.md','Neither proof addresses','engine erasure.','status-or-limit','The restoring bounds do not address a signed spin lift or engine erasure.')
r('02/SOURCE.md','The previous report\'s added triangular','retired here.','correction','The added triangular pulses of the first report are retired; new controls replace them.')

N='03/NATIVE.md'
r(N,'**Contract.** In the archived','or sampling law.','supplied','Study III native part uses the given comparison B and turn T, fixed circuits, right endpoint outside the radical; no geometry, clock or sampling law.')
r(N,'* If B(U,R)=1','across the planes.','result','The contact d=B(P,R) is moved to any fixed direction U with at most two turns; the silent case needs profile sums across planes.')
r(N,'Thus two turns are optimal','restricted promise on P.','result','Two turns are optimal in the stated profile grammar when dim V≥2 and U≠0, except where one turn suffices.')
r(N,'A reversible overwrite that also fixes','discard one answer.','result','Reversible overwrite that keeps the source needs at least two residual states; erasure without space would lose an answer.')
r(N,'A system interpreting the same grade','inferred from them.','countermodel','A model of the grade operations with a permanently silent external port satisfies all identities, so signal, enacted clock and measurement interface are not implied.')
Q='03/REPAIR.md'
r(Q,'**Theorem.** For every starting vector','open winning region.','result','In the quiet continuous law, every start with a unique winner converges to its aligned well iff g ≥ g_c = 1.341458706...; basins are then the winning regions.')
r(Q,'The winner calculation does not imply','residual fields.','status-or-limit','The winner theorem does not give observation of coordinates, nor cover finite Heun steps or residual fields.')
P='03/PORTS.md'
r(P,'This is a theorem for a specified','passive sampled tap.','supplied','The port study supplies a mathematical instrument with signed displacements, a two-stage step and a noisy sampled tap.')
r(P,'The control word, port shapes','profile identities.','supplied','Control word, port shapes, reference, timing and noise law are supplied; occurrence of a pulse or tap does not follow from profile identities.')
r(P,'* **Observe and reuse.**','within the contract.','result','From the stored well a fixed read returns to it for every tap result and reports the sign with conditional probability at least .71 (frozen real model, Arb checks per the report).')
r(P,'* **Learn.**','no hard deadline for the walk.','result','A walk with stops at ±10 gives error at most 0.000129224 per gate and at most 23.81 taps in expectation.')
r(P,'No nontrivial zero-error decision','countable.','result','With positive noise no nontrivial zero-error decision is possible with almost surely finite sampling.')
r(P,'so ++ and −−','the Boolean quotient.','countermodel','placeholder') if False else None
r(P,'In particular ++ and −− have','the Boolean quotient.','countermodel','The raw noisy instruments distinguish ++ from −− though both encode 0, so the Boolean quotient is not exact for the raw instrument.')
r('03/HANDOFF.md','Raw sign distributions can differ','noisy histories.','status-or-limit','The reliable bit interface is an error-bounded reduction, not an exact quotient of raw noisy histories.')
r('03/README.md','The proof is for the stated','benchmark is claimed.','status-or-limit','Study III says signal generation and observation port are assumptions beyond F18 and claims no device or learning benchmark.')
r('03/Exchange.lean','theorem restore {α β : Type}','(x,y) := by','result','Lean: the contact exchange is its own inverse on the slot model (file present, not rerun).')
r('Scale.obl','refute force(unit,1,r0,1)','1)','result','The program ends with a refutation judgment on a reversed value; the file has 95 prove lines and 1 refute (not run here).')
r(T,'**Overlapping address extension.**','singleton-atom commands are unavailable.','result','With overlapping command masks, the same quotient and count hold on the membership atoms, even without single-atom commands.')
r(T,'**A limit on L3.**','decisions.','countermodel','L3 is discontinuous at a degenerate energy, so a small propagation error alone cannot control all adaptive decisions.')
r('02/LIFT.md','| d | additional space','| ≥3 | V_d L, V_d R, V_d Z | 1+3r_d |','result','Exact rank of the reply space at each reduced depth d, in terms of ranks r_j of intersections of at most j masks.')
r(O,'Then success holds iff Q>Q*(g).','positive answer.','result','In the same model, for M<g≤0.8 success holds iff the drive cap Q exceeds an explicit Q*(g), even against adaptive controls.')
r('02/SOURCE.md','* Lift.lean checks','are written proofs.','status-or-limit','Study II Lean covers the finite cases and small lemmas; filtration, cost, control and error results are written proofs.')
open('scratch/lw/cards/LN-07.evidence.jsonl','w').write(''.join(json.dumps(x,ensure_ascii=False)+'\n' for x in R))
for x in R: print(x['id'],x['line'],x['quote'][:70].replace('\n',' '),'|',len(x['quote']))
