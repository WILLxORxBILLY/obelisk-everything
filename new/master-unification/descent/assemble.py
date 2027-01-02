"""Merge existing source graphs. The atlas embeds only the finite controls it uses."""
import json,graphlib
from pathlib import Path
def read(f):return json.loads(Path(f).read_text())
nodes=[];edges=[]
for folder in ['../quaternion','relative','source','intake']:
    part=read(folder+'/graph.json')
    for v in part['nodes']:
        if not v['source'].startswith('http'):
            v['source']=folder+'/'+v['source']
            assert Path(v['source'].split('#')[0]).exists(),v
        nodes.append(v)
    edges.extend(part['edges'])
def add(i,title,s,path='MACHINE.md',e='Written proof and finite controls'):
    nodes.append(dict(id=i,title=title,statement=s,source=path,status=e))
def edge(r):
    a,b,t,c=r.split(' ',3)
    edges.append(dict(zip(('from','to','type','claim'),[a,b,t,c])))
for row in """least5|Least local cancellation|Two disjoint lines per component force a minimum 5+5 circuit without prescribing the read rank.|CORE
stock5|The missing seed|The two local stocks produce exactly twenty actors. One mixed seed completes the bank.|CORE
radius5|Two counts identify a chart|Four weight records or two hot pair radii are optimal for equality to one known chart.|CORE
ports5|Projective ambiguity|One common labelled line needs at least 1,440 real or 7,200 rational variants per split.|PORTS
gate5|Local synthesis|The two single-cell encodings have optimal Toffoli costs eleven and thirteen.|PORTS
lift5|Coherence condition|Basis and plus-input correctness force a constant environment on the logical sector.|PORTS
root5|Which terms disappear|The spin half-class loses exactly the 100 hidden directions on subtracting the first block Pontryagin class.|SPIN
transfer5|Mixed scalar pentagon|The minimum class extends over G and all signed frame automorphisms with the chart exchange sign.|SPIN
sign5|One necessary sign|A sign per actor fails. The transported support has 12,096 positions with local conjugation or 24,192 with ordinary coefficients.|SPIN
writer5|One twelve-key menu|A signed frame robust to two row losses and a reversible charge writer need twelve common keys.|JOINT
log5|Cost of a failed write|At nondegenerate rank r, fault-transparent logging without rereads must distinguish all clean inputs.|JOINT
repair5|The price of a reread|The twelve-step program needs exactly 12, 5 or 4 linear log bits with 0, 1 or 2 trusted rereads.|JOINT
rectangle5|The hidden rectangle|Each mixed native move pulls sixteen hidden grades into the initial panel. On rank-one corners the least squared gain is a²b².|CORNER
adaptive5|Sharp adaptive tomography|One adaptive mixed move attains minimax gain 8/25. Six entries determine every pure target and nine every corner density after the initial panel.|CORNER
fixed5|Fixed versus adaptive|Three additional fixed elementary settings are necessary and sufficient for pure targets and four for arbitrary pure-marginal corner densities.|CORNER
moment5|Exact radius variance|Averaging over all charts gives mean 5/9 and variance (S−5/3)/54 from the fourth moment of the signed expectations.|ENTROPY
entropy5|Two entropy extrema|The mean marginal spectral entropy has minimum 4/9 exactly on stabilizer lines and maximum H(5/9) exactly on flat lines.|ENTROPY
drift5|One turn of averaging|Averaging all 120 turns multiplies the centered squared marginal radius by 2/5 at every pure ray.|ENTROPY
uniform5|Uniform noisy inversion|Choosing the shortest predicted marginal forces squared radius at most 17/25. The trace uncertainty is linear in the scalar error, optimal in order.|STABILITY
depth5|Original-eight depth|With original actors only, a single adaptive extra setting needs depth two. Depth one leaves 4,272 finite records.|CORNER""".splitlines():
    i,title,s,p=row.split('|')
    add(i,title,s,p+'.md')
q=read('intake/closing.json')
url='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'
for row in """9|Closed norm routes|The rational and dyadic six-prime panels take 20 and 22 closed F18 slots in their one-sensor model.
10|Masked output guard|Reusing comparisons gives 15 products under the six-borrow height-bank architecture.
13|Moving read dual|Overlap parity in the supplied ten masks recovers the commutator. No phase reference follows.
14|Counted crossing|At the historical normalized crossing the record variance is 5/21 and squared radius 16/21.
15|Marginal strata|The quaternion-amplitude pure fibre has dimensions 10, 6, 3 at radius zero, interior and one.
17|Noninvertible path|A fixed modular example has a dimension-27 self-dual simple object with no nonidentity invertible charges.
18|Affine feedback|At m binary affine reports with one false bit, feedback ties the fixed capacity exactly for m at least 2^a−a−1 where a is the bit length of m.
20|Recipient loops|Quotient by direct reversals and independent triangular returns leaves two loop classes on the original eight.
23|Correction schedules|Exactly 68,096 ordered schedules of 191,102,976 pass the given six-check noisy flag contract.
24|Two residents|On the specified two unilateral returns a common ten-case geometry exists uniquely on a hit and fails on silence.""".splitlines():
    i,title,s=row.split('|');p=q[int(i)-1]
    add('late5-'+i,title,s,url+p['tip']+'/'+p['selected'],'Peer statement, selective reading')
