import json
B='scratch/lw/files/015996e36dbc0f6c56ee3bd0b8854d1fca930bda/new/integration/'
S='report of a study'
R=[]
def r(f,a,z,claim,kind,sp=S):
    t=open(B+f).read(); i=t.find(a); assert i>=0,(f,a)
    j=t.find(z,i); assert j>=0,(f,z)
    q=t[i:j+len(z)]
    st=f.split('/')[0] if '/' in f else 'START-HERE'
    R.append(dict(id='LN-13-%03d'%(len(R)+1),quote=q,file='later/015996e36d/new/integration/'+f,line=t[:i].count('\n')+1,date='not stated in the file',speaker=sp,claim=claim,study=st,kind=kind))
a='report-30/README.md'
r(a,'**Which distinctions must','full sixteen-dimensional quantum algebra.','Headline of report 30: a 600-line signed-equation test on the hidden part forces the full 16-dimensional algebra, by the report.','result')
r(a,'**Scope.** Mathematical experiments.','No new primitives.','Report 30 scope: incidence gives no preparation, source binding, joint measurement, probability or scheduler.','status-or-limit')
r(a,'[Joint.lean](Joint.lean) proves','certified by the interpreter.','Lean covers only selected identities and arithmetic; main theorems are written arguments with finite certificates (not rerun here).','status-or-limit')
a='report-30/01-hidden.md'
r(a,'We also supply the signed section','separate premises.','The signed section, choice of inputs, shared states, separated access and execution are supplied premises.','supplied')
r(a,'The pairing alone leaves freedom','to the charge.','The pairing alone does not fix the charge: a linear form can be added.','supplied')
r(a,'For this hidden game the classical value','extends **uniquely** to a table attaining the full 1,575-line optimum of 315 violations.','Theorem 1, in the declared hidden game (uniform average over 1,800 incidences): classical value 14/15; 61,440 optimal tables, each extending uniquely. Written proof plus finite certificate, by the report.','result')
r(a,'One extra mismatch bit repairs','excludes zero bits.','In Incidence.obl the grade alone fixes Bob but not Alice; one mismatch bit repairs, zero bits excluded.','result')
r(a,'Without the optimality promise','are possible.','Without the promise of optimality nothing forces the 35 omitted entries.','countermodel')
a='report-30/02-algebra.md'
r(a,'In the real or complex involution algebra','inverse on labeled operators.','Theorem 2: every representation of the 600 hidden line relations is an amplification of one 16-dimensional representation, by the report.','result')
r(a,'The game certifies a matrix factor','tensor-product measurement model below.','No dimension cutoff or assumed strategy is needed; the converse from a win needs the tensor-product measurement model.','status-or-limit')
r(a,'Even in a successful strategy','authenticates no physical orientation.','A perfect win fixes the factorisation only up to local basis and multiplicity; no physical orientation.','status-or-limit')
a='report-30/03-price.md'
r(a,'Then the simultaneously least local dimensions are','D_B=d.}','Theorem 3: adding a perfect consistency parity game multiplies the least service dimension by d; conditions: closed sequential task, common test access, passive Bob, no outgoing history signal before the stop.','result')
r(a,'The displayed general theorem requires','by picking one request separately at each history.','Theorem 3 needs stated common test access; incompatible history-dependent request menus give no common representative.','status-or-limit')
r(a,'For every $T\\ge1$,','D_{AB}=256(120L)^T .','Theorem 4: charged service with the hidden test at the same stop costs D_A=16(120L)^T, D_B=16; calibration probabilities and installed frame are supplied.','result')
r(a,'This is a supplied operational calibration.','nonzero singular respectively.','The three return probabilities are a supplied calibration.','supplied')
r(a,'Keep the game pair in that same device','this construction is unavailable.','Attainment needs the supplied compensation of frame turns or independently addressable registers.','supplied')
r(a,'This is a lower bound for worst-history service.','supplies no free scheduler.','The diagnostic measure used in the converse is a proof device and supplies no scheduler (order, progress, measure).','status-or-limit')
r(a,'This last interpolation is a bound.','proved its sharpness.','The imperfect-success interpolation D_A >= 2^{h2(delta^2)}(120L)^T is only a bound.','open')
a='report-30/04-calibration.md'
r(a,'Install on Bob\'s 16-space a **mandatory** grade reader','fixed but adversarial.','Theorem 5 changes one interface: a mandatory reader with a fixed unknown relative character t.','definition')
r(a,'A common character applied to both parties cancels','orientation.','Only relative orientation is tested; a sign applied to both parties cancels.','result')
r(a,'The exact value and least dimension are','D_A=2^{r/2}(120L)^T.','Theorem 5: after k paid binary replies the max-min success is (100+m_k)/200 and least Alice dimension 2^{r/2}(120L)^T; 8 replies give success 1.','result')
r(a,'The result is for one declared mathematical reader.','no such upper bound at seven replies.','The price law holds only for the declared reader; if Bob may guess classically, 14/15 needs no replies.','countermodel')
r(a,'A fixed signed character is much weaker','from eight binary answers.','Eight replies cannot certify the character promise itself.','status-or-limit')
r(a,'A detached source that always says zero','nonzero twist.','A detached source answering zero cannot be told at preparation from t=0: source binding is supplied.','countermodel')
a='report-30/05-reference.md'
r(a,'Requiring just one fixed hidden sign','no such variable input.','Theorem 6: as a deterministic control task, one fixed hidden sign after any word forces all 61,440 classical states.','result')
r(a,'For $f=1$ the exact score','using the same pure reference on both sides gives $5/9$.','Theorem 7: with fixed native measurements and a pure reference on the same factor, success is about 0.556, far below 14/15.','countermodel')
r(a,'$$\n 0.354280380','0.354280381 .','Overlap threshold where the same-factor state stops beating 14/15, by an exact rational certificate as reported.','result')
a='report-30/06-handoff.md'
r(a,'**Remaining obstruction.**','mutually oriented fixed frame.','The chart does not bind a source reply to a reader, or supply coherent lift, shared preparation or oriented frame.','open')
a='report-30/Joint.lean'
r(a,'theorem triangle {X : Type}','p = neg p\' ∧ p = q := by','Lean statement: three overlapping rows with a given negation and four relations force p = neg p\' and p = q. Lean file present, not rerun.','result','Lean file')
a='report-31/README.md'
r(a,'**A perfect terminal answer can hide','loss of coherent control.','Headline of report 31: perfect terminal answers can coexist with irreversible loss of coherent control.','result')
r(a,'The native part establishes finite distinctions','experimental frequency is inferred.','Probabilities, reversible devices, coherent controls and terminal messages are supplied; no physical implementation inferred.','status-or-limit')
a='report-31/01-source.md'
r(a,'A sign on each ordered representative is still a choice.','is still a choice.','The signed section on ordered representatives is not forced by B and q.','supplied')
r(a,'This removes the independent field selection','sampler or an apparatus.','Given the ten-row source, the two five-sets of report 30 are fixed, but no incidence sampler or apparatus.','forced')
r(a,'We count **positive integer** occurrences','declared equal-occurrence experiment.','The occurrence weights and equal-occurrence experiment (a measure) are declared, not derived.','supplied')
r(a,'**Theorem 1.** The possible totals','or 19 fixed bits.','Theorem 1: totals are exactly 588k, k odd; three retained labels necessary and sufficient; keeping the whole moving weight functional needs 483,840 charts. Written proof plus enumeration, by the report.','result')
r(a,'No uniform distribution follows from incidence.','rational masses.','Incidence gives no uniform distribution, and |m|=1/sqrt2 cannot hold with rational masses on nonempty fibres.','countermodel')
r(a,'Even adding arbitrary extra rows','single literally invariant charge-bearing measure.','In ranks at least six no single literally invariant charge-bearing measure exists (moving atlas argument).','countermodel')
a='report-31/02-spectrum.md'
r(a,'**Theorem 2.** Suppose $N$ diagnostic letters','with no release.','Theorem 2 model: N letters legal after every prefix, one unitary per letter, no release, terminal tests certain after the letter.','definition')
r(a,'The uniform distribution is only a converse strategy.','converse strategy.','The uniform measure in Theorem 2 is only a proof strategy.','status-or-limit')
r(a,'$$\n \\boxed{\\displaystyle','\\right)^{1/t}.}\n $$' if False else '\\right)^{1/t}.}','Theorem 2 inequality: Tr rho_t^{1+1/t} is at most the geometric mean of the acceptance budgets (pure start). Written proof.','result')
r(a,'These probabilities and the complex unitary model are supplied.','are supplied.','The return probabilities and complex unitary model are supplied.','supplied')
a='report-31/03-recovery.md'
r(a,'In particular a minimum-size service writer has','F\\le\\min(1,M Q^2/b^T).','Theorem 3: at minimum service dimension, coherent path recovery fidelity is at most min(1, M Q^2/b^T); no preshared entanglement or randomness.','result')
r(a,'Thus even unlimited classical feedback can fail','narrow the contract.','A service-optimal variant writer (L=1, T=2) admits no perfect recovery with any classical message; legal only if unused registers need not obey all group relations.','countermodel')
r(a,'A separate obstruction precedes any recovery scheme.','even if the entire writer is sent.','A sign flip on one controlled letter is invisible on single paths but limits a section-ignorant decoder: the sign convention must be supplied.','countermodel')
r(a,'No classical transcript proves','act occurred.','No classical transcript proves a physical controlled act occurred.','status-or-limit')
a='report-31/04-frontier.md'
r(a,'**Theorem 4.** No service exists below','zero for $c<\\log L$.','Theorem 4 (asymptotic rates, c=m+2q): recovery fidelity tends to 1 for c>=R0 and 0 for c<log L; between, bounded by p*, attained on a stated parameter set.','result')
r(a,'Inside the residual strips','or one may use the minimum writer.','Residual strips of Theorem 4 are not decided.','open')
r(a,'Assume complex coherent control','including filters.','Theorem 4 assumes complex coherent control, arbitrary installed unitaries and exact preparation.','supplied')
a='report-31/05-rays.md'
r(a,'* The exact service minimum is $16^T$.','individual phases.','Theorem 5: for the 4,320 real lines with late overlap tests, least service dimension is 16^T and every minimiser contains a forced real 16-dimensional family at step one.','forced')
r(a,'* At minimum memory, **perfect coherent recovery','fails even with unlimited classical information.','Theorem 5: at minimum memory perfect recovery needs Q>=8 whatever the classical alphabet; one write attains Q=8, M=1.','result')
r(a,'$m,q$ are','' ,'x','result') if False else None
r(a,'There is a sharper construction than repeating','m+2q\\ge4 .','Theorem 6: at exact minimum service dimension the asymptotic rate region for perfect restoration is m+2q>=4 (bits, qubits per write).','result')
r(a,'The construction depends on the attainable real product tape.','optimal writer.','Theorem 6 uses the product tape writer; it is not an eraser for every optimal writer.','status-or-limit')
r(a,'The protocol charges one such word as one **write**','another service.','One prepared word is charged as one write; letter-by-letter execution with stops would be another service.','definition')
r(a,'Path selection, root preparation','supplied operations.','Path choice, root preparation, phases and controlled application are supplied.','supplied')
r(a,'This is an obstruction to saturation','compatible slices.','The finite rectangular equations over many slices are not settled.','open')
a='report-31/06-handoff.md'
r(a,'The two-path sign adversary requires','certify a coherent reference.','Calibration or gate approximation does not certify a coherent reference or exact recovery.','status-or-limit')
r(a,'The spectral converse, group and frame arguments','**written proofs**.','Report 31: main theorems are written proofs, not Lean or interpreter checked.','status-or-limit')
a='report-31/Core.lean'
r(a,'theorem price (M Q : Nat)','(lo : 128 ≤ Q) : False := by','Lean statement (dimension arithmetic only): M*Q^2=16^2 with Q>=128 is impossible. Lean file present, not rerun.','result','Lean file')
a='report-31/lowered/Witness.obl'
r(a,'# Cancellation witness','newly observed physical data.','The witness program says its cases are constructed, not observed.','status-or-limit','program file')
a='START-HERE.md'
r(a,'[Theorem 6](report-31/05-rays.md) gives','m + 2q ≥ 4.','Index summary of Theorem 6; it omits the conditions (minimum service dimension, asymptotic rates).','status-or-limit')
open('scratch/lw/cards/LN-13.evidence.jsonl','w').write(''.join(json.dumps(x,ensure_ascii=False)+'\n' for x in R))
for x in R: print(x['id'],x['study'],x['quote'][:50].replace('\n',' '))
