"""Regenerate pinned intake and verify source extracts in a complete local repository."""
import hashlib, json, subprocess as sp, sys, re
from pathlib import Path
assert __debug__
def git(*a):
    return sp.check_output(['git',*a])
def refs(p):
    rows=[line.split() for line in Path(p).read_text().splitlines()]
    d={k:v for v,k in rows}
    assert len(d)==len(rows) and all(re.fullmatch('[0-9a-f]{40}',v) for v in d.values())
    return d
a=refs('../../reference/intake/closing.tsv')
b=refs('refs.tsv')
assert a.keys()==b.keys()
changes=[]
for k,t in sorted(b.items()):
    assert git('cat-file','-t',t)==b'commit\n'
    if t==a[k]:continue
    changes.append(dict(head=k,old=a[k],new=t,
        commits=sorted(git('rev-list',a[k]+'..'+t).decode().splitlines()),
        paths=sorted(git('diff','--no-renames','--name-only','-z',a[k],t).decode().rstrip('\0').split('\0')),
        subject=git('log','-1','--format=%s',t).decode().strip()))
print('heads',len(b),'changed',len(changes),'distinct commits',len({x for c in changes for x in c['commits']}),'net paths by head',sum(len(c['paths']) for c in changes))
def check(p,d):
    s=json.dumps(d,ensure_ascii=False,indent=1)+'\n'
    if sys.argv[1:]==['--write']:Path(p).write_text(s)
    assert Path(p).read_text()==s
check('changes.json',changes)
url='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'
nodes=[];edges=[];scope=set();pins=[]
def add(i,title,s,path,e):
    nodes.append(dict(id='vii-head-'+i,title=title,statement=s,source=path,status=e))