add('uda5','Full-rank inverse','The initial panel determines a pure state even among mixed competitors exactly for invertible quaternion amplitudes.',url+q[7]['tip']+'/new/quaternionic-descent/COMMON.md','Peer theorem, proof reproduced')
add('next5','Uniform noisy inversion','What is the sharp trace-distance modulus for a pure target against mixed competitors under a finite noisy panel and adaptive choice?', 'README.md','Open interface')
for r in """iv5core least5 shared-lemma Replace the target binary form by a disjoint-contact test on every component.
least5 stock5 construction An edge acts as a transposition within its own block.
least5 ports5 construction Realize each edge by its two fixed points.
stock5 gate5 construction Use the computed native transition table as the gate alphabet.
gate5 lift5 unresolved The live word does not certify a clean environment.
late5-13 root5 shared-lemma The spin monomial model has the same overlap parity.
late5-14 radius5 obstruction A single hot-pair radius of the unweighted ten cannot equal the counted crossing.
least5 radius5 construction Test weights and intersections on moving supports.
least5 root5 construction Position characters supply the ten sign lines of the spin model.
rv-cells root5 implication The extremal moment proof gives sharpness of the spin construction.
root5 transfer5 construction Pull back a half of the twisted transfer from the doubled compact group.
rv-exchange transfer5 instantiation The explicit exchange tests the two-element restriction.
transfer5 sign5 obstruction A loop exchanging blocks must negate the minimum class.
radius5 sign5 resource The counts separate all supports under continuations but leave the orientation invisible.
iv5signed writer5 resource Robust signed observation forces distance three.
sv-joint writer5 construction Search jointly for a polar code and a dirty-marker program.
writer5 repair5 construction Locate the corrupted command and compute its polar discrepancy.
sv-arf log5 shared-lemma Full polar rank detects hidden input differences.
log5 repair5 obstruction Arbitrary initial marker hides the clean answer.
late5-18 repair5 shared-lemma Disjoint error images force a packing constraint.
late5-15 uda5 instantiation Realize both cells on matrices with a quaternion singular value decomposition.
uda5 rectangle5 construction Reduce the exceptional fibre to a real four-dimensional corner.
to4-split rectangle5 instantiation Pull back the local product panel by actual produced actors.
rectangle5 adaptive5 implication Choose two largest and one smallest marginal components.
rectangle5 fixed5 implication Use the two independent rotation rows or the entire linear corner.
adaptive5 depth5 resource Reprice the strongest feedback when only eight actors are available.
drift5 uniform5 implication Remove the twenty local stays and minimize a predicted marginal norm.
uda5 uniform5 construction The commutator gap controls both residual and cross terms after filtering.
uniform5 next5 unresolved Sharp constants and imprecise pulses remain open.
adaptive5 next5 unresolved The singular-value guarantee conditions on exactly known marginals.
root5 moment5 construction The detected singular positions form the incidence matrix for the squared radii.
late5-15 moment5 shared-lemma Sum ten marginal squares using equality of the two sides.
moment5 entropy5 implication Expand spectral entropy as a power series in squared radius.
moment5 drift5 shared-lemma The projector identity controls the comparison matrix on squared expectations.
entropy5 adaptive5 resource The stabilizer rays maximize the fraction of charts requiring a repair.
fixed5 next5 unresolved Exact uniqueness alone does not give the best noisy inverse.
sv-stop next5 unresolved A usable device needs an observation model and a bound on interrupted histories.""".splitlines():edge(r)
ids={v['id'] for v in nodes}
assert len(ids)==len(nodes)
sort=graphlib.TopologicalSorter()
for a in ids:sort.add(a)
for e in edges:
    assert e['from'] in ids and e['to'] in ids,e
    sort.add(e['to'],e['from'])
level={}
for v in sort.static_order():level[v]=max([0]+[1+level[e['from']] for e in edges if e['to']==v])
g=dict(nodes=nodes,edges=edges,level=dict(sorted(level.items())))
Path('graph.json').write_text(json.dumps(g,indent=1,ensure_ascii=False)+'\n')
print(len(nodes),'statements',len(edges),'typed links, acyclic, longest path',max(level.values()))
if Path('template.html').exists():
    m=read('data/bank.json')
    obj=[g,read('data/orbit.json'),{k:m[k] for k in ['Y','actors']},read('data/joint/fault.json'),read('data/logic.json')['gates']]
    Path('atlas.html').write_text(Path('template.html').read_text().replace('/*DATA*/',json.dumps(obj,ensure_ascii=False,separators=(',',':')).replace('</','<\\/')))
