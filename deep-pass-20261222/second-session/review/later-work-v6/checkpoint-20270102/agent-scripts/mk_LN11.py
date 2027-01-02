import json
H='a8298e28e66352c96669d5d10b1aed455c009758'
B='scratch/lw/files/%s/new/correspondences/'%H
R=[]
def r(f,start,end,kind,claim,speaker="report of a study"):
    t=open(B+f,encoding='utf-8').read()
    i=t.find(start); assert i>=0,(f,start)
    j=t.find(end,i) if end else i
    assert j>=0,(f,end)
    q=t[i:j+len(end or start)]
    sp=speaker
    if f.endswith('.lean'): sp="Lean file"
    if f.endswith('.obl'): sp="program file"
    R.append(dict(id='LN-11-%03d'%(len(R)+1),quote=q,file='later/%s/new/correspondences/%s'%(H[:10],f),line=t[:i].count('\n')+1,date="not stated in the file",speaker=sp,claim=claim,study='new/correspondences/'+f.split('/')[0],kind=kind))

f='20/Theorem.md'
r(f,'**Theorem.** A single homogeneous','comparisons.','result','Written proof: on one oriented ring with one mutable 8-axis grade per site, under a local sequential service contract, finite reversible circuits are simulated with exactly three single-comparison-selected writes per encounter.')
r(f,'The charged alphabet has twenty','externally issued instruction sequence is required.','result','By the report: 20 grades, sharp label and write counts for the stated interface, inverse from every committed cut without history; no clock or global selector in that model.')
r(f,'Thus neither order works.','would be different interfaces.','countermodel','A two-write exchange fails under the stated formulation (one slot per write, no extra record), even with arbitrary functions of both slots.')
r(f,'Exactly the proper edge colorings','all-surroundings test, since any subsequent permitted operation on a recovered row has a determined answer.','result','The eight intermediate labels follow from the recovery test: each intermediate pair must recover the row, which is proper edge colouring.')
r(f,'**Separation lemma.**','Then issue' if False else 'An owner cannot reuse an old grant.','supplied','The safety lemma assumes one sequential owner per site, individual comparisons, one unguarded turn on itself, and no reuse of an old grant.')
r(f,'The stationary per-site service, original','continuing opportunities are supplied.','supplied','The source lists what is supplied: service, comparison law, ports, initial head and symbols, instructions, atomic observation, single writer, continuing opportunities.')
r(f,'Any infinite sequence of **completed','No scheduler chooses the next productive operation.','status-or-limit','Order of completed productive writes is fixed by the model, but progress needs service of the enabled owner; stopped worlds stay admissible without it.')
r(f,'**Failed bridge.** Publishing','all sites D.','countermodel','A page publication order through D instead of the buffered state C can erase the location of the head.')
r(f,'Bare stationary independent F18 attempts cannot force the order.','the second undoes the first.','countermodel','Without single fresh authorization, F18 attempts do not force the order: an immediate repeat undoes a positive step, and two holders of one grant cancel.')
r(f,'The irreducible question is whether','by such a transcript alone.','open','Open by the source: whether a substrate supplies one committed successor on the actual resident with continuing service; equal-grade substitution defeats recovery of bearer identity.')
r('20/README.md','The construction assumes site ownership','reverse discarded records.','status-or-limit','The controller study assumes ownership, preparation, service and stable bits and derives no physical occurrence.')
f='20/Acquisition.md'
r(f,'**Exact question.** X is','identical at every key' if False else 'prepared hidden copy is given to the reader.','definition','The acquisition question: a fixed permutation repeated after each read of a one-bit success stream; no clock, adaptive command or extra column.')
r(f,'| Allowed repeated permutation','even requiring one orbit | 15 |','result','Exact minimum reads to identify one of 1,848 live packets from success bits: 234 (return then fixed cyclic request rotation), 236 (increment), 15 (any permutation). By exhaustive certificate and counting proof.')
r(f,'At k=14 even the most favorable','At 15 the lower sum is 6678 and 6900 are available.','result','Counting proof: 14 reads cannot separate 1,848 states with 460 ones per time column; 15 is not excluded.')
r(f,'For the general result the program can implement','cannot simply pick the matching codeword for free.','supplied','The 15-read optimum needs a new permutation or an encoder that already sees the address; installing the code is a real, separate resource.')
r(f,'Even an optimal one-bit success stream','infers their actual occurrence.','status-or-limit','An optimal success stream does not certify the original trajectory or that anything occurred.')
f='20/Service.md'
r(f,'**Exact criterion** for an indefinite','$$h^q\\le b g^{q-1}.$$','result','Loss law in a restricted two-gain return menu (b=8/21, g=200/21): with at most one denial in every q visits and attenuation at most h per gap, a positive floor exists exactly when h^q <= b g^(q-1).')
r(f,'With unrestricted productive scheduling','Productive uniqueness is insufficient.','countermodel','Unique productive moves do not give a signal floor when attempts cost loss: a positive floor needs a separate service-gap guarantee or idle immunity.')
r(f,'The first attempted estimate','passes 61,440 ten-visit extreme paths.','correction','The study corrects its own first floor estimate b^2/(gh), which missed the gap after a restart.')
r('20/Ledger.md','In each native file blank with shade0 has Both','The native derive checks one repaired bit.','status-or-limit','The native programs show a Both/Neither and repair pattern and one derived bit; full injectivity is checked outside them.')
r('20/Transfer.lean','theorem singleGrant','fun grant => other (one b a grant old)','result','Lean statement: if at most one element satisfies a predicate and a does, no other b does. Lean file present, not rerun.')
r('20/Transfer.lean','theorem replayLoss','rw [inv]; exact Ne.symm progress','countermodel','Lean statement: for an involution, applying a step that made progress a second time undoes it. Not rerun.')
r('20/E.obl','refute covers([head0,head1],shade0)','prove derive([head0,head1,shade0,shade1,shade2],datum0)','result','Program declares that the two head columns do not cover shade0 (free and infeasible forces) and that datum0 derives from head bits plus shades. Not run here.')

