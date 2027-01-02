import json
root="scratch/lw/files/1830705d4744e6a6be0de05eafbbc271aa5d052e/"
base="new/joint-acquisition-frontier/"
cc="core-concordance-v1/"
F={'PRI':base+"CORE-CONCORDANCE-PRIORITY-20270102.md",'ROU':base+"FULL-RESEARCH-ROUTING-20270102-0204.md",
'REL':base+"RELATIVE-FRAME-AND-HIDDEN-SECTION-20270102.md",'WHO':base+"WHOLE-PROGRAM-ASSESSMENT-20270102-0256.md",
'BOA':base+cc+"BOARD-SYNTHESIS-20270102-1110.md",'CONE':base+cc+"CONE-QUATERNION-CORRESPONDENCE.md",
'COMP':base+cc+"CORE-COMPOSITION-HANDOFF-20270102.md",'CONT':base+cc+"CORE-CONCORDANCE-CONTINUATION-20270102.md",
'CH':base+cc+"CORE-CONE-HANDOFF-20270102.md",'COBL':base+cc+"ConeCorrespondence.obl",
'HOPF':base+cc+"HOPF-CONE-AND-MEASURE.md",'L23':base+cc+"L2-L3-STATE-LAW-AND-NATIVE-INTERFACE.md",
'LOC':base+cc+"LOCALITY-DYNAMISM-AND-MASK-PRESERVATION.md",'MAT':base+cc+"MATCHING-CONTINUUM-THEOREM.md",
'MOV':base+cc+"MOVING-ATLAS-THEOREM.md",'MOBL':base+cc+"MatchingContinuum.obl",
'MID':base+cc+"NATIVE-MIDPOINT-AND-QUATERNIONIC-REFERENCE.md",'PHA':base+cc+"NATIVE-PHASE-CONTROL.md"}
D={'PRI':"2027-01-02 03:30 UTC",'ROU':"2027-01-02",'REL':"2027-01-02 03:10 UTC",'WHO':"2027-01-02 02:56 UTC",'BOA':"2027-01-02 11:10 UTC",'COMP':"2027-01-02",'MOV':"2027-01-02 03:45 UTC",'LOC':"2027-01-02",'L23':"2027-01-02",'MID':"2027-01-02 11:54 UTC"}
R=[]
def r(k,start,end,claim,kind,speaker=None):
    p=root+F[k]; t=open(p,encoding='utf-8').read()
    i=t.find(start); assert i>=0,(k,start)
    j=t.find(end,i); assert j>=0,(k,end)
    q=t[i:j+len(end)]
    sp=speaker or ("program file" if k.endswith('OBL') else "report of a study")
    R.append(dict(id="LN-24-%03d"%(len(R)+1),quote=q,file="later/1830705d47/"+F[k],line=t[:i].count('\n')+1,date=D.get(k,"not stated in the file"),speaker=sp,claim=claim,study=F[k].rsplit('/',1)[0],kind=kind))

