"""Merge audited dependencies. The atlas is self-contained."""
import json,graphlib
from pathlib import Path
def read(f):return json.loads(Path(f).read_text())
nodes=[];edges=[]
for path in ['../descent/graph.json','intake/graph.json','distance/graph.json','intake/late.json']:
    part=read(path)
    for v in part['nodes']:
        if not v['source'].startswith('http'):
            v['source']=str(Path(path).parent / v['source'])
            assert Path(v['source'].split('#')[0]).exists(),v
        nodes.append(v)
    edges.extend(part['edges'])
for line in """production|47 silent actors|Common positive production from the eight roots saturates the 88 shared charged labels. The 47 noncentral silent actors give all 63² nonzero singular probe pairs.|READER
marker|A returned marker|Two protected K² on different copies with the same address and involution cancel the marker exactly for every initial joint state.|READER
menu|Seven rows plus exchange|In the fixed silent linear menu seven rows and the whole exchange are necessary and sufficient for one hot ternary comparison.|READER
controller|Clean Boolean route|One live target, two immutable controls and ten constant lines have exact X, CX, CCX turn costs 1,7,11. Coherence requires a clean lift.|READER
odd|Odd-block reduction|Distance to separability across a fixed partition equals the fully separable distance on the odd blocks, for arbitrary logical input.|odd/README
depth|Entanglement depth two|Every encoded pure nonstabilizer is separable across every bipartition and has entanglement depth exactly two.|odd/README
helper|Odd helper ceiling|One odd helper block limits block-separable classical recovery to entanglement fidelity 1/16, sharp with sixteen messages.|odd/PHASE
groups|Every phase grouping|Helper recovery with neutral program capacity M Q has a piecewise linear fidelity frontier with slopes 1, 2c and 0 in units of 1/256, where c is the product of group balance probabilities.|RETURN
cross|Crossed comparisons|Matching the four repetitions in two different ways recovers the fourth power sum of every hot pair. One common matching gives its squared second moment.|CROSSED
witness|Separable envelope|Any independent repetitions of a fully separable preparation satisfy 2(T²−L)≤(1−T)², sharp for 1/2≤T≤1. With cold reads this detects every encoded pure nonstabilizer.|CROSSED
price|Unordered parity prices|The corrected December witness transfers to invariant crossed reads via the two reconstructed roots, including a bound against unpromised separable inputs.|CROSSED
four|First gap at four|For n independently phased terminals the optimal sharp quartet acceptance gap is (3ⁿ−3)/(4·8ⁿ), attained by local tests and a two-bit fold.|CROSSED
slots|Exchange count|Any nonzero sharp quartet gap requires 2n paired couplings if other gates preserve each individual cell phase. This many suffice.|READER
pool|Real pooling circuit|Matching opposite phase classes attains optimal unambiguous success and the minimum-error copy threshold to additive O(s), with polynomial-time synthesis for fixed group count s.|POOLING
token|Bare reference obstruction|An exactly returned finite marginal cannot distinguish a continuous bare orbit under a covariant instrument. Direct affine return estimation requires token mode eight.|TOKEN
binary|Residual ambiguity|All invariant pooled records on encoded pure states fix exactly the unordered two possibilities for the squared J96 mean. The entire binary dynamism range remains possible on the two axes.|DYNAMISM
calibration|Single-site repair|For separate terminal phases one calibrated real weight-two plane at a single terminal suffices to restore the ordered square with two preparations. Mode four modulo eight is necessary there.|DYNAMISM
motion|Conserving continuation|Three paired records identify the conserved squared coordinate via a Gram determinant without knowing the stop angle. All three are necessary in the unknown cosine menu.|DYNAMISM
resonance|Failure at a full period|Adding one admitted stopped case eliminates coverage even with the three Gram records. The two stabilizer axes demand opposite answers.|DYNAMISM
probe|Two interventions identify the response|A grade-3 quarter before one of two matched continuations gives G=(1−c)T. Positive G recovers both ordered squares and the multiplier without an external phase token.|DYNAMISM
drift|Drift collision|Unequal multipliers on the two axes can exactly mimic a different initial state. Two full Gram panels separate the coordinates if either responds.|DYNAMISM
next|Next experiment|Can interventions at the same port certify the required conserved coordinate and a quantitative displacement under unknown leakage and source drift?|README""".splitlines():
    i,t,s,p=line.split('|')
    nodes.append(dict(id='vi6-'+i,title=t,statement=s,source=p+'.md',status='Written argument with component controls' if i!='next' else 'Open'))
