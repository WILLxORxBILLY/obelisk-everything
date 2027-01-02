import json,sys
R='scratch/lw/files/2813d6ef3ed8385ed8e2c7dd0522cd0322a2f8fc/new/'
A='blueprint-demand33/'; B='blueprint-feedback34/'
recs=[]
def q(f,start,end,kind,claim,speaker="report of a study"):
    t=open(R+f,encoding='utf-8').read()
    i=t.find(start)
    if i<0: sys.exit('no start %s %s'%(f,start))
    j=t.find(end,i)
    if j<0: sys.exit('no end %s %s'%(f,end))
    s=t[i:j+len(end)]
    recs.append(dict(id='LN-28-%03d'%(len(recs)+1),quote=s,file='later/2813d6ef3e/new/'+f,line=t[:i].count('\n')+1,date="not stated in the file",speaker=speaker,claim=claim,study=(A if f.startswith(A) else B)+'',kind=kind))
r=A+'REPORT-33.md'
q(r,"**A single scalar product","bounded record can last forever.","result","With one possibly wrong scalar answer on the 231-key source: fixed affine reader of key and request needs 17, adaptive affine 15, one product plus fixed affine 15; under repeated fresh exposure with exact undo widths 15 then 20 and no bounded record lasts. Written proofs with finite checks, by the report.")
q(r,"These are different optimizations.","language expression on already acquired data.","status-or-limit","The read counts do not price preparing operands; a supplied resident query is stronger than a language expression.")
q(r,"In the grade model otherness","fix all refinements.","supplied","In the grade model otherness is addition over F2; the comparison alone does not fix all refinements of q.")
q(r,"For closure add distinctions","preserves all future observations by induction.","result","Closure: add successor distinctions until stable; a failure at depth j gives a continuation of length at most j, and a stable relation preserves all future observations.")
q(r,"**One nonlinear feature.**","circuit with affine outputs and paid ANDs.","result","One product plus 31 XORs sends the eleven bits as a fixed 15-bit Hamming code; zero products is excluded. Sharp in circuits with affine outputs and paid ANDs.")
q(r,"Since more than half of the chart","These exhaust the possibilities.","result","Under the arithmetic compatibility model every optimal fixed 15-question panel is forced to be a perfect Hamming panel up to relabelling. Written argument.")
q(r,"The syndrome is a four-bit linear form.","The count","status-or-limit","placeholder") if False else None
q(r,"This count is **exact** for returning all eleven corrected bits.","constancy on the clean population would then put more than half the cube in a proper affine hyperplane.","result","x") if False else None
q(r,"This count is **exact** for returning all eleven corrected bits.","a proper affine hyperplane.","result","Correcting and returning all eleven data bits needs exactly eleven products (attained with 61 XORs).")
q(r,"## 2 · What is supplied","data direction and input data." if False else "allowed access graph, sequencing, direction and input data.","supplied","Supplied: comparison chart, charged roots, grammar, calibration, sign convention, observations, command alphabet, reversibility, workload, actors, roles, initial signs, rails, access graph, sequencing, direction, data.")
q(r,"The physical context triple and its ordering","insufficient evidence of the right setting.","supplied","The physical context triple and order, source stability and the error promise are supplied; a correct localized context does not show the right setting.")
q(r,"The primitive collision is two legal cases","One product exactly repairs the affine obstruction at eight bits.","definition","Minimum repair: the primitive collision is two legal cases one record identifies but a required use separates.")
q(r,"Two failures survive flawless computation.","identical accessible records in those two installations.","countermodel","Flipping an acting orientation keeps grades and parity but changes signed outcomes; swapping the designated source for a value-identical occupant keeps every tested reading, by induction on terms and turns.")
q(r,"A demand to tell them apart","repairs the tested sign ambiguity only.","open","Source identity would need a source-dependent comparison or a protected occurrence path; an independent sign reference repairs only the sign.")
q(r,"Second, a stopped installation","cannot force execution from those readings alone.","countermodel","A stopped installation and one about to issue share all current readings; the continuation fibre is free, so logic fixes a value given a step but does not force execution.")
s=A+'native/Stopped.obl'
q(s,"read now = [0,0,0]",'prove force(progress,1,choseC,"free")',"countermodel","Program declares that the current readings leave progress and the choice between A and C free.","program file")
s=A+'SENDER.md'
q(s,"Eight bits are necessary by","in this class.","result","Theorem 1: on the 231 live keys an eight-bit encoder needs exactly one product; among one-product encoders the least inverse degree is four (inverse product depth two). Exhaustive computation plus completeness argument.")
q(s,"The mask chart does **not** check admission.","or keep all ten.","status-or-limit","The one-product chart does not check admission: raw 1 and legal 645 collide.")
s=A+'REUSE.md'
q(s,"This is the **unique** lift","giving the requested new payload.","result","The lift of a packet motion to received words is unique if the actual error position is kept and the requested payload given (Lean file present, not rerun).")
q(s,"Replaying the","") if False else None
q(s,"If the only observations are logical replies","already inside the fifteen bits.","result","If only logical replies are observed the fault sectors are predictively equivalent; exact return to the received input separates them, needing exactly four bits conditional on the packet.")
q(s,"On clean inputs a single flip","Our nontrivial motion has fixed points.","countermodel","A universal argument that motion commutes with a fresh flip on corrupted inputs fails: it would force a translation.")
q(s,"In particular **no fixed finite width works indefinitely**.","propagate the population using it.","result","If every stored bit is exposed to zero or one new flip each handoff and prior state must be recoverable, no fixed finite width works forever; V_t=V_{t-1}(m_t+1), 2^{m_t}>=V_t.") 
q(s,"With a separately immune bank","is a substantive change of interface.","status-or-limit","The growth law depends on the contract: a separately immune log changes the interface (four protected bits per round).")
s=A+'linear/README.md'
q(s,"$$\n m_{\\rm adaptive}","$$\n\n| Payload","result","For 231 keys plus h free bits, one lie, affine parity reads of the original pins: exact adaptive count min m with 2^m>=231*2^h(m+1); fixed count uses 512. Written argument with finite certificates; Lean kernels present.") if False else None
q(s,"**Theorem.** For every $h$","$$\n\n","result","For every h the exact adaptive affine count is least m with 2^m>=231*2^h(m+1); fixed affine uses 512 in place of 231 (one adversarial wrong answer, stable source).")
q(s,"**No nonlinear pre-encoding is required for the adaptive result.**","for the adaptive result.**","result","Adaptive choice of question removes the need for the nonlinear pre-encoding.")
q(s,"The new restriction is on scalar acquisition.","identity or error oracle" if False else "physical error oracle is made.","supplied","Controller choice is still externally enacted; queries assume masks can be installed on the same stable source.")
s=A+'context/README.md'
q(s,"The answer, at that same two-conjugation price","or give their outcomes.","result","On a calibrated square, choosing a setting for an unordered triple takes one choice bit, two comparisons and one product, two settings, three actors; it gives no labels or outcomes. Finite search by the report.")
q(s,"Without a chosen signed realization","sign-blind countermodel.","countermodel","The grade machine without a chosen signed realization is blind to sign.")
q(s,"Flipping the first acting orientation","can ensure the signed result.","countermodel","Flipping the first acting orientation keeps grades and parity but changes individual outcomes in all 24 cases per bank.")
q(s,"Single-square calibration is essential.","cannot cover all 600 lines.","status-or-limit","The two-setting minimum holds only for a single calibrated square.")
s=A+'parity/README.md'
q(s,"**Packing forces linearity.**","$12a+b,a+12b\\le2048$","result","placeholder") if False else None
q(s,"Consequently every test in the fixed panel has to be a parity","restrict the compiler to linear tests.","result","In the 8-bit chart with 12 fixed compatibility questions and one lie, every question is forced to be a parity.")
q(s,"**Exactly nine products suffice and are necessary**","from the three others.","result","For corrected key plus validity flag on the [12,8,3] panel exactly nine products are needed.")
q(s,"The arithmetic oracle in the query theorem","authenticated norm measurement.","supplied","The compatible-resident arithmetic oracle is assumed; the language has no authenticated norm measurement.")
s=A+'SOURCES.md'
q(s,"**Fixed-target word evaluation is in NC","standard Barrington word model here.**","result","Fixed-target evaluation of words over the packet motions is in NC1 and NC1-hard in the Barrington word model (written argument).")
q(s,"**Stripping supplied assumptions.**","no packet identifies a particular resident.","supplied","List of what fails without each supplied assumption; without live promise, channel stability, charged orientation, or supplied triple the results do not hold.")
s=B+'REPORT-34.md'
q(s,"Because any two values coincide","cannot rule out.","definition","Keep condition restated: distinctions survive when two values agree for some baselines and differ at one the later reader cannot rule out.")
q(s,"preserving one bit about the past","reduction to three.","result","On the eight-value boundary one carried bit does not lower the eventual six reads per interaction; three bits lower it to three.")
q(s,"A Boolean query is forced exactly","the record must split.","definition","The collision test and closure as used: forced exactly on a nonempty attained fibre where values agree; empty, free, determined fibres distinct; a pair agreeing on record but differing on an allowed continuation forces a split.")
q(s,"For shared versus independent installation","remains underdetermined.","forced","With a guaranteed single pulse the effect is identifiable without the basis image; physical history in a richer class is underdetermined.")
q(s,"For the latter take both copies","even with perfect measurements." if False else "This remains true with perfect measurements.","countermodel","A synchronously driven second copy gives identical exposed values after every instruction and hence any later query, even with perfect measurement.")
q(s,"There must be at least one additional observable distinction","This is an information condition, not a dictionary implementation of source binding.","supplied","Recovering occurrence needs an added observable distinction on each two-history fibre; not something the dictionary implements.")
q(s,"A stopped execution with no next issue","forces the next pulse.","countermodel","A stopped execution satisfies every static equation; comparison does not force the next pulse.")
q(s,"The root installation, generation grammar","appointment service or identity test on a hidden copy.","supplied","Supplied: root installation, grammar, sign section, channel law, role separation, continuations; no address cast, appointment service or hidden-copy identity test.")
q(s,"The historical witness was itself built","from empty data.","status-or-limit","The ten-case witness was built to realize the form, so it does not derive the installation from empty data.")
q(s,"These tests do not infer a choice","from a missing distinction.","status-or-limit","A missing distinction does not select an operation.")
q(s,"Therefore every pair of later encodings","is identical.","result","For the one-bit verdict with one report error and no other transfer, later encodings of different z must be at distance three, even where the actual verdict is the same; clean width at least 23, and 6+22=28 reads attain.")
s=B+'ALLOCATION.md'
q(s,"**The allocation theorem.**","$$","result","placeholder") if False else None
q(s,"This is an exact structural reduction","It does not require linearity.","result","Allocation theorem: cost at least min over partitions of b(u)+T b(v); equality for T>=b(|K|R) or when a common label code exists; all finite response tables in the declared model.")
q(s,"This is where the Obelisk collision calculation enters.","every allowed comparison agrees.","definition","A class may forget a distinction only if every allowed comparison agrees.")
q(s,"this problem is **NP-complete**" if False else "This problem is **NP-complete**","column has weight at most two.","result","Deciding whether the demand can be met within m reads (one common value, at most three carried labels, T=2, one flip) is NP-complete. Written reduction.")
q(s,"It says nothing comparable about a constant factor","or all of Obelisk.","status-or-limit","The hardness says nothing about constant factors, decoders with a supplied plan, or all of Obelisk.")
s=B+'PLATEAU.md'
q(s,"Here $F_m$ is exactly the best","on every other length.","result","For adaptive affine queries on ordinary binary digits of a rank with one false bit: capacity equals the fixed affine capacity exactly when m>=2^a-a-1, strictly larger otherwise.")
s=B+'fixed/README.md'
q(s,"**Results.** Twenty-five positions","four independent new nonlinear directions.","result","25 positions are exact for systematic and several restricted encoders of the 620,928 words; a 24-position unrestricted code would have to change at least eight pins and use at least four nonlinear directions.")
q(s,"None of these arguments excludes","adaptive transcript.","open","An unrestricted 24-position code is not excluded.")
s=B+'parity/README.md'
q(s,"**There is an exact polynomial-time compiler","in this model.**","result","Exact polynomial-time reader and converse for every N,m: adaptive affine queries on a rank, at most one flip, recover rank and flip position.")
q(s,"This theorem concerns ordinary rank intervals","physical scheduling.","status-or-limit","The theorem grants no free re-encoding, parity hardware, source persistence or scheduling.")
s=B+'SOURCES.md'
q(s,"In [the actual algorithm]","closure tests continued use.","definition","Statement of the algorithm used: compare on attainable cases, failures give two conflicting cases, repair covers them, closure tests continued use.")
q(s,"They are not claimed to execute physical writes. D6–D7 supply no scheduler.","D6–D7 supply no scheduler.","status-or-limit","D6 and D7 supply no scheduler; Core actions are counterfactual baseline changes, not physical writes.") if False else None
q(s,"D6–D7 supply no scheduler.","32-word dictionary.","status-or-limit","D6-D7 supply no scheduler and no word was added to the 32-word dictionary.")
q(s,"Neither the circuits nor the proofs assume probability","autonomous clock.","status-or-limit","No probability, amplitude or autonomous clock is assumed.")
s=B+'fixed/Fixed.lean'
s=A+'lean/Lift.lean'
q(s,"theorem forced (f : X → X)","g = liftStep p f := by","result","Lean statement: any g matching f on payload and keeping the error equals the lift (file present, not rerun).","Lean file")
s=B+'lean/Contact.lean'
q(s,"theorem signature (fibre : X → Prop)","∀ x, fibre x → (x = z ↔ x = w) := by","result","Lean statement: if a correct decoder exists, two later inputs with a common possible report agree on the equality signature over the fibre (not rerun).","Lean file")
s=A+'context/Selector.lean'
q(s,"theorem noOneRead","(on : f u = true ∧ f v = true ∧ f (u ^^ v) = true) : False := by","result","Lean statement: no single Boolean read f separates an all-off line from an all-on line (not rerun).","Lean file")
s=A+'HANDOFF.md'
q(s,"It is deliberately visible where","is implicit.","supplied","The test harness supplies the triple matching the returned request; no arm, invocation, signed reference or meter is implicit.")
s=A+'README.md'
q(s,"A physical source, its continuing identity","installation obligations.","supplied","Physical source, continuing identity, orientation and invocation remain installation obligations.")
s=B+'WINDOWS.md'
q(s,"The costs are exact from the indicated sufficient horizons onward","could be earlier.","result","In the repeated-contact model (independent exposures, no transcript feedback, one flip total) the exact read totals per label budget hold from stated horizons, even with arbitrary local Boolean processing.")
s=B+'parity/README.md'
q(s,"This does not exhibit a binary distance-three block code","separate costs.","status-or-limit","The 24 interactive reads need a stable resident and a feedback path; no length-24 block code is exhibited; ranking, mask issue, source upkeep and acceptance are separate costs.")
with open('scratch/lw/cards/LN-28.evidence.jsonl','w') as o:
    for x in recs: o.write(json.dumps(x,ensure_ascii=False)+'\n')
for x in recs: print(x['id'],x['line'],x['quote'][:70].replace('\n',' '),'|',len(x['quote']))
