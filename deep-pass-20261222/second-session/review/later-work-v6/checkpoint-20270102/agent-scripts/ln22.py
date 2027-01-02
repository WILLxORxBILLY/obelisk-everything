import json,re
R='scratch/lw/files/183a07c8287134fcc3318704c327e4935326af96/'
F='new/field-acquisition/'; J='new/joint-acquisition-frontier/'
A=F+'THEOREM.md'; S=F+'SYNTHESIS.md'; C=F+'CARRY.md'; Z=F+'ZERO.md'; N=F+'SENSOR.md'
O=F+'ORDER.md'; K=F+'CAUSAL.md'; E=F+'EXECUTION.md'; H=F+'HANDOFF.md'; M=F+'README.md'
Q=J+'QUATERNIONIC-TABLE-RIGIDITY-20270102.md'; G=J+'FULL-RESEARCH-ROUTING-20270102-0204.md'
rep='report of a study'
def st(f):
    return 'joint-acquisition-frontier' if f.startswith(J) else 'field-acquisition'
recs=[]
def add(f,a,b,kind,claim,date='not stated in the file',speaker=rep):
    t=open(R+f,encoding='utf-8').read()
    P=lambda x: re.compile(r'\s+'.join(map(re.escape,x.split())))
    ma=P(a).search(t); assert ma,(f,a)
    i=ma.start(); mb=P(b).search(t,i); assert mb,(f,b)
    q=t[i:mb.end()]
    assert len(q)<1500,(f,a,len(q))
    recs.append({"id":"LN-22-%03d"%(len(recs)+1),"quote":q,"file":"later/183a07c828/"+f,"line":t[:i].count('\n')+1,"date":date,"speaker":speaker,"claim":claim,"study":st(f),"kind":kind})