# PRIORITY / ROUTING
r('PRI',"Use the algorithm as the method:","what equality and cost.".replace("what equality and cost.","compile."),"A routing note says to use the algorithm as the method: formulate X,S,T,A,C, then covers/force, collision, minimal repair, build, and repeat after composition.","definition")
r('PRI',"No new primitive words or silently installed","A countermodel is a durable result, not a reason to substitute a new goal.","The note forbids silently installing constants, model, selector, probability, geometry, source identity or time scale.","status-or-limit")
r('PRI',"The starting target B and selection of the witness were deliberate","or the nonuniqueness law.","The ten-case witness construction has its target B and witness selection supplied; finding the observation that selects them is open.","supplied")
r('ROU',"112 production-derived independent tests suffice and are necessary","(27 errors uniquely correctable).","Routing addendum: 112 production-derived tests are necessary and sufficient to force all 1120 quaternion triples for arbitrary charged-grade bit tables; status by a linked proof not in this share.","result")
# RELATIVE
r('REL',"**Exact criterion:** the complete panel","a one-dimensional singular line.","For a binary quadratic space with known fixed shape, calibrated readers identify every orthogonal frame iff the unread complement W is zero or a singular line. Written proof.","result")
r('REL',"**Two positive productions suffice","globally minimum scalar/adaptive query cost.","On the original eight, seven readers including two produced ones (masks 3 and 11) fix every oriented frame of the fixed shape with 56 binary comparisons; not claimed a global minimum.","result")
r('REL',"Consequently after fixing grade orientation","necessary and sufficient.","After the grade frame is fixed, grade-only reads leave 256 signed alternatives; with signed images of seven readers, one more calibrated signed bit is needed.","result")
r('REL',"This gives a rigorous lower bound and repair","completely and correctly calibrated grade/sign frame.","The calibration does not show that a reader is attached to the historical bearer or that a contact occurred.","status-or-limit")
r('REL',"Put N=2^n, n even and at least four.","d_C = 2^(n−1) − 2^(n/2−1).","In Finster's abstract section model (n even, at least 4), exactly 2^(n+2) of 2^N hidden lift assignments do not saturate.","result")
r('REL',"The minimal number of binary linear interrogations","    N−n−2.","Deciding nonsaturation needs exactly N−n−2 binary linear queries of the hidden copy table, even adaptively.","result")
r('REL',"For n≥6 these are checks of abstract quadratic model","not larger native hardware proofs.","Only n=4 is the native bank; larger n checks are of the abstract model.","status-or-limit")
r('REL',"No proof that bare F1–F3 uniquely select q","are really the same source.","Neither uniqueness of q from bare F1-F3, nor physical access to parity rows, nor source identity of external probes is proved.","supplied")
# WHOLE
r('WHO',"The strongest organizing principle is","are different equivalences.","The assessment names continuation-stable distinction with paid, jointly compatible realization as organizing principle; present information, future answers, signed reversal and histories are different equivalences.","definition")
r('WHO',"The original P/NP orthogonality is an equivalence","not time complexity.","The P/NP orthogonality is an equivalence, not a separation; the critical exponential is about distinguishability, not time.","status-or-limit")
r('WHO',"The fundamental missing link is not another clever controller","under its actual paid operation schedule.","The assessment names source-continuous occurrence and compositionality as the missing link.","open")
r('WHO',"It remains logically possible that bare primitives alone","source identity.","It remains possible that bare primitives cannot force actual liveness or coherent source identity.","open")
r('WHO',"If h,h' have identical profile","no decoder on the profile can recover that claim.","Two histories with the same complete admitted future answer profile cannot be told apart by any decoder on that profile.","countermodel")
# BOARD
r('BOA',"The first-principles story is now: force distinguishes","not its definition;","Board synthesis: force distinguishes admissible case supports; preservation is a consequence of Force, not its definition.","definition")
r('BOA',"No automatic emergence of actual occurrence","has been established.","No emergence of actual occurrence, stable source continuity, general probability or physical preparation has been established.","status-or-limit")
r('BOA',"It is not justified to declare a universal physical quantum causal substrate","novelty across the whole literature certified.","No physical substrate, quantum advantage, P vs NP or literature-wide novelty is claimed.","status-or-limit")
r('BOA',"Current countermodels establish why a lawful change","not a synonym for Force.","Countermodels show a lawful change can be available but unexecuted; removing this needs an independently stated completion or selection rule, not a synonym for Force.","open")
# MOVING
r('MOV',"to transport both a read and its case","y=F^(-T)x.".replace("to transport","to transport"),"Requiring all comparisons to stay equal under a turn forces the co-moved case y=F^(-T)x uniquely, on an ordered minimal cancellation case list in F2^8.","forced") if False else None
r('MOV',"To transport both a read and its case","y=F^(-T)x.","Requiring all comparisons to stay equal under a turn forces the co-moved case y=F^(-T)x uniquely, on an ordered minimal cancellation case list over F2^8.","forced")
r('MOV',"**Minimal atlas theorem.**","generates this entire orbit.","The minimal nonzero rank-eight witnesses of the fixed plus-type law form one orbit of 12,096 charts, generated from any one by the original eight dual turns. Written proof plus exhaustive search by report.","result")
r('MOV',"**For rank n≥6, no such invariant population","via cancellation.**","No case population invariant under all native turns supports any nonzero comparison via cancellation in rank at least 6.","countermodel")
r('MOV',"Hence the exact minimum paid product count","for the entire odd-multiplicity cube.","In the shared-product model, the first noncancelling read of an invariant population costs exactly n−3 products when singular and charged parities differ, n−1 on the odd full cube.","result")
r('MOV',"Therefore the exact minimum is","22 fixed binary label bits.","Holding the complete case chart plus every relative sign lift needs exactly 12,096×256 = 3,096,576 states, under that completeness contract.","result")
r('MOV',"The original choice of cube and Case witness","still explicit premises.","The cube, witness choice, time, units, source and coherent access remain premises.","supplied")
# CONE
r('CONE',"The three commutators are","X(P)^2=(r²-d²) I.","The historical occurrence bracket equals −(k/2) times the commutator of case-derived signed words, whose square is r²−d². Written proof and exact checks by report.","result")
r('CONE',"The scalar k is the historical symmetric calibration","not deduced from B,q.","The bracket's scalar k=4/√3 is a historical calibration, not derived from B and q.","supplied")
r('CONE',"Consequently\nS(E_Vρ)","every attained bias has the same absolute magnitude.","The spectral entropy of one fold is an envelope of the actual conditional entropy; equality holds only when every attained bias has the same magnitude.","result")
r('CONE',"**At least 14 distinct profiles are necessary.**","cannot reach the true optimum.","Under the congruence contract (each profile count 1 mod 4, N 2 mod 4, even target weights), four-copy additions to the ten profiles never reach the true simultaneous entropy optimum.","countermodel")
r('CONE',"The extra multiplicities are explicitly prepared","under the stated contract.","An 18-profile, 70-occurrence bank attains the optimum; the multiplicities are prepared, not forced by parity or the algorithm.","supplied")
# HOPF
r('HOPF',"Under the *additional requirement*","cannot enforce this continuum law.","The round measure (hence the half-ball density) is unique only if invariance under the full continuous rotation group is added; the finite native turns cannot enforce it.","supplied")
r('HOPF',"There cannot be a global continuous phase convention","third homology.","The relative reference in the quaternionic Hopf bundle has no global continuous selector.","countermodel")
# CONT / CH / COMP
r('CONT',"All sessions should incorporate these as conditional derived lemmas","not new primitives.","The III/IV handoff says its results are conditional derived lemmas, not new primitives.","status-or-limit")
r('CH',"Publish distinct results in isolated branches","supplied for free.","The V/VI handoff states no physical probability, scalar realization or autonomous act is supplied for free.","status-or-limit")
r('COMP',"The controlling objective stays exactly as before","No isolated obstruction is the entire goal.","The VII/VIII handoff states the objective: derive the substrate through otherness, charge, combinatorics, the algorithm, geometry and paid execution.","definition")
# COBL
r('COBL',"model Eq2 { case 10 }","prove derive([r0,r1,target],target)","Program declares 10 cases: the record (r0,r1) does not cover the target, adding the target column does; checked per the report by an archived Python evaluator, not Rust or Lean.","countermodel")
r('COBL',"read record = other(r1,r2)","prove force(record,1,target,\"free\")","In the 70-case model the record does not cover the target and the target is free on both record values.","countermodel")
# L23
r('L23',"- L2 is a system-level externally supplied activation","Known L2=0 with L1=1 is incompatible data under this scope, not valid zero.","Restating the earlier theory: L2 is externally supplied system-level activation; no method or aggregation approved.","supplied")
r('L23',"- R-042 redefines L3","**active coherent organization**.","Restating later rulings: L3 was redefined as loss of active coherent organization; this differs from the earlier signed residual-gap score.","definition")
r('L23',"    D = ℓ κ [ exp(−S(ρ)) − exp(−S(𝒟_Hρ)) ].","    D = ℓ κ [ exp(−S(ρ)) − exp(−S(𝒟_Hρ)) ].","Under the adopted v3 formula with natural-log entropy, dynamism D equals L2 times connectivity times a difference of inverse effective dimensions.","result")
r('L23',"**Both are original signed stabilizer rays**","Yet D differs maximally for a two-level H.","Two states with the same entropy geometry, related by a signed quarter-turn, differ maximally in D for the declared H=J96; so the geometry does not determine L3.","countermodel")
r('L23',"Then C_H'=C_H","    D'=D/k.","Appending a k-dimensional maximally mixed inert factor divides D by k with all else equal.","result")
r('L23',"A native finite comparison graph's spectral gap is not yet that quantity.","full native L3 instrument.","The connectivity factor is a continuum quantity; a finite native graph gap is not it, and the bridge is not built.","open")
# LOC
r('LOC',"**Theorem.** Let H be any Hermitian sum of terms","is precisely n.","In the odd-n masked algebra, a Hamiltonian with terms on fewer than n shares that preserves the masked family induces zero logical motion; minimum order is n.","result")
r('LOC',"It does not force the next actual encounter.","generic added abstractions.","The theorem can force the type of interaction needed but does not force the next encounter; conditional operation, reference, preparation and generator are supplied.","supplied")
# MAT
r('MAT',"The four actual locator actors 4,1,2,32 are all local in L.","on this cell.","The four locating actors generate exactly the 1,920 determinant +1 signed permutations on one cell.","result")
r('MAT',"| identity | 1 | 1 |","(1−√5 r)²/16 |","Exact squared overlaps of the sixty matching rays by relative A5 class as functions of radius r.","result")
r('MAT',"Neither a,b nor its preparation is supplied by bare F18.","Neither a,b nor its preparation is supplied by bare F18.","The filter parameters and state preparation are not given by bare F18.","supplied")
r('MAT',"Actual C=g(1/3)/2 is strictly below","not the counted maximum entropy law.","At the flat radius the counted entropy is strictly below the spectral entropy, and no finite rational count reaches the optimum there.","countermodel")
# MOBL
r('MOBL',"read label = [1,1,1,1,1,0,0,0,0,0,1,1,1,1,0,0,0,0]","prove covers([record,target],target)","18-case model: the built record is equivalent to the label, does not cover the target, forces it 0 on one value and leaves it free on the other.","result")
# MID
r('MID',"All here is under explicit coherent representation/physical-access assumptions","new foundational primitive.","The midpoint note assumes coherent representation and physical access; no enacted hardware, free phase or new primitive.","status-or-limit")
r('MID',"Thus the actual original eight and one jointly admissible calibrated midpoint","on the restricted sector, and without preinstalled arbitrary signed rotations.","The original eight plus one supplied calibrated midpoint of actor 1 give independent approximate SU(8) control on E and U with one word.","result")
r('MID',"this pair",".") if False else None
r('MID',"This protocol changes the state frame while keeping the measured reference specified","cannot reveal hidden information (as Core XI proved).","A phase-sensitive read needs an excursion outside the J3-silent algebra; co-rotating state and questions reveals nothing.","countermodel")
r('MID',"In that precise model this prices the full gauge panel:","one-at-a-time B=n−1: 4(n−1).","Under a peer's one-sensor interface, reading the n−1 gauge parities costs exactly 2(n−1+B) turns; conditional on lowering them into that interface.","result")
# PHA
r('PHA',"**The result.** Under an explicit signed coherent rotation contract","and one shared phase-dressed half-angle suffice for dense complex special-unitary control,","Under a signed coherent rotation contract, eight root quarter-turns plus a half-angle give dense real control; a reserved phase pair and dressed half-angle give dense SU(16) on E and U with one word.","result")
r('PHA',"**One non-Clifford half-angle alphabet extension is sufficient","for this dense-real-control claim.","One half-angle extension is sufficient, and some extension beyond the finite signed-word group is necessary, for dense real control.","result")
r('PHA',"Nothing static forces that a step occurs;","still applies.","Nothing static forces that a step occurs; the frozen-world countermodel still applies.","countermodel")
r('WHO',"[Claude deep pass](","not blanket novelty.","Reports that earlier 24-cell threshold and quadratic Bell claims overlap prior work; only narrower statements may survive.","correction")
r('L23',"The research program has concentrated on signed algebra","without changing earlier canon.","The note says recent Core passes dropped the original L2/L3 state law and the later dynamism law, and restores them as scoped, distinct definitions.","correction")
open("scratch/lw/cards/LN-24.evidence.jsonl","w",encoding='utf-8').write("".join(json.dumps(x,ensure_ascii=False)+"\n" for x in R))
print(len(R))