for row in """moment5 vi-moment implication The chart variance is the same normalized quartic.
vi-xi pv-plane construction Project the cold word budget after the one-copy phase average.
vi-xi pv-flat instantiation Average the nearest stabilizer mixture.
vi-address vi6-marker construction Use the identical involution on two selected inputs.
vi6-production vi6-menu construction Transport the protected row in both charts by the same words.
vi6-marker vi6-menu construction Read a paired character without preparing a marker eigenstate.
gate5 vi6-controller shared-lemma Search on the extensional action of turns on eight assignments.
lift5 vi6-controller obstruction Basis correctness alone does not imply a clean coherent control.
vi6-controller vi6-menu construction Evaluate the spectator correction by three Boolean products.
vi6-menu vi6-cross construction Apply commuting terminal comparisons on edges chosen by the force search.
vi-xi vi6-odd construction Pair away the even groups and keep one logical system per odd group.
vi6-odd vi6-depth implication Use the pairs and one singleton partition.
vi6-odd vi6-helper construction Reduce the odd cut to a logical Bell vector.
vi6-helper vi6-groups resource Different constraints on observation and spatial cuts restrict character recovery.
closing6-xii vi6-groups construction Split the program POVM into cosets and allocate the trace budget.
vi6-menu vi6-groups construction Exchange opposite active factors on the balanced sector.
vi-overlap vi6-cross instantiation Measure the quartic before discarding the odd-register structure.
vi6-cross vi6-witness implication Bound the singular-value sum for product mixtures.
pv-plane vi6-witness implication The cold budget leaves only the stabilizer lines.
vi6-witness vi6-price implication The reconstructed pair obeys the diamond bound.
vi-contrast vi6-price shared-lemma Convexity bounds the corrected deficit on the diamond.
pv-visibility vi6-four implication No invariant joint effect beats the balanced quartet gap.
vi6-cross vi6-four construction Choose the exchange matching by the relative sign record.
vi6-four vi6-slots resource Every differing term reverses every terminal sign.
pv-pool vi6-pool implication Compare matched mass and unrestricted trace distance.
vi6-four vi6-pool construction Replace the unique complementary pair by rank matching inside each fibre.
vi6-menu vi6-pool construction Correct the spectator exchange before routing a chosen path.
vi-loss vi6-token obstruction A fixed finite reference returned on the whole orbit cannot expose the eighth harmonic.
vi6-cross vi6-binary implication Two squared entries remain without orientation.
closing6-law vi6-binary instantiation Choose the actual energy generator J96.
vi6-binary vi6-calibration construction Orient one site with a mode-four token.
vi6-token vi6-calibration resource The expendable resource has a weaker return contract.
vi6-binary vi6-motion construction Compare fresh and advanced records before pooling.
vi6-motion vi6-resonance obstruction Resonant steps give a constant panel.
vi6-resonance vi6-probe construction Rotate the nonresponding coordinate into the exposed one by the issued h turn.
vi6-production vi6-probe construction The same generated h exchanges grades 96 and 99 in both charts.
vi6-probe vi6-drift obstruction Unequal gains imitate a false energy split.
vi6-drift vi6-next unresolved Two consistent readouts alone cannot exclude off-panel leakage.
vi6-resonance vi6-next unresolved Evidence of nonresonance must accompany a stationary read.
vi-noise vi6-next unresolved Correlated acquisition can invalidate the Gram product.
vi-chart vi6-next unresolved Simultaneous source identification is required.
closing6-port vi6-next construction A private intervention can localize the represented input at the claimed port.
closing6-history vi6-next obstruction Multiple compatible histories defeat inference from endpoints.
closing6-factory vi6-next unresolved A verified resource factory does not certify the same continuing source.
closing6-sums vi6-next unresolved Squared signed sums alone do not witness activation.
closing6-rank vi6-menu obstruction Restrict the rank lower bound to the declared linear reader menu.
closing6-trace vi6-odd unresolved Extending the tensor partial trace argument to fermionic cuts needs an algebra of permitted observations.
closing6-boundary vi6-helper unresolved A direct-sum sector count cannot be substituted for accessible coherent dimension.
closing6-past vi6-next unresolved Retention can change the conditional weight bank.
closing6-four vi6-next unresolved A static reader threshold alone does not imply persistence through actual advance.
closing6-block vi6-next unresolved A general selector cost would need more than disjoint forced cases.""".splitlines():
    a,b,t,c=row.split(' ',3)
    edges.append(dict(zip(('from','to','type','claim'),[a,b,t,c])))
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
    obj=[g,read('distance/visibility.json'),read('data/pool.json'),read('data/plan.json')['paths']]
    Path('atlas.html').write_text(Path('template.html').read_text().replace('/*DATA*/',json.dumps(obj,ensure_ascii=False,separators=(',',':')).replace('</','<\\/')))