for row in """0 10 10 19|save|Collection boundary|The save note distinguishes 18 January records added here from six large archives specifically excluded by the reporting session.
1 0 488 496|reading|Reading cuts|In the Ellis meeting model separation persists until contact. The report counts all 48,238 nearby cases as linked without an intervening reading.
2 0 247 257|rings|Unoriented sign tables|At one nonzero magnitude on four ways the 64 sign tables divide into 16 of signature one against three and 48 of signature two against two.
3 0 11 14|rounds|Finite rounds and drift|Lincoln reports leading relative growth exp((e₁²−e₂²)T/(2n)) for unequal energies under 1+A/n, with numerical checks only.
4 0 1 10|archive|Redacted archive|The peer manifest records 2,010 archived files and 668 redacted ones. Exact archived bytes and original local bytes are different claims.
5 0 1371 1374|force|Current force instruction|The updated algorithm requires a joint question and a least witness for collision. Both is a determined status of the fibre even though the value is free.
6 0 3129 3131|choice|Selection premise|Under the reported additional pair-local premise P2 and named decisions every positive comparison fires. Anonymity by itself permits stopping after considering other residents.
7 4 5 10|sign|Contact order|Under the step 35 independent-contact convention a negative order sign is possible exactly at one shared port.
8 0 12 15|reader|Version audit|The second deep-pass reports 4,034 file versions with new content and explicitly leaves execution status to the sources.
9 2 5 11|custody|Equal numbers, different operands|At the specified stationary overflow cut, r independent walks require F₅₀₀₀₀₀ raised to r retrospective labels when every adoption question remains legal.
10 1 5 15|radius|One population|Under the normalized no-negative-split convention with E R²≤2 the W law is reported uniquely optimal up to unitary for κ between 1/26 and 11/76. The unrestricted crossing remains open.
11 5 15 36|cut|Terminal process bound|For independent random grade masks and rotation words between two or more slots, the terminal pass p obeys F≤p≤F+κ(1−F), with F the process Choi overlap and κ the largest nonzero-grade transport probability.
11 4 15 25|contact|Command evidence|In the private two-route screen, the signed score averaged with the indicator of a physical record event equals the auxiliary probability of that record and all correct grade labels.
11 9 30 31|spare|Substitution outside a cut|Replacing an unobserved component by an isomorphic memory-bearing realization preserves all accessible joint states for every adaptive tester confined to the same cuts.
12 0 5 9|calendar|Disclosure calendar|With m independent commissioned masks independent also of the sensor, public calendar and B disjoint disclosure intervals at maximum, worst-case cost including return is 2(m+B) F18 turns.
13 11 1 5|discovery|Repeated fixed panels|For exact fixed reads on the unchanged 4,320-state bank, six of 5,806,080 minimum 38-reading panels attain 55 original turns.
14 0 3 8|charge|Class decision|For independent copies of an unknown real stabilizer or flat ray, the minimax success is one half through three copies and 17/24 at four.
15 2 5 13|encounter|Unaligned reports|A positive turn can yield an assembled five-bit report that never jointly held. Initial and terminal charts, counts and future grade answers can still fail to decide its occurrence.
16 5 3 15|sender|Localization on a remainder|Under exact service and recovery for two writes, the binary space of sender Pauli labels localized to error below 1/(6√3) has maximum dimension four.
17 5 16 21|locality|Continuous masked dynamics|A Hamiltonian sum of proper-support terms preserving every masked state inside the mask for every time has zero logical generator modulo scalars. Interaction order n suffices for nontrivial flow.
17 9 20 40|gauge|The parity frequency law|For the n odd same-grade additive motion, the relative logical phase factor equals the mean of exp(−2i∑tᵢτᵢ) on the product-positive sign sector.
17 9 51 64|defect|F09 compressed return|Under same-grade additive evolution a reset between forward and reverse loses the fraction one minus the squared modulus of the parity mean on off-diagonal blocks.
18 2 66 76|grams|Ordered squares|Under a matched multiplier on fresh and grade-3-turned inputs, a positive G=2T−R−R′ gives u²=T(T−R′)/G. A full period can conceal the ordering.
19 7 3 9|dynamic|One nonlinear write|On a grade triple, turning 0 into 1 updates the 1,2 comparison by the product of the two incident comparisons. Parity-only circuits fail the rectangle test.
20 3 3 9|braid|Vacuum refinement|For the nine-strand Fibonacci incidence and represented common-cell inclusion, the claimed full overlap index is six for all constituent sorting braids. Independent expert review is pending.
21 21 11 21|recurrence|Fair recurrence|On an exhaustive finite evasion graph an infinite path satisfying the given trigger-response fairness conditions exists iff a reachable nonempty closed walk meets all triggered responses.
22 10 3 11|onset|Local onset|An actual anonymous outgoing crossing from the cube is first exactly when its sole possible predecessor seam B,C,B is absent in the given shape model.
23 2 3 11|guard|Continuous third contact|Given the specified continuous spectator hit throughout a six-hit return, exactly two extra hits suffice and are needed to open the new encounter in that model.
24 0 3 7|round|Integral spin tags|A real orthogonal four-dimensional solution on the six mounted charts permits replacement of one quaternion factor by signed units with two tag bits per actor on charge zero.
25 16 5 13|nullity|Physical cost of a turn|With one inaccessible endpoint and the stated adaptive fermionic operations, minimum pure fixed-parity resource nullity equals the number of available singleton images no longer signed singletons.
26 1 3 8|loaded|Loaded and unloaded turns|The supplied loaded K chart templates use a clean 29th site, with nine CCX and 115 expanded two-ion gates in each loader or unloader. These are circuit counts.
27 4 3 13|binary|Binary independence|For the specified passive density sensor on even size n≥4, the last independent order mod two is n−max(2,(b−1)/2) for b the odd part. Binary failure alone cannot bound rational recovery above.
28 2 7 17|edit|Passivity from integer edits|On the given finite charged path, absence of a profitable integer insertion or removal characterizes the selected half-filled vacuum among normalized positive states.""".splitlines():
    spec,i,t,s=row.split('|')
    h,j,lo,hi=map(int,spec.split())
    c=changes[h]
    path=[p for p in c['paths'] if p.endswith(('.md','.tex'))][j]
    text=git('show',c['new']+':'+path)
    lines=text.decode().splitlines()
    assert 1<=lo<=hi<=len(lines),(h,j,len(lines))
    extract='\n'.join(lines[lo-1:hi]).encode()
    pins.append(dict(id='vii-head-'+i,head=c['head'],commit=c['new'],path=path,first=lo,last=hi,sha256=hashlib.sha256(text).hexdigest(),excerpt_sha256=hashlib.sha256(extract).hexdigest()))
    scope.add(c['head'])
    kind='Peer statement at selected passage. No independent full replay.'
    if i in ('archive','save','reader'):kind='Peer provenance statement, no independent manuscript audit.'
    if i=='grams':kind='Previous Master VI claim. Explicit assumptions retained.'
    add(i,t,s,url+c['new']+'/'+path+'#L'+str(lo)+'-L'+str(hi),kind)
