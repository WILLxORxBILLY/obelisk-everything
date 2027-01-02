import json
B='scratch/lw/files/3a7368773fa88c4d68522d612aef1dadeffc95f2/new/master-unification/reference/'
L='later/3a7368773f/new/master-unification/reference/'
S='new/master-unification/reference'
# (file, start, end, kind, claim, study-sub)
R=[
('README.md','An invariant comparison of four','is assumed.','result','Headline result (by the report): comparing four encoded preparations can show a distinction that arbitrarily many bare outputs cannot, given access before decoding and repeated preparations in a stable terminal convention. No preparation from a bare record is assumed.'),
('README.md','The source, timing and admissible comparisons cannot be inferred','from these laws.','status-or-limit','The source, the timing and the admissible comparisons are not given by these laws; they stay supplied.'),
('README.md','The external finite search selects','amplitude simulator.','status-or-limit','The case selection is done by an external search and signed lifts and likelihoods are computed in Python; the .obl language did not simulate amplitudes.'),
('README.md','The original dictionary, F1','remain controlling.','definition','The report leaves the original definitions (F1-F22, D1-D7, algorithm section 4.1) in force; it does not change them.'),
('README.md','This is a conditional circuit and observation construction.','common clock was observed.','status-or-limit','By its own account the work is a conditional construction; no endogenous trigger, physical field or common clock was observed.'),
('DYNAMISM.md','Applying the same R_{π/4}','if tied.','countermodel','For the encoded pair, a common quarter-of-pi turn swaps the two squared means, so even the complete invariant pooled record at every order leaves two possibilities for x=u^2 (one if tied). Model: Core XI encoded real pure states.'),
('DYNAMISM.md','One extra oriented comparison bit','separate matter.','forced','After exact recovery of the unordered pair, exactly one extra oriented bit is needed and enough to know which square belongs to the generator.'),
('DYNAMISM.md','**Theorem.** The same uncalibrated invariant pair reader','continuation is available.','result','Theorem (written proof): with an actual nondegenerate continuation (fresh and advanced preparations under the same terminal phases, diagonal-only tensor, w=v implies v=0) three layouts determine x with no calibrated plane or stop angle, and the marker returns.'),
('DYNAMISM.md','A genuinely enacted full period','both create this collision.','countermodel','With a stopped case added, a real full period and no step at all give the same record; native cases 56 and 61 agree on the record but demand opposite answers (finite bank, by the interpreter per the report).'),
('DYNAMISM.md','A single calibrated two-level resource','real weight-two plane there.','supplied','If no continuation is available, one calibrated real weight-two plane at one terminal is enough instead; it is a supplied consumable reference.'),
('DYNAMISM.md','The actual extra input is now exposed.','will happen.','open','Either the source offers a conserving distinguishing continuation with independent reset and aligned acquisition, or the read must break the interchange otherwise; no state law there proves either will happen.'),
('DYNAMISM.md','G=(1−c)T,      c=1−G/T,','when G>0.','result','Intervention theorem formulas: with an added native quarter h on both members of the second comparison and an advance with common unknown multiplier c, the measured gain G=2T-R-R\' equals (1-c)T, and for G>0 the ordered squares are recovered.'),
('DYNAMISM.md','For T=0 both squares vanish.','symmetries.','countermodel','With T>0 and G=0 the response cannot be told from identity, and unlimited invariant tests cannot separate swapped unequal squares; the method then abstains.'),
('DYNAMISM.md','It detects a nontrivial response under that model','independently witnessed Hamiltonian.','status-or-limit','The recovery detects a response only under the declared model; it does not witness the generator independently.'),
('DYNAMISM.md','Importantly, adding the','each is allowed.','countermodel','On the finite bank one added stopped axis leaves the intervention test sufficient; both stopped axes break it (rows 61, 62). Two allowed continuations are not interchangeable.'),
('DYNAMISM.md','The actuator must be available before the advance','does not install it.','supplied','The actuator and a stable sign convention are supplied; a bare trace of a possible turn does not install them.'),
('TOKEN.md','A covariant instrument on copies and reference','are independent of θ.','result','No-go (written finite-dimensional proof): with bare outputs, any finite number of copies and any finite-dimensional reference that must return the same marginal at every phase, outcome probabilities cannot depend on the phase.'),
('TOKEN.md','A fixed finite group, approximate return','separate argument.','status-or-limit','The no-go does not cover finite groups, approximate return or unbounded systems.'),
('TOKEN.md','One expendable real two-plane carrying angle 4θ','arbitrary invariant joint effects.','result','If the reference may be consumed, one real two-plane at angle 4 theta with four bare data copies attains the minimum for the quartic expectation.'),
('TOKEN.md','The retained resource is the relation','before decoding.','supplied','The paired reader escapes the no-go because it relies on a supplied relation: independent joint preparations under a common local phase convention plus access before decoding.'),
('READER.md','The admission rule for a common new actor','actual parents retained in [plan](data/plan.json).','definition','The read menu is built by admitting only actors enacted in both E and U tables on available charged actors, keeping actual parents (a record of source).'),
('READER.md','This is an assumption in U.','eligibility to continue need evidence.','supplied','The protected block D=K^2 is assumed in U; even in E its physical implementation and eligibility to continue need evidence.'),
('READER.md','**Fixed linear menu lower bound.**','one ternary observable.','result','Lower bound for the fixed linear reader menu: without SWAP two labels agree but demand opposite signs, and fewer than seven linear rows also fail; seven plus one is exact for this menu.'),
('READER.md','These are ceilings for serial issue','follows from them.','status-or-limit','Costs are ceilings; no fresh input, coincidence detector, restart or compulsory next act follows from them.'),
('POOLING.md','**Theorem.** There is a finite real circuit','apart from its answer registers.','result','Theorem (written construction): for the sharp pair there is a finite real circuit with an inconclusive outcome, no wrong conclusive answer and coherent storage returned; it attains optimal unambiguous success and the four-copy gap.'),
('POOLING.md','The shared Q and communication across groups','even when s=n.','supplied','The shared marker Q and communication across phase groups are charged assumptions.'),
('distance/POOL.md','**Theorem.** Write Δ=α−α′.','three preparations Dₘ=0.','result','Theorem: with m encoded preparations, grouped terminals each with an unknown common phase, and arbitrary invariant joint effects, three or fewer preparations give zero gap; four is the first nonzero threshold when Delta is not a multiple of pi/2.'),
('distance/POOL.md','**Sharp pooling threshold.**','as n grows,','result','Asymptotic copy threshold statement: for fixed Delta outside (pi/2)Z and target gap p, the pooled copy count is stated uniformly over phase-group partitions as terminals grow (formula follows).'),
('distance/POOL.md','The copy bound is an information theorem.','physical source repetitions.','status-or-limit','The copy bound is information-only: no time scale, circuit, phase alignment from a record, or physical source repetition follows.'),
('distance/DISTANCE.md','**Theorem.** The one-copy visible distance is zero','in the full read contract.','result','Theorem: under phase-invariant reads of one encoded preparation, exactly 1,080 complex lines per chart look separable; every flat ray is at distance 7/12 versus 5/8 with all effects.'),
('distance/DISTANCE.md','The entire curve is invisible in contract 2.','same complex line.','result','The full separable distance on a projected stabilizer line, (|cos a|+|sin a|-1)/(2 sqrt 2), is entirely invisible to one-copy invariant reads; the sharp witnesses differ by a priced amount.'),
('distance/README.md','These tests concern classical labels','coherent measurement.','status-or-limit','The .obl tests of the collision law act on classical labels only; they do not synthesize amplitudes or the coherent measurement.'),
('intake/COST.md','**Theorem.** Write c≥s','ln 2.','result','Theorem: for any fully separable input, the two corrected December prices on the two anticommuting grades sum to at most ln 2.'),
('intake/COST.md','On the phase family the excess above ln 2','near a stabilizer.','result','On the phase family the excess over ln 2 is at least s/60, so the two-setting test is violated at every nonstabilizer angle for every odd n at least 3.'),
('intake/COST.md','In contrast, even the optimal upper-threshold test','both individual prices.','countermodel','Testing only the sum of the two Wyner common informations misses open neighbourhoods of the axial points; the individual prices (with the added deficit) are needed.'),
('intake/COST.md','**Operational boundary.**','universal separability certificate.','status-or-limit','Two native settings suffice under exact means; one setting alone cannot certify separability for unrestricted competitors.'),
('intake/README.md','None of those three arguments by itself','J₃ phase orbit.','correction','Limits three earlier results (a radical-result restriction, Core VIII minimum multiplicity, Core IX conditional action): none alone installs a read that changes along the phase orbit.'),
('intake/README.md','With only one correct marginal law at a time','common cut.','countermodel','Cited from peer work: with one correct marginal law at a time a common error can survive repeats, and sequentially acquired values may not describe a common cut.'),
('intake/README.md','This is no assertion of having rerun','audited all earlier records.','status-or-limit','The checkpoint did not rerun all peer experiments or audit all earlier records.'),
('odd/README.md','The minimum trace distance to the set of states','on k registers),','result','Partition theorem (written proof): for odd n and a fixed blocking with k odd-sized blocks, the distance of the Core XI state to block-separable states equals the fully-separable distance of the k-register state.'),
('odd/README.md','Consequently every Ωₙ is separable','exactly two.','result','Every such state is separable across every bipartition; for nonstabilizer targets entanglement depth is exactly two.'),
('odd/README.md','In particular **not measuring the last sign','addressed by Core XI**.','forced','Seven commuting sign reads fix only the unordered pair {b,b+3}; dropping the eighth sign destroys the hot distinction. Eight binary observations are necessary for 256 labels.'),
('odd/README.md','An unobserved classical Bell sector','does not follow from the mixed state alone.','supplied','The sign matters only under a stronger coherent code; that purification convention is a choice and does not follow from the mixed state.'),
('odd/README.md','Search all 40,320 chronological orders','below four.','result','The correction sign depends on the chronological order of the correction words; an exhaustive search over 40,320 orders finds no maximum polar rank below four (by the report).'),
('odd/README.md','In each table **128 signs are wrong','none afterward**.','result','Finite check (PhaseE, PhaseU, by the report): 128 of 256 signs are wrong before correction and none after, given ideal controls.'),
('odd/README.md','Reversible routing with arbitrary access','single-label path.','status-or-limit','A shortest single-label path does not give reversible routing with arbitrary access.'),
('odd/README.md','They do not instantiate preparation','guaranteed issuance.','status-or-limit','The tests do not provide physical preparation, phase gates, an external time source or guaranteed issuance.'),
('odd/PHASE.md','We count','','correction','x'),
('RETURN.md','**Theorem.** On one Ω₂ₘ₊₁','half of a maximally entangled input, is','result','Theorem: with helpers split into phase groups, at most M classical messages and stated cut conditions, the exact best recovery fidelity is given by a formula in the product of group balance factors c.'),
('RETURN.md','One singleton phase group suffices','entire gain.','result','A single phase group of one helper removes the whole gain above the coset value.'),
('RETURN.md','An initial source independently rephased','remain distinct targets.','countermodel','A source rephased independently at each preparation cannot use the cancellation to see the hidden quartic.'),
('RETURN.md','We count the partition statement as overlap.','miss the phase ceiling.','correction','Says of Core XII: the partition law is independently shared work, and its unrestricted program argument alone would miss the phase ceiling.'),
('RETURN.md','A quantum message carrying an oriented reference','neutral-output assumption.','status-or-limit','The quantum-message extension (M replaced by MQ) needs a neutral program output; a message carrying an oriented reference is outside it.'),
('odd/PHASE.md','The phase menus require each effect','one unknown laboratory orientation.','definition','Each phase menu is a distinct contract: invariance of effects under independent phases per helper differs from one unknown shared orientation.'),
('odd/PHASE.md','These figures price an invariant read.','surviving quotient.','status-or-limit','The Bell decoder cannot be justified by saying the missing comparison was inferred from the surviving quotient.'),
('Guard.lean','theorem noMatch','q (dec (obs y)) = q y' if False else '∀ y, dec (obs y) = q y','result','Lean statement: if the observation does not change under f and the answer differs at some x, no decoder from observations gives the answer (the recovery test). Lean file present, not rerun.'),
('Guard.lean','theorem stoppedCollision','f (x+y) (x+c*y) (x+c*c*y) = x','countermodel','Lean statement: no function of the three layout values recovers x when 0<=c<=1 and x+y=1 is allowed (stopped case c=1). Lean file present, not rerun.'),
('data/StopAllowed.obl','refute covers([m0,m1,m2],want)','refute covers([m0,m1,m2],want)','countermodel','Program judgment: with the stopped case admitted (case 62) even all three reads do not cover the wanted answer.'),
('data/ProbeStep.obl','prove covers([m0,m1,m2],want)','prove covers([m0,m1,m2],want)','result','Program judgment (case 61): all three reads of the intervention test cover the answer; each pair is refuted just above.'),
('distance/POOL.md','For Δ=π/4 (the two sharp witnesses)','one phase gives 27/512.','result','Exact best four-copy gaps for the two sharp witnesses at three terminals: 3/256 with independent terminal phases, 27/512 with one common phase.'),
('distance/POOL.md','m_p = (s/2)','O_{p,Δ}(s).','result','The threshold formula belonging to the sharp pooling statement: m_p=(s/2)(L+log2 L)+O(s), L=log2(sG), G the geometric mean group size.'),
('RETURN.md','c = Π_g binom','F = [min(M,128) + 2c min(64,max(0,M−128))]/256.','result','Formula of the recovery theorem: c is the product over phase groups of binom(d,d/2)/2^d (zero for odd d), and F is the best entanglement fidelity with M messages.'),
]
out=[]
n=0
for f,s,e,kind,claim in R:
    if claim=='x': continue
    t=open(B+f,encoding='utf-8').read()
    i=t.index(s)
    if f=='data/StopAllowed.obl' or f=='data/ProbeStep.obl': i=t.index('\n'+s)+1
    j=t.index(e,i)+len(e)
    q=t[i:j]
    n+=1
    sp='Lean file' if f.endswith('.lean') else 'program file' if f.endswith('.obl') else 'report of a study'
    sub=f.split('/')[0] if '/' in f else ''
    study=S+('/'+sub if sub and sub!='data' else '')
    out.append(dict(id=f'LN-19-{n:03d}',quote=q,file=L+f,line=t[:i].count('\n')+1,date='not stated in the file',speaker=sp,claim=claim,study=study,kind=kind))
    print(n,f,len(q),q[:90].replace('\n',' '),'|',q[-50:].replace('\n',' '))
with open('scratch/lw/cards/LN-19.evidence.jsonl','w') as w:
    for o in out: w.write(json.dumps(o,ensure_ascii=False)+'\n')