f='21/README.md'
r(f,'This work establishes what can be forced','or authenticate a bearer.','forced','The study says histories, needed distinctions and words are established; occurrence, address stream, service and bearer are not forced.')
f='21/Flow.md'
r(f,'No guards, resets, controller memory','Preparation and the allowed incidences are supplied.','supplied','Model of the reachability theorem: finite acyclic wiring, fixed form, no guards or ordering promises; preparation and incidences supplied.')
r(f,'Then the exact set of simultaneous exits','defeated by rescheduling**','result','Product theorem (written proof; generic step in Lean): on a directed acyclic network, the reachable joint endpoints are the product of per-site reachable sets.')
r(f,'This is a statement about a fixed preparation','or about a prescribed word.','status-or-limit','The product theorem speaks of possibility only, not frequencies or a prescribed word.')
r(f,'Even two reciprocal sites','The hot incidence stays hot.','countermodel','With a directed cycle the product fails: two reciprocal sites reach six pairs, not nine.')
r(f,'The following construction gives **linear','The constant depends on the bank.','result','By the report: every reachable joint endpoint on a fixed finite bank has a command word of length linear in network size, with a bank-dependent constant.')
r(f,'Mere repeated service of each wire fails','F18 does not supply either fairness axiom.','countermodel','Fair service of each wire does not guarantee reaching a reachable endpoint; F18 supplies no fairness axiom.')
r(f,'These classifications concern decision problems','NL versus P is open.','status-or-limit','One-comparison reachability is NL-complete for a fixed bank with a hot pair and P-complete with a variable form, over arbitrary finite attempts; no class separation.')
f='21/Shared.md'
r(f,'For one **actual** S occurrence','physical authentication are different questions.','definition','Defines common dependence: delete one actual source flip, hold all other attempts fixed, and every private bit changes.')
r(f,'Two readers A,B, mask order','Even a perfect bare exit with all three issued counts fails F16.','countermodel','SSBSBA and SASBSB give the same ordinary grades and attempt counts and opposite answers on whether one occurrence was common to both readers.')
r(f,'**Theorem.** The exact minimum number of states','$$\\boxed{\\binom{N+2^k}{2^k}}.$$','result','With k readers, reversible letters and at most N source flips, exact existence of a common occurrence needs exactly C(N+2^k, 2^k) states (written proof).')
r(f,'* Unbounded exact reversible detection needs unbounded storage.','needs unbounded storage.','result','Corollary: unbounded exact reversible detection needs unbounded storage.')
r(f,'For oddness of the number of common occurrences','All parity histograms are reachable and suffix-separable as above.','result','For parity of common occurrences the exact minimum is 2^k bits; for two readers that is one bit beyond source and reader bits.')
r(f,'One positive parity proves existence.','There is no random assurance here.','status-or-limit','The parity bit proves existence when one, but zero can hide two or more common events.')
r(f,'The price cannot be detached from correspondence','which two updates belong together.','supplied','The extra bit is sound only if completed letters agree which primary and secondary updates belong together; that coupling is supplied.')
r(f,'In particular this fourth grade','by final comparisons.','countermodel','The receipt bit cannot certify its own coupling by final comparisons; one omitted update fakes a positive.')
r(f,'A conventional observer of faithful','exactly the same hit list.','countermodel','A record of completed attempts including misses suffices; a record of hits alone does not.')
f='21/Bank.md'
r(f,'**Nine sites are necessary and sufficient on an isolated','delivers a in E, b in U.','result','By certificate and proof: on a nine-site prepared path, one fixed address word gives any chosen pair of charged outputs, one under comparison table E and one under U, without reading which is installed.')
r(f,'A separate compiled word is selected','nor a simultaneous physical execution.','status-or-limit','The word is compiled per requested pair; it is not an oracle for a hidden table nor a physical simultaneous run.')
r(f,'This lower bound is for **unit-root preparations**','starting grades.','status-or-limit','The lower bounds hold only for unit-root preparations.')
r(f,'If no grade were ever allowed to differ','Changing chart mid-run or substituting the actor breaks the premise.','forced','Two charts can give independent outcomes only because hits may differ, so misses must be legal; a chart change mid-run or actor substitution breaks it.')
r('21/Ledger.md','The actual algorithm used here is to enumerate','recheck all admitted transitions.','definition','The study states the algorithm it used: enumerate admitted cuts, find a collision, ask which continuations must separate it, build a minimum repair, recheck all transitions.')
r('21/Ledger.md','A fresh signed frame, energy floor','absent** from our starting data.','supplied','Signed frame, energy floor, capture link, trusted transaction boundary, coherent access and probability law are absent from the starting data.')
r('21/Handoff.md','A physical transmission law would need to bind even a silent attempt to its partner.',None,'open','Open handoff: a physical law would have to bind even a silent attempt to its partner.')
r('21/Replay.md','The complexity reductions, linear synthesis bound','have written proofs and executable checks outside Lean.','status-or-limit','The main bounds are written proofs and software checks, not Lean.')
r('21/Bridge.lean','theorem product {X Y : Type}','Joint f x y u z ↔ Local f y z := by','result','Lean statement of one product step: with a freely repositionable first coordinate, joint reach of (u,z) equals local reach of z. Not rerun.')