assert scope=={c['head'] for c in changes}
check('pins.json',pins)
for row in """collision|The unobserved sector|At the same angle a single-site advance and a transported all-share binary advance have identical hot Gram records in both panels.
score|A complete sector test|For arbitrary common gauge-conditioned angles, the sum of proper mixed paired moments on the two advanced panels is T times one minus the squared modulus of the mean sector phase. At T>0 zero certifies a single masked endpoint unitary.
gap|Sharp additive leakage|For fixed c in the additive model the least fractional leakage is 1−c²−(1−abs(c)^(2/n))ⁿ. The maximum is 1−c².
shortcut|The bounded additional read|With T>0 and the same sector-controlled law on both panels, one sum of full relative-sign product means W gives Δ=1−((R+R′−T)/T)²−W/T without new measurement layouts.
tariff|Exact distance to the mask|For pure inputs the minimum trace distance is the mean geometric median cost of the sector phases times √(1−u²)/2. Both variance bounds are sharp.""".splitlines():
    i,t,s=row.split('|')
    add(i,t,s,'LEAKAGE.md','Written theorem. Integer, native and Lean component checks.')
for row in """grams collision obstruction The observed ordered square does not certify the physical generator.
gauge collision construction Use one nonzero site weight and compare with the logical motion.
locality collision obstruction Equality of the endpoints at isolated times does not imply a mask-preserving flow.
collision score construction Reuse the paired relative sign bit and the hot read before deleting the mixed products.
force score instantiation Retain the joint question at the two advanced panels and challenge it on one-bin alternatives.
score gap implication Evaluate the characteristic function on additive angles and optimize at fixed real part.
score shortcut construction Restore the one omitted all-site sign bin and subtract the hot contribution.
defect shortcut instantiation Read the independently reset compression defect before calling any reverse.
score tariff implication Translate squared coherence loss into sharp trace-distance bounds.
spare cut unresolved The process result concerns exposed cuts only. An intermediate identity question needs an additional physical interface.
cut collision unresolved Supplying a tested input port does not certify an untested downstream operation.
contact onset unresolved A calibrated successful contact alone does not establish a first contact.
encounter grams obstruction Separately assembled records need alignment to a common source law.
custody spare shared-lemma Numerical equality of visible outcomes is compatible with different physical histories.
choice recurrence unresolved Fairness of a continuing execution needs more than equivariance at one cut.
guard contact unresolved The same spectator must persist between tested contacts.
reading guard unresolved Existence of chains of earlier contacts does not force a persistent current guard.
calendar grams resource Pricing a disclosure calendar needs specified release times in addition to the panel order.
charge grams unresolved A class decision on bare inputs is different from a masked motion experiment.
discovery grams unresolved Fixed unchanged-state reads do not license replacement by sequential observations of changing copies.
loaded contact unresolved Loaded routing gates need experimental evidence that the same port was used.
sender cut unresolved Localization of chosen Pauli labels on a remainder alone does not imply full port localization.
rounds grams obstruction A fixed response coefficient cannot be inferred solely from a numerical step rule.
dynamic force instantiation Rectangle parity supplies a concrete separating test for the missing product.
archive reader unresolved Saved transcripts alone do not provide replayed checks.
save reader unresolved The scope excludes the unpublished large archives.""".splitlines():
    a1,b1,kind,reason=row.split(' ',3)
    edges.append(dict(zip(('from','to','type','claim'),['vii-head-'+a1,'vii-head-'+b1,kind,reason])))
ids={v['id'] for v in nodes}
assert len(ids)==len(nodes) and all(e[k] in ids for k in ('from','to') for e in edges)
check('graph.json',dict(nodes=nodes,edges=edges))
print(len(pins),'pinned passages,',len(nodes),'statements,',len(edges),'typed links, every moved head represented')
