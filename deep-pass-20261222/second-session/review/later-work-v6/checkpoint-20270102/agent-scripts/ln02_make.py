import json, sys
BASE='scratch/lw/files/'
A='07a5d6bf1772b8bda45418841945ae0aa63eabd3'; B='c511f0725f66723588ff2d5b137d4a99cb6f3aaa'
F='new/open-exploration-20261228/finster/'; P='new/paper-frontier/'
files={'spin':(A,F+'frontier28/spin/README.md'),'trace':(A,F+'frontier28/trace/README.md'),'tl':(A,F+'frontier28/trace/Transfer.lean'),
'comp':(A,F+'recovery29/compete/README.md'),'cl':(A,F+'recovery29/compete/Core.lean'),'jor':(A,F+'recovery29/jordan/README.md'),'jl':(A,F+'recovery29/jordan/Contact.lean'),
'r19':(B,P+'19/README.md'),'ax':(B,P+'19/Axis.md'),'lo':(B,P+'19/Loops.md'),'pr':(B,P+'19/Price.md'),'ho19':(B,P+'19/Handoff.md'),'so':(B,P+'19/Sources.md'),
'ext':(B,P+'19/Exterior.lean'),'r20':(B,P+'20/README.md'),'exc':(B,P+'20/Exclusion.md'),'cyl':(B,P+'20/Cylinder.md'),'str':(B,P+'20/Stripe.md'),'ho20':(B,P+'20/Handoff.md'),
'cyll':(B,P+'20/Cylinder.lean'),'sobl':(B,P+'20/Stripe.obl'),'aobl':(B,P+'19/Axis.obl')}
# key, start, end, kind, claim
R=[]
def r(k,s,e,kind,claim): R.append((k,s,e,kind,claim))
r('spin','**For $p_X\\le10^{-7}$,**','up to one common unitary**.','result','Study 186 states: under its split-shape law (1.4<=R<=1.6, 2<=r^2<=5/2, n<=p/250, E[Z|U,R,p,n]=0) and p<=1e-7, S+(7/172)T >= 47/2752 with equality exactly W or D up to a common unitary. Written proof with directed certificate, by the report.')
r('spin','The split limit is conservative.','a lone spectral label fails it.','status-or-limit','The conditional-centering restriction is real: a deterministic nonzero split at a lone spectral label fails it.')
r('spin','There is no angular test,','or reversal assumption on U.','result','Within those conditions no angular test, shared chart, finite support or independence of sizes and orientation is needed.')
r('spin','This closes the entire two-contact gap','without a separation assumption.','result','The collision of the two quadratic factors is handled with a Hermitian pencil, closing the two-contact gap without a separation assumption (by the report).')
r('spin','A strict defeat must have negative average R.','separate angle and radius marginals.','result','For splits up to p<=0.1 under the same conditional hypothesis a pairwise test R is given: L-.94 >= A^2 E R, a test on joint labels, not separate marginals.')
r('spin','No conditional means or spectral data are acquired by this test.','on arbitrary polarized split supports.','status-or-limit','The test acquires no data; the contact proof needs conditional centering, and those steps are unavailable on arbitrary polarized split supports.')
r('trace','Assume\n','E[Z\\mid U,R,p,q]=0.','supplied','Study 183 assumes conditionally centred block-diagonal splits with q<=p/250 and 0<=p<=.1.')
r('trace','No rotational uniformity,','particularly on the negative block.','status-or-limit','183 needs no rotational uniformity or finite support, but the split cone is a restriction, especially on the negative block.')
r('trace','**Crossing consequences.**','with equality only at W or D.','result','183: each of three listed alternative conditions (222 signed directions; a sign-probability condition; effective squared radii in [2,5/2] with a pair condition) proves the target with equality only at W or D.')
r('trace','This includes split supports meeting','within a common star.','result','In case 3 there is no polarization test; split supports meeting a continuous family of balanced partners are covered.')
r('trace','This is an analytical comparison','without an enacted sampling rule.','status-or-limit','183 compares declared independent populations and gives no enacted sampling rule.')
r('tl','theorem clip (C F x y v : ℝ)','F + max 0 (x+98/100*y) ≤ C := by','result','Lean file present (not rerun): the clipping step is a scalar inequality under stated bounds on v, y, floor and active inequality.')
r('comp','There are **no constraints on conditional means**','No pointwise upper bound on r is necessary.','result','Study 193 (one Clifford star, trace-four shapes, iid pair) removes the conditional-mean condition; splits may be coherent and deterministic given direction.')
r('comp','**Theorem.** When $K\\le2$, for $n=0$,','\\tag{1}\n$$','result','193 theorem: with K=E r^2<=2 and negative-block split n=0, L >= .14+1.72K-.66K^2+(.51-1.72d)V.')
r('comp','If also $d\\le .29$,','\\ge\\ .94+V/200 .\n$$','result','With also d=E(r-1)^2<=.29 and E n^2 <= E p^2/50000^2, L >= .94+V/200.')
r('comp','The unrestricted problem remains open.','need not reach the target at $K=5/2$.','open','193 states the unrestricted problem is open; the bound need not reach the target at K=5/2.')
r('comp','The principal obstruction to extending (2)','No new sampling or dynamical law was used.','status-or-limit','The obstruction to extending: incompatible stars have no common self-duality equation; no new sampling or dynamical law used.')
r('comp','Lean verifies scalar payments and the final bound.','The Clifford and measure arguments are written proofs.','status-or-limit','Lean covers only scalar steps; the Clifford and measure arguments are written proofs.')
r('jor','Then every site is balanced in a **single** Clifford star.','up to common unitary.','result','Study 192: with exact matrix contacts on W or D graph and enough balanced invertible anchors (four-clique for W; six sites or a stated alternative for D), every site lies in one Clifford star and L>=47/50 with equality only at W or D.')
r('jor','This is global in the unknown matrices,','stronger than equal root moduli.','status-or-limit','The result is global in the unknowns, claims no minimality of anchor counts, and needs exact matrix equations, stronger than equal root moduli.')
r('jor','**Joint price theorem, no graph assumed.**','at finite price if any nontrivial replacements have positive measure.','result','On a balanced Clifford star plus trace-four Hermitians on the signed planes of that star, replacing each plane-supported point by 2P_n never raises the price and lowers it strictly; no centering needed.')
r('jor','**Realized failure of unconditional balanced rigidity.**','zero compression to this plane.','countermodel','An explicit W configuration with two singular sites meets all contacts but is not forced to be balanced.')
r('jor','In both examples all prescribed products satisfy (J),','not used to infer a cheaper law.','countermodel','In the W and D examples all contacts hold while new spectra need not be balanced; their costs are excluded by the theorem and are no cheaper law.')
r('jor','The unresolved case still includes','without exact (J).','open','Unresolved: tuples with no balanced seed, and populations paying low price without exact contacts.')
r('jor','It requires the matrix residual','without a further payment.','status-or-limit','The approximate-row bound uses the matrix residual and cannot be put into a price bound without further payment.')
r('jl','theorem rankTwo (C Q m t : ℝ)','C ≥ t^2 := by nlinarith','result','Lean file present (not rerun): C>=t^2 from C=.86Q-.72m^2, m^2<=Q/2, t^2<=m^2.')
r('r19','**The geometric reduction.**','A single additional bit records it.','forced','19: on the active charge-zero graph any real four-dimensional controller must transport a complex structure up to sign, and some loop reverses orientation.')
r('r19','**The real minimum remains four or eight.**','remains eight.','open','19: the real minimum remains four or eight; no four-dimensional example or contradiction.')
r('r19','For a valid unknown controller admitting all its sign variants,','Sign-blind returns cannot solve this task.','result','Given a valid unknown controller with all sign variants, exact signed whole returns at grades 52 and 2 attain the joint minimum of 127 reads and 384 transitions (383 with a calibrated third station); sign-blind returns cannot solve it.')
r('r19','These are supplied binary tests.','execute a real quaternion.','status-or-limit','The native program tests are supplied binary tests; no physical return is acquired.')
r('ax','**Theorem 19.1.**','nonzero already on the 100-grade product.','result','Theorem 19.1: any real orthogonal 4-dim controller on 17 active charge-zero graph has complex structures J_t transported up to a flat sign character, which is nonzero.')
r('ax','**Theorem 19.2.**','with no assertion that any of these signatures extends.','result','Theorem 19.2: in 5,888 signatures with a rank-two factor, that factor can be replaced by fixed two-bit tags times signs, conditional on a global solution.')
r('ax','Only the mathematical controller contract of 17','would change the question.','supplied','Only the mathematical controller contract is used; spin projections are bookkeeping, not an installed physical reference.')
r('ax','Once a solution and its transported complex line have been fixed,','No observation of the endpoint can supply the missing bit.','forced','After a solution and line are fixed, one history bit is necessary and sufficient to keep orientation; the endpoint cannot supply it.')
r('pr','**Theorem 19.3.**','**196 and 184**.','result','Theorem 19.3: with a promised valid controller and all sign variants, exact recovery needs exactly 62 and 65 edge-map observations in tree gauges; 196 and 184 in unaligned frames.')
r('pr','No reset, issuance, comparator,','The raw problem has no finite solution at that interface.','supplied','Counting a move supplies no reset, comparator or reference; with projective outputs only, sign variants are never distinguished.')
r('pr','What is missing is a proof of infeasibility','the sharp acquisition count provides that.','open','Missing: infeasibility of residual quaternion equations or witnesses on both charges.')
r('lo','**Theorem 19.4.**','from whole maps of closed walks, based at one chosen grade per charge.','result','Theorem 19.4 concerns reconstructing the unknown active connection up to tree gauges from signed whole maps of closed walks at one grade per charge; the stated minima are attained simultaneously.')
r('lo','Access is an exact signed *map*','comes from different uncalibrated instruments.' if False else 'One frame per root is stable through all runs.','supplied','Supplied: exact signed map after a controlled sequence and one stable frame per root.')
r('lo','All observed walks here are scheduled in advance','No promise of autonomous selection is needed.','status-or-limit','The walks are scheduled in advance; no autonomous selection is claimed.')
r('so','A collapsed comparison can hide an intermediate distinction.','One extra bit solves this for every length.','result','An odd return and the empty history share an endpoint but differ in orientation under every common suffix; one extra bit repairs it, conditional on a four-dimensional realization.')
r('so','**The actual algorithm.** Using','on a hit the turn changes $t$ to $t+x$.' if False else 'Otherness is XOR here.','definition','The study grounds its case in what it calls the actual algorithm: eight ports, six installed lists, otherness as XOR.')
r('so','For a selected pair it gives actor $x$,','They carry no information about hidden signs.','definition','Here a selected pair gives an actor, a hit turns t to t+x, charge is preserved, and refused moves carry no information about hidden signs.')
r('so','**F12, declared cases.**','`covers` holds exactly when $w$ is in the row span of $R$.','result','Over the sign fibre of a fixed feasible connection, observing signed returns covers a transition exactly when its mask is in the row span of the walk masks (an exact linear form of the collision test).')
r('so','[19.4](Loops.md) also proves construction','Row span alone would never justify that step.','status-or-limit','Row span alone does not justify construction for arbitrary maps; 19.4 proves that separately.')
r('so','Here orthogonal real vector actions','or force a probability law.','supplied','Orthogonal actions and the negative square are supplied; the algorithm does not issue signed observations, install a reference, select an occurrence or force a probability law.')
r('so','Consequently the abelian-blind class restricts trivially','so this assignment gives positive return.','countermodel','The global signed-extension anomaly, restricted to these edge labels, gives positive return, so it does not transfer to the needed negative square.')
r('ho19','The results concern a common continuation','certify a physical reference.','status-or-limit','The results concern a common continuation on all admitted inputs; no source issued, no occurrence selected.')
r('ext','theorem orientation {α : Type}','¬ ∃ f : Nat → Bool, ∀ a, f (endpoint a) = bit a := by','result','Lean file present (not rerun): two histories with the same endpoint and opposite bit admit no decoder from the endpoint.')
r('r20','**A four-dimensional controller cannot use both','each passed the earlier cube test.','result','20.1: all 5,888 rank-two product signatures fail to extend, though each passed the cube test; computer-assisted, for the actual six mounted charts.')
r('r20','The **254 remaining records** are possibilities on the product.','or worldwide priority is asserted.','open','254 records remain as product possibilities; the minimum is still four or eight and no four-dimensional controller is asserted.')
r('r20','**Proof boundaries.** SAT,','are outside Lean.','status-or-limit','SAT, C++ row reduction, Boolean conversion and the geometric argument are outside Lean.')
r('exc','**Theorem 20.1 (computer assisted).**','with a single choice of side throughout.','result','Theorem 20.1: for the six mounted charts, a real orthogonal 4-dim controller with inverse transitions and negative squares has cross commutator matrices of rank at most one.')
r('exc','A bare reading that the two orders are opposite','would be circular.','forced','The bare fact that the two orders are opposite sees only the sum of the two spin bits, which is constant; inferring an instrument for the individual bits would be circular.')
r('exc','All 5,888 rejected signatures have product realizations before extension.','to reject at this level.','countermodel','Product consistency alone misses the obstruction; even direction and tetrahedron tests leave a candidate that only the phase test rejects.')
r('cyl','For fixed $d$ the right side $r$ is affine','since $2t=1$ has a solution modulo two.','result','Feasibility of the angle system is exactly: every integer dependency of A kills the right side mod 2; a binary kernel alone is unsound.')
r('str','**Theorem 20.2.**','**eight adaptive and thirteen fixed**.','result','Theorem 20.2: within the surviving product envelope (126 tables, 254 records), best worst-case one-bit query counts are 7 adaptive / 11 fixed for the cross table and 8 / 13 for the full record.')
r('str','This prices the exact finite family','for a possibly empty set of global controllers.','status-or-limit','The counts price a product envelope; the set of global controllers may be empty.')
r('str','Both orders in the original real problem','contains **zero bits** about this table.','forced','The central sign between the two orders carries zero bits about the cross table.')
r('str','A coherent instrument, an authentic source','have not been derived.','supplied','No coherent instrument, authentic source or noise law is derived.')
r('ho20','A supplied chart can name a branch.','absent from the common controller.','supplied','A supplied chart can name a branch; that name is not in the common controller.')
r('ho20','At each legal interchange, compare the two orders','Invertibility preserves the distinction.','forced','At each legal interchange the two orders end at the same grade but need different signed maps, and invertibility keeps them distinct after a common further operation.')
r('ho20','A device that only detects the real order minus','even after arbitrarily many repetitions.','forced','A detector of only the real order minus cannot implement the cross-bit oracle, however often repeated.')
r('ho20','A preliminary candidate screening routine','I discarded its rejections.','correction','The 20 session withdrew its own preliminary screening results because of a 32/64-bit flag mix.')
r('ho20','If the ranks are zero and one,','cannot supply that premise.','open','Open: control of the non-discrete second slot without a two-bit tag on the first.')
r('sobl','prove derive([reply,diag0,constant],direction)','refute derive([diag0,diag1,diag2,diag3,diag4,diag5,reply],payload)','result','Program file (not run): declares that the direction is derivable from reply, diag0 and constant, not from the six diagonals, and payload not from diagonals plus reply.')
r('aobl','refute derive([oldroot,fourleft],fourright)','prove derive([fourleft,satellite],fourright)','result','Program file (not run): declares that the old root plus four-step read does not determine the other sign, while adding the satellite reading does.')
kindmap={'spin':('report of a study','186 frontier28/spin'),'trace':('report of a study','183 frontier28/trace'),'tl':('Lean file','183 frontier28/trace'),
'comp':('report of a study','193 recovery29/compete'),'cl':('Lean file','193'),'jor':('report of a study','192 recovery29/jordan'),'jl':('Lean file','192 recovery29/jordan'),
'ext':('Lean file','paper-frontier/19'),'sobl':('program file','paper-frontier/20'),'aobl':('program file','paper-frontier/19')}
out=[];bad=0
for i,(k,s,e,kind,claim) in enumerate(R,1):
    c,p=files[k]; t=open(BASE+c+'/'+p,encoding='utf-8').read()
    a=t.find(s)
    if a<0: print('NOSTART',k,s);bad+=1;continue
    b=t.find(e,a)
    if b<0: print('NOEND',k,e);bad+=1;continue
    q=t[a:b+len(e)]
    sp,st=kindmap.get(k,('report of a study','paper-frontier/19' if p.startswith('new/paper-frontier/19') else 'paper-frontier/20'))
    if len(q)>900: print('LONG',i,k,len(q))
    out.append(dict(id=f'LN-02-{len(out)+1:03d}',quote=q,file=f'later/{c[:10]}/{p}',line=t[:a].count('\n')+1,date='not stated in the file',speaker=sp,claim=claim,study=st,kind=kind))
open('scratch/lw/cards/LN-02.evidence.jsonl','w').write(''.join(json.dumps(o,ensure_ascii=False)+'\n' for o in out))
print(len(out),bad)
for o in out: print(o['id'],o['study'],o['claim'][:60])
