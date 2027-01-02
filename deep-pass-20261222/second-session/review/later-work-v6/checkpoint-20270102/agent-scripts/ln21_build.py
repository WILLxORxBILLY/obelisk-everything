import json,sys
H='07a5d6bf1772b8bda45418841945ae0aa63eabd3'
ROOT='scratch/lw/files/'+H+'/'
P='new/open-exploration-20261228/finster/'
C=P+'coherence27/'; F=P+'frontier28/'
R=[]
def a(path,start,end,kind,study,claim,speaker='report of a study'):
    t=open(ROOT+path,encoding='utf-8').read()
    i=t.find(start)
    if i<0: sys.exit('no start %s | %s'%(path,start))
    j=t.find(end,i)
    if j<0: sys.exit('no end %s | %s'%(path,end))
    q=t[i:j+len(end)]
    R.append(dict(id='LN-21-%03d'%(len(R)+1),quote=q,file='later/07a5d6bf17/'+path,line=t[:i].count('\n')+1,date='not stated in the file',speaker=speaker,claim=claim,study=study,kind=kind))
S='finster/coherence27'
f=C+'README.md'
a(f,'A closed support counts grades','on the very same charged bank.','definition',S,'Closure under permitted hits, independent redraw, iid pair sampling and common-frame measurement are different experiments on the same bank, with possibly different observable results.')
a(f,'No new native primitives, physical preparation','externally authenticated reference is inferred.','status-or-limit',S,'The release infers no new primitive, preparation, execution law, probability or authenticated reference.')
a(f,'**Unrestricted optimality at','cheaper iid population here.','open',S,'Whether any population is cheaper than W or D at kappa=7/172 is unresolved, by the report.')
f=C+'Handoff.md'
a(f,'They decide saturation.','all copies.','status-or-limit',S,'The ten parity checks decide whether the closure saturates; they do not authenticate provenance or identify all copies.')
S='finster/coherence27/lifts'
f=C+'lifts/README.md'
a(f,'Fix a ten-word bank and one parity','with no new ports.','definition',S,'Model of 182: one charged representative per sign row of the 16, production x,y -> x+y when B(x,y)=1 with parents kept; closure is everything finitely obtainable with no new ports.')
a(f,'**Theorem.** The following table','normalized crossing price $.94$.','result',S,'All 65,536 choices of representatives give the same D law under uniform sampling with supplied calibration and radius, so no independent-draw geometric statistic tells them apart. Written proof plus exhaustive check, by the report.')
a(f,'| 28 | 20 | 7 | 21 |','| 63 | 65,472 | 7 | 56 |','result',S,'Table of closure sizes: 28, 31, 36 or 63 grades, with numbers of choices, minimum seeds and further hits.')
a(f,'Every other section forces a collision','then saturates.','result',S,'Only affine or quadratic-plus-affine sections escape; every other section produces a second copy in two hits and then saturates.')
a(f,'Even adaptive binary linear tests need ten','ten independent parity checks suffice.','result',S,'Deciding whether the closure stays below 63 needs exactly ten binary linear readings in the worst case.')
a(f,'Syndrome membership is different from identifying','six more bits.','status-or-limit',S,'Deciding membership in the good code does not identify which section it is.')
a(f,'The check does not establish that the same bearer','is present again.','status-or-limit',S,'Direct copy-bit access is an extra observation and does not show the same bearer returns.')
a(f,'The proof concerns closure under the actual retained hit rule.','forces uniform sampling.','supplied',S,'Scope: closure only; no scheduling of occurrences and no forced sampling measure.')
a(f,'The classification is a written proof','not a full Lean formalization.','status-or-limit',S,'Status: written proof with exhaustive comparisons; Lean only checks local identities.')
S='finster/coherence27/balanced'
f=C+'balanced/README.md'
a(f,'**Theorem.** At $\\kappa=7/172$ every such law','at physical trace one.','result',S,'On the 222 balanced rays of six stars, squared radius at least 1, arbitrary dependence, two independent draws, S+kappa T >= 47/2752 with equality only at the W and D laws (written proof plus exact certificate; not rerun).')
a(f,'**Even three complete stars admit no single map','preserving the inner products of all incident planes.**','countermodel',S,'No single transport of three complete stars to the 4-sphere preserves all incident inner products.')
a(f,'**Gluing theorem.** For','$$','result',S,'Gluing theorem for averaged pairwise transports (statement opens here).')
a(f,'It is PSD except for the top degree','N>2$.','result',S,'Averaged degree-k chart matrix is positive semidefinite except the top degree when N = 2 mod 4.')
a(f,'A joint law of signed chart identifications','2, 4 or 8.','result',S,'A joint law with the specified pairwise transports exists exactly for N = 2, 4 or 8.')
a(f,'At **N=12 every averaged Walsh degree is PSD','joint realizability fails**.','countermodel',S,'At N=12 every averaged degree is PSD but no joint law exists: compatible averages do not give a joint sampler.')
a(f,'The present certificate is on a fixed finite union','remain open.','status-or-limit',S,'The certificate covers a finite union of rays only; free orientations, splitting and the unrestricted crossing remain open.')
a(f,'If a hidden star and parity are retained between both samples','just optimized.','countermodel',S,'Retaining a hidden star and parity across the two samples removes the cross terms; that joint law is a different population from the iid one.')
S='finster/coherence27/redraw'
f=C+'redraw/README.md'
a(f,'**Theorem 1.** The minimum number','before seeing x.','result',S,'Theorem 1: minimum number of real linear readings of initial weights deciding whether the redraw price gap is zero after r rounds.')
a(f,'| Positive weights, no given total | 15 | 111 | 120 |','| Probability or total supplied free | 15 | 111 | 119 |','result',S,'The counts: 15, 111, 120 at r=0, 1, every r>=2 (119 if total free), for strictly positive real weights on 120 grades under independent actor-target redraw.')
a(f,'**Theorem 2.** For the actual equal eight-port input','at any finite r, and','result',S,'For the equal eight-port input the price gap strictly decreases and is never zero at any finite r.')
a(f,'The eight initial grades, quadratic refinement','follows from the comparison table.','supplied',S,'Supplied: eight grades, refinement, sign convention, repeated independent redraw, input domain, accessible comparisons, representation and action; no intrinsic choice law follows from comparison.')
a(f,'Feeding one realized sample to both inputs','no relaxation.','countermodel',S,'Feeding one realized sample to both inputs gives no relaxation; independence of the two draws is a hypothesis.')
a(f,'The binary labels alone do not guarantee','on two successive visits.','status-or-limit',S,'Binary labels do not guarantee the same external bearer on two visits.')
S='finster/coherence27/fisher'
f=C+'fisher/README.md'
a(f,'When 3 fails, a single three-level choice','for **both** measurements.','result',S,'For a finite Hermitian generator, the endpoint Fisher benchmark 1+eta^2 is the maximum exactly when every eigenlevel has product of endpoint distances at most 2.')
a(f,'It does not prove the conjectured reduction','to three levels.','open',S,'The size of the maximum is not shown to reduce to three levels.')
a(f,'Thus the price is **unidentifiable**','orders one and two.','countermodel',S,'With a hidden D parity mixture the price cannot be identified from shared-frame slope moments of orders one and two; order three suffices with calibrated access.')
a(f,'The binary sign table by itself supplies no','or detector.','supplied',S,'The sign table supplies no radius, generator, clock or detector.')
S='finster/coherence27/ports'
f=C+'ports/README.md'
a(f,'$$\n S+(7/172)T\\ge47/2752\n$$','independently chosen.','result',S,'179: for orthogonal unit simple bivector labels with zero first and mixed split means and 1+V/a <= sqrt(6/5), the crossing bound holds with only W at equality.')
a(f,'**Sharp loss threshold.**','from that bound and F.','status-or-limit',S,'The coefficient 5/3 is sharp for the scalar relaxation (not for the spectral hypothesis).')
f=C+'ports/Nine.md'
a(f,'**Consequence.** Any nine readings decide W.','even adaptively.','result','finster/coherence27/ports (180)','On the five-signed-direction population with individual spectra and separate correlations given, nine joint contacts decide W; eight cannot, even adaptively.')
a(f,'Ten are necessary and sufficient.','Ten are necessary and sufficient.','result','finster/coherence27/ports (180)','Ten readings are needed and enough for the exact price.')
a(f,'The native program does not infer','between contacts.','status-or-limit','finster/coherence27/ports (180)','The program does not infer that a bearer kept its label between contacts.')
f=C+'ports/Collision.md'
a(f,'Yet every encoding with at most fifteen labels','a number below W.','countermodel','finster/coherence27/ports (181)','With at most fifteen labels the J estimate, even with exact cross prices, falls below W on a perturbed D population whose true price is higher.')
S='finster/coherence27/sectors'
f=C+'sectors/README.md'
a(f,'**Theorem.** Suppose the law can be partitioned','at least one of','result',S,'177: laws on at most five sign planes meeting one of two moment conditions per block satisfy the crossing bound.')
a(f,'There is no theorem here that an unrestricted optimizer','or moments.','status-or-limit',S,'Nothing shows an unrestricted optimizer has these planes or moments.')
f=C+'sectors/Fifteen.md'
a(f,'**Theorem.** The crossing inequality holds','six stars.','result','finster/coherence27/sectors (178)','178: on all fifteen Pauli axes with zero mean split, V <= a/4 and mixed mean at most a/256, the crossing holds with equality only at W.')
a(f,'No global algorithm selecting','has been proved.','open','finster/coherence27/sectors (178)','No algorithm choosing a sufficient assignment is proved.')
S='finster/frontier28'
f=F+'README.md'
a(f,'**At $\\kappa=7/172$ the unrestricted crossing remains open.**','certified here.','open',S,'The unrestricted crossing stays open.')
a(f,'The multiplier, spectral calibration, preparation','do not specify these data.','supplied',S,'Multiplier, calibration, preparation and independent draw law are supplied; the 32 comparison words do not specify them.')
S='finster/frontier28/lorentz'
f=F+'lorentz/README.md'
a(f,'**Global theorem for balanced spectra.**','the entire tuple has the form','result',S,'188: balanced distinct shapes satisfying the Jordan contact equations on the W or D graph lie, up to a unitary and for D up to reflections, in one Clifford star under an isometry of signature (5,1).')
a(f,'**Local theorem for all spectra.**','exactly twenty.','result',S,'Near the base tuple the contact equations alone force the form, with split allowed; solution manifold dimension 20.')
a(f,'**Global price theorem.**','$L\\ge47/50$.','result',S,'Over that family, any site probabilities, independent price is at least 47/50.')
a(f,'The missing premise in an unrestricted application','the other interactions.','open',S,'Missing: something forcing the simultaneous contact equations in an arbitrary population.')
a(f,'**Scope.** The local theorem','supply the others.','status-or-limit',S,'Differential rank, incidence with index-one form, and the supplied objective with weights used twice are separate ingredients.')
a(f,'There is no assumption that a comparison schedules','calibrated matrix.','supplied',S,'No scheduling of repetition and no calibrated measurement is assumed from comparison.')
S='finster/frontier28/adverse'
f=F+'adverse/README.md'
a(f,'**Theorem.** Erase both splits','L-c\\ \\ge\\ N^2(L_0-c)+E x/400.} \\tag{2}','result',S,'185: under the split moment bounds in one Clifford star with 1<=r<=sqrt(5/2), erasing splits and reweighting both slots by one density only lowers the excess price.')
a(f,'The mean restriction cannot be omitted','independent reader.','countermodel',S,'Without the conditional mean restriction the pair inequality fails (explicit matrices); no iid defeat is asserted.')
f=F+'adverse/All.md'
a(f,'At the crossing allow the **whole 222-ray system**','$x=E p_+^2/(1+r)^2$.','result','finster/frontier28/adverse (185A)','185A extends to all 222 directions with r^2 in [1,5/2] and x<=1/100, with a wedge reserve.')
S='finster/frontier28/charts'
f=F+'charts/README.md'
a(f,'**Theorem.** At $\\kappa=7/172$, $S+\\kappa T\\ge47/2752$.','physical trace one.','result',S,'184: the bound holds on 702 rays, ternary ones with squared radius outside (21600/12769, 54/25), by exact certificate (not rerun).')
a(f,'Thus a uniform positive charge','over all radii.','countermodel',S,'A rotated W with 80 percent ternary mass blocks a uniform ternary surplus over all radii; it gives no cheaper law.')
a(f,'The last, unsigned, has eigenvalue','positive.','countermodel',S,'A channel locally positive has eigenvalue -2 after gluing: local positivity does not give joint positivity.')
S='finster/frontier28/native'
f=F+'native/README.md'
a(f,'There are exactly **246 distinct W laws**','in the fixed coordinates.','result',S,'187: exactly 246 W and 12 D copies among the 702 directions at nominal spectra.')
a(f,'It forces all six tests and confirms','original reader.','result',S,'With one common reader, three relative column signs recover the projective frame and lose which reader it was.')
a(f,'The controller chooses the template','additional premises.','supplied',S,'Template, masks, sharing, normalization, Clifford lift, common reference and sampling are supplied.')
a(f,'A geometric test cannot authenticate the reader.','A geometric test cannot authenticate the reader.','status-or-limit',S,'A geometric test cannot authenticate the reader.')
S='finster/frontier28/obstruction'
f=F+'obstruction/README.md'
a(f,'The centered transfer in 186 cannot be made universal','full independent population**.','countermodel',S,'189: a two-site iid law shows the centered transfer of 186 fails even allowing a quadratic loss.')
a(f,'This is an obstruction to projection','cheaper population**.','status-or-limit',S,'It obstructs the projection method only; its true price is above four.')
S='finster/frontier28/selector'
f=F+'selector/README.md'
a(f,'Retaining a uniform common setting gives','the same single-site law**.','result',S,'190: common setting gives .94, fresh independent settings 1.10, with the same single-site law: the joint coupling, not the marginal, fixes the price.')
a(f,'Injectivity is the requirement','wins.','supplied',S,'The endpoint-to-setting table is supplied and must be injective to keep endpoint identity.')
a(f,'None of these calculations supplies a source','occurrence rule.','supplied',S,'No random source or occurrence rule is supplied.')
S='finster/frontier28/spin (186A)'
f=F+'spin/Angular.md'
a(f,'**Theorem.** For iid pairs of any law','common unitary.','result',S,'186A: on marked bivector space with r^2,t^2 in [2,5/2], the cheapened angular price excess is nonnegative, equality exactly W or D (written proof and two cell checkers).')
f=F+'Handoff.md'
a(f,'The price test determines neither the source','execution clock.','supplied','finster/frontier28','The price test determines neither the source nor the execution clock.')
a(C+'lifts/Difference.lean','theorem sameBit','simp at hx hy','result','finster/coherence27/lifts','Lean statement: two choices of linear form that stay additive must agree (local identity used in 182; Lean file present, not rerun).','Lean file')
S='finster/coherence27/ports'
a(C+'ports/README.md','with two sign blocks as in 177, allowing reversal','\\tag{1}','definition',S,'Conditions of 179: Z commutes with H_i with zero trace on each block; conditional means E Z = E(rZ) = 0 and 1+V/a <= sqrt(6/5).')
a(C+'sectors/README.md','50|E v_\\pm|^2','\\tag{1}','definition','finster/coherence27/sectors','The per-block moment conditions of 177: either a small mean split vector or a sign condition on E v and E(rv).')
with open('scratch/lw/cards/LN-21.evidence.jsonl','w') as o:
    for r in R: o.write(json.dumps(r,ensure_ascii=False)+'\n')
for r in R: print(r['id'],r['study'].split('finster/')[1],r['claim'][:50])