# THEOREM
add(A,'F1–F8 give reciprocal self-silent','Neither an order, n independent bits, nor a prime bank\nfollows.','forced','From F1-F8, one ordered positive pair gives profiles and reciprocity only; no order, no n independent bits, no prime bank follows (report derivation).')
add(A,'For the full-cube theorem admit','(matrices over F₂).','supplied','The full-cube theorem supplies n independent readings, a reliable linear record and required questions.')
add(A,'A single\npositive pair has rank two','authorization to execute each selected read.','supplied','One positive pair has rank two; joint access, re-reading, reuse, equality, an order and execution authorization must be added.')
add(A,'**Acquisition theorem.**','Σ_{f(x)≠f(y)} m_f ≥ 2t+e+1                 for every (x,y) in C.','result','For a finite F12 formulation, a fixed nonadaptive menu of binary reads and t wrong answers and e erasures on added reads, the minimum is the least multiplicities covering every collision 2t+e+1 times (proof on paper).')
add(A,'For the linear cube set k=rank[R;T]','independent one has the displayed collision.','result','Linear cube: rank repair terminates at exact closure; each dependency is an XOR derivation or a collision witness.')
add(A,'A refusal observable or nonlinear update','makes acquisition impossible.','forced','An empty execution law keeps the static algebra but makes acquisition impossible; refusals or nonlinear updates need the F21 refinement.')
add(A,'Joint(D,d) means existence of that B','works.','definition','Joint(D,d) is existence of an anticommuting partner, not that a chosen matrix works.')
add(A,'By Hasse–Minkowski applied to X²−QY²−dZ²,','Joint holds iff every row vanishes on s.','result','Under supplied distinct odd data primes and the odd partner menu, Joint holds iff all local obstruction rows vanish (classical Hasse-Minkowski imported).')
add(A,'Two primes suffice for expressiveness','(5,47,53), mask 3, ε=2.','result','Two partner primes suffice to express a mask, but three leaves can be necessary for least height (example bank).')
add(A,'For any relation Same and total f on the output type','no row represents x↦f(E(x,x))\nup to Same” holds iff no b satisfies Same(f b,b).','result','Diagonal escape for all tables on all types holds iff f moves every output up to Same; restricted table classes need an extra condition.')
add(A,'Thus\nescape forbids a row representation','for an unrestricted decoder.','result','For a nonsquare A, diagonal escape forbids a row representation but adds zero required record bits for an unrestricted decoder.')
# SYNTHESIS
add(S,'> Deterministic polynomial-time literal S synthesis','arbitrary fold depth, inverse leaves and repeated leaves allowed.','result','Literal prime-leaf synthesis of one missing parity on a sealed carrier is equivalent to polynomial-time prescribed-sign prime search; not a bound against all number-proposing algorithms.')
add(S,'**Sharp adaptive theorem.**','For k=0 it is zero.','result','In the routed contract (rank-h sensor, b private bits, f reliable rows) the exact worst-case clean call count for k questions is C(h,k).')
add(S,'There exist n distinct inert data\nprimes','has at least n/32 data nonresidues.','countermodel','There exist data-prime banks on which every small partner has at least n/32 obstructions (existence proof, no efficient sampler).')
add(S,'These lower bounds are on the actual observable partitions','They leave an unrestricted prime-construction algorithm\nroom to jump directly to larger labels.','status-or-limit','The obstruction rules out polynomially bounded prime leaves, not unrestricted larger prime construction.')
add(S,'The observer cannot see the accumulator separately.','a literal one-shot compiler on a sealed d(s).','status-or-limit','The n-1 private-bit rational compiler reads re-prepared routed data, not the sealed original.')
add(S,'This routing is available from the actual F18 equation','No resource\nof the record is inferred from an unspecified execution law.','supplied','F18 routing is available only conditional on preparation, direction choice and execution; controls and slots are supplied and paid.')
add(S,'Thus\n\n    Joint_K(2,d(s)) fails iff','⊕ᵢ sᵢ=1.','result','Over one quadratic field K built from the bank (inert data primes), the fixed partner 2 reads total parity with one call; a scalar-extension contract, not rational splitting.')
add(S,'One calibration per inert bank suffices','without n−1 additional private bits.','result','With two F18 turns of routing and one calibrated quadratic field, each required parity is one call with no private bits (under that contract).')
add(S,'* Compare matched formal tasks only.','no cost advantage established for the field method.','status-or-limit','No cost advantage over Boolean parity is established for the field method.')
# CARRY
add(C,'We work over binary charge with the supplied alternating comparison','every n-bit s admitted.','supplied','CARRY supplies the alternating comparison, turns, full-cube admitted states.')
add(C,'Supply of the charge space, actors','They do not establish physical execution.','supplied','Charge space, actors, arithmetic interpretation, retention and trusted controls are assumptions; no physical execution established.')
add(C,'This attains **2k**, for every order and every n.','This attains **2k**, for every order and every n.','result','With one extra prepared coordinate, a closed tour of k changes of question costs exactly 2k turns in any order.')
add(C,'For u·s=1 the first-turn omission on s','excludes recovery even with unlimited final observations alone in this menu.','countermodel','Two different inputs reach the same state after different first-pair omissions, so final observations alone cannot recover; information must be retained from before.')
add(C,'These are privileged F8 comparisons','outside the normal one-sensor menu.','status-or-limit','The omission repair uses trusted comparisons outside the one-sensor menu; allows one response flip or one skipped turn only.')
add(C,'A correct returned-bit code cannot by itself certify state return.','A correct returned-bit code cannot by itself certify state return.','countermodel','A returned-bit error-correcting code cannot certify that the state returned: 192 and 320 wrong decodes under a skipped turn.')
# ZERO
add(Z,'**Theorem.** Supply the binary F18 plane','2k + 2 · [ h=1 and the unique nonempty relation has odd size ].','result','Freely ordered closed tour, one fixed sensor, full cube, no extra axes: exact price 2k, plus 2 exactly for one nonempty odd dependency and no others.')
add(Z,'The price includes restoration.','All seven nonzero three-bit masks cost fourteen.','result','Examples of the exact price including restoration: panel {1,2,3} costs eight, seven masks cost fourteen.')
# SENSOR
add(N,'Assume the same sensor returns b·y even for x≠0','In particular the purely clean-boundary model alone does not entail the dirty sensor law.','supplied','Sensor-only repair needs a dirty-state sensor law, reliable controller and clock, at most one fault; the clean-boundary model does not entail these.')
add(N,'If the dirty sensor is unconstrained','leaving the wrong state.','countermodel','With an unconstrained dirty sensor, an omission can mimic the fault-free transcript and leave the wrong state.')
# ORDER
add(O,'**Fixed-order theorem.**','bᵀMᵢ=aᵢᵀ.','result','For a prescribed question order with fixed actors, minimum turns equal twice the minimal total rank of clean-frame changes.')
add(O,'It satisfies 2k ≤ T ≤ 2k+2 ceil(log₂(h+1)).','We make no polynomial-time claim for unbounded parameters.','status-or-limit','Bounds on the fixed-order price; exact optimization is polynomial only for bounded parameters.')
add(O,'**Rule.** The cost is 2k+2 if','Otherwise the cost is 2k.','result','At nullity two, with no common hitting direction, the price is decided by whether a run holds the whole support of an odd relation.')
add(O,'The minimization is internal to reversible acquisition.','It establishes neither a general computational speedup nor physical realization.','status-or-limit','The order result claims no speedup and no physical realization.')
# CAUSAL
add(K,'Let B be the maximum number of pairwise disjoint','zero additional axes.','result','If b and the m masks are independent and masks are disclosed on a public release calendar, the exact deterministic worst-case price is 2(m+B) turns.')
add(K,'With all requests known in advance','With one-at-a-time disclosure it is 4m.','result','Same model: advance knowledge costs 2(m+1), one-at-a-time disclosure costs 4m.')
add(K,'This is causality of question disclosure in a discrete model.','No spacetime, geometry, probability or physical principle is inferred.','status-or-limit','The causal result is about question disclosure only.')
add(K,'Which distinctions are necessary is a property of the demand.','even if none is redundant.','forced','Report conclusion: which distinctions are needed comes from the demand; when they become known has a separate cost.')
add(K,'The next unresolved case is a controller informed only','can fail.','open','Open: controller told only the dependency pattern of upcoming masks.')
# EXECUTION, HANDOFF, README
add(E,'This is exactly a gate-for-gate tie for that task.','No throughput, energy or quantum speed claim is made.','status-or-limit','Native replay and a translated circuit tie gate for gate; no speed claim.')
add(H,'All 511 nonzero low-nine differences occur.','nine and 512·13>4096 excludes\ntwelve protected reads.','result','On the 231-key task, with a fixed linear-parity read menu and no side information, at least 9 clean and 13 one-error reads are needed.')
add(H,'Eight unrestricted clean bits still suffice','The fixed linear interface\ntherefore costs exactly one extra bit in both tasks.','result','Unrestricted reads need 8 clean or 12 protected bits; fixed linear reads cost one more in each (different interfaces).')
add(M,'Twenty-eight .obl files carry 1,802 judgments including deliberate refutations.','One flipped claim per file is required to fail.','status-or-limit','By the report: 28 programs, 1,802 judgments, one flipped claim per file fails (not rerun).')
add(M,'The run includes no physical measurements','or universal speed comparison.','status-or-limit','Package-wide limits: no physical measurements, Diophantine search or universal speed comparison.')
add(M,'The public archive lacks obelisk-v8\'s crate.','not full v8 equivalence.','status-or-limit','Replay uses a stand-in crate that verifies a selected dictionary, not full v8 equivalence.')
# obl, lean
add(F+'native/Counter.obl','refute covers(g8,g5)','refute covers(g5,g8)','countermodel','Program refutes covering in both directions between a single-prime OR column and a two-prime XOR column on two bits.',speaker='program file')
add(F+'Components.lean','theorem collision_iff','∀ x y z, r x = r y → reach x z → reach y z → t x = t y := by','result','Lean statement: a decoder from record and received word exists iff equal records with a common reachable word give equal targets (file present, not rerun).',speaker='Lean file')
add(F+'Order.lean','theorem budget (turns updates rows columns m batches : Nat)','2*(m+batches) ≤ turns := by omega','status-or-limit','Lean checks only the arithmetic of the turn bound with rank, closure, row and column counts as hypotheses (file present, not rerun).',speaker='Lean file')
# Quaternionic
add(Q,'These are quaternionic plane tests.','B(a,b)=1.','definition','The tables are tested on charged grades: g(a+b)=g(a)+g(b) when B(a,b)=1.',date='2027-01-02')
add(Q,'Thus the optimal number is **112**','not a supplied complete table.','result','Original-eight table: 112 birth-derived independent triangle tests are necessary and sufficient to force all 1120, within binary linear triangle equations.',date='2027-01-02')
add(Q,'Let V be a binary nonsingular quadratic space of even dimension n≥8','extends uniquely to a linear character on V.','result','All-size rigidity: nonsingular even dimension at least 8, homogeneous triangle rule on charged points forces a unique linear character (paper proof).',date='2027-01-02')
add(Q,'it is not a derivation of that form from bare otherness.','it is not a derivation of that form from bare otherness.','supplied','The nonsingular quadratic form is declared, not derived from bare otherness.',date='2027-01-02')
add(Q,'Rank-six plus type does not obey this general extension theorem.','Rank-six plus type does not obey this general extension theorem.','countermodel','Rank-six plus type has homogeneous tables that do not extend linearly.',date='2027-01-02')
add(Q,'A complete noisy table uniquely determines','at 28 flips two minimal-distance words can tie.','result','The full 120-entry table code has distance 56: 27 flips uniquely correctable.',date='2027-01-02')
add(Q,'This does not imply the sparse 112 measurements','The separation between certificate, correction and operational observation is load-bearing.','status-or-limit','The 112 tests are not themselves error correcting and nothing shows a physical source can be measured.',date='2027-01-02')
add(Q,'so the abstract incidence rigidity is not asserted as a new theorem','in the literature.','status-or-limit','Abstract incidence rigidity has classical prior art (Hall); novelty not claimed.',date='2027-01-02') if False else add(Q,'These are direct classical comparison points','not asserted as a new theorem in the literature.','status-or-limit','Abstract incidence rigidity has classical prior art (Hall); novelty not claimed.',date='2027-01-02')
# Routing
add(G,'Obelisk = quantum causal deterministic reasoning and computational substrate.','paid operations.','definition','Routing document states what Obelisk is and where work starts from.',date='2027-01-02')
add(G,'Distinguish derived vs supplied','finite count.','status-or-limit','Routing asks every lane to separate derived from supplied and formal from physical.',date='2027-01-02')
add(G,'Do not re-ask','from scratch.' if False else 'determinant from scratch.','status-or-limit','Routing reports the paper03 determinant proved under stated fermion conventions (status by the routing report; not a claim of all-X positivity).',date='2027-01-02') if False else add(G,'Latest Claude deep pass at','equivalent literature determinant exists.','status-or-limit','Routing reports a determinant proof under stated fermion conventions, by report.',date='2027-01-02')
add(G,"don't claim β_q forces physical reference.","don't claim β_q forces physical reference.",'status-or-limit','The anomaly class is not claimed to force a physical reference.',date='2027-01-02')
add(G,'**Selection from relationship preservation.**','Distinguish physical first occurrence vs mathematical productive sequence.','open','Open assignment: preservation can force a destination by arity; necessary and sufficient selection in overlapping rings and physical first occurrence are unresolved.',date='2027-01-02')
with open('scratch/lw/cards/LN-22.evidence.jsonl','w') as o:
    for r in recs: o.write(json.dumps(r,ensure_ascii=False)+'\n')
print(len(recs))
for r in recs: print(r['id'],r['kind'],r['quote'][:50].replace('\n',' '))