f='22/README.md'
r(f,'Use a proposed compression, find same-read alternatives','the conditional transvection.','definition','The study states its use of the algorithm (compress, find same-read alternatives, test continuations, pay for a repair) and that the monomials and their product are supplied.')
r(f,'For the seven-link graph and all 256','Adding 92 fails.','result','A concrete repair instance: comparisons from the hyperplane W cannot separate x from x+h even adaptively; adding actor 67 repairs with one answer, adding 92 does not.')
r(f,'If the promise is instead *odd x inside W*','The graph is unchanged.','result','The same read map needs no repair under the narrower promise (odd x inside W): the test depends on the declared domain.')
r(f,'The compiler emits reference tables','spontaneous scheduling nor physical acquisition.','status-or-limit','The programs supply neither scheduling nor physical acquisition.')
f='22/Boundary.md'
r(f,'**Theorem.** The center has $k+e$','$$\\boxed{2^\\ell,\\qquad \\ell=2g+\\max\\{0,(u+o)/2-1\\}.}$$','result','Written proof plus exact checker: in the restricted edge algebra on a genus-g surface with matched boundary edges, encoded qubits per compatible sector are 2g+max(0,(u+o)/2-1).')
r(f,'Its availability as dynamics is extra.',None,'supplied','The conditional transvection exists at label level by a rotation; its availability as dynamics is extra.')
r(f,'Let Ω be any set of available physical edges.','$$r_\\Omega=u-c-[\\text{all }n_i\\text{ even}].$$','result','Exact accessible rank from supported edges: free vertices minus components, minus one if all populations are even.')
f='22/Controller.md'
r(f,'**A physical mark or equivalent refinement is extra.**','no permutation-invariant quadratic refinement exists.','forced','The charge needed for odd grades is not forced: no permutation-invariant quadratic refinement exists, so a mark is supplied.')
r(f,'These finite identities, checked by','two different Gram matrices.','result','Two placements on ten free endpoints reproduce the E and U comparison forms exactly; one fixed set of operators cannot have both.')
r(f,'Seven actors and one four-endpoint exception are sharp here.',None,'result','Within the stated generation requirement on W, six pair actors and one four-endpoint actor are the minimum.')
r(f,'In these **fixed placements**, requiring 5','the optimum worst length is 13.','result','Within the stated restricted search, one common stream of at most 13 turns reaches every ordered pair of the 63 noncentral odd grades in both charts.')
r(f,'A measured classical chart flag','authenticated occurrence.','status-or-limit','Nothing in the binary predictions shows dephasing between charts; the lattice gives no issuance, common phase or occurrence.')
r('22/Wiring.md','**Theorem.** For an even disk with $u\\ge4$','precisely in the following cases.','result','Gives the exact component patterns under which supported edges give all of h-perp.')
r('22/Wiring.md','Acquiring h by comparison *within* W','is a different interface.','countermodel','The central element h cannot be learned by comparisons inside W because x and x+h agree there.')
r('22/Wiring.md','**The support gap survives execution.**','compiled with extra resources.','countermodel','Algebraic availability of red products does not give the needed turn: pair turns cannot create 197; it needs an extra resource.')
f='22/Metric.md'
r(f,'**Theorem.** On an open chain','For every simple block there are positive forms H on X and K on Y such that $u=K^{-1}v^\\dagger H$.','result','Criterion (written proof): a product metric making each bond term self-adjoint exists exactly under a two-map condition per block (equivalently a spectrum and rank condition), for the stated model family.')
r(f,'Take one label, $X=Y=\\mathbb C^2$','rules out *every* positive site-product metric.','countermodel','An algebraically split, unital example has no positive site-product metric: the split does not give a physical inner product.')
r('22/Audit.md','Page coverage is not proof coverage.','No paper has been formally certified here.','status-or-limit','The audit of the three external preprints is partial and not formal.')
r('22/Replay.md','Neither the finite searches nor the general mathematical proofs','actual lattice hardware.','status-or-limit','The searches and general proofs are not formalized and no hardware is tested.')
r('22/Bridge.lean','theorem one :','== ((a == 64 && b == 104) || (a == 104 && b == 64)))) = true := by','result','Lean statement: over the seven actor masks, the E and U placements disagree on exactly the pair 64, 104. Not rerun.')
r('20/README.md','[The main theorem](Theorem.md) removes the joint atomic guard','may pause before reading more.','correction','The study removes the joint atomic guard of Correspondences 19 under new conditions: a local owner tests one comparison and may pause.')
open('scratch/lw/cards/LN-11.evidence.jsonl','w').write(''.join(json.dumps(x,ensure_ascii=False)+'\n' for x in R))
print(len(R))
