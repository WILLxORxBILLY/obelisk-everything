"""Merge the nine previous graphs and current provenances. Embed the atlas offline."""
from pathlib import Path
import json,graphlib
def read(p):return json.loads(Path(p).read_text())
nodes=[];edges=[]
for p in ['../returning/graph.json','intake/graph.json','calibration/graph.json','sharp/graph.json']:
    g=read(p)
    for n in g['nodes']:
        if not n['source'].startswith('http'):
            n['source']=str(Path(p).parent/n['source'])
            assert Path(n['source'].split('#')[0]).exists(),n
        nodes.append(n)
    edges.extend(g['edges'])
def add(k,t,s,p,status='Written proof with selected exact checks'):
    nodes.append(dict(id='x-'+k,title=t,statement=s,source=p,status=status))
add('miss','Rank selection by the issued signs','On sixteen equiprobable labels split into two equal groups the best Boolean decoder of a rank k target optimized over targets misses min(k,|8−k|,16−k) labels. Only rank eight is interior and exact.','RATE.md')
add('move','Moving cuts','Below half rank, the clean score forces at least [1−(k−1)ε](√(Dₖ/d)−√(1−h))²/2 leakage from every rank k projection into the complement of every output rank k projection, for ε<1/(n−1).','RATE.md')
add('middle','Joint rounding cost','At half rank with μ=n(f−b)>0 and ε<1/(n−1), the two leakage directions sum to at least min((1−(n−1)ε)/4,μ²/8).','RATE.md')
add('rate','Weighted oscillation','For d=2n, n≥3 and positive losses, the recursively weighted spectral gaps of a pulled-back observable contract by 1−Bₙ/Σw. The complete forgetting bound after t prescribed calls is d(Σw/w₁)exp(−tBₙ/Σw).','RATE.md')
add('power','The critical power is two','For fixed h and ε<1/7 in dimension sixteen, the worst uniform forgetting exponent has order (f−b)² as the guaranteed overlap approaches b from above.','RATE.md')
add('rows','Unaveraged tags','Row trace error ξ can be charged by subtracting kξ at rank k<8 and 16ξ at the middle, with the stated true and model balance checks. This is sufficient when all corrected losses stay positive.','RATE.md')
add('actual','A priced uncertainty box','At h≥.99, f≥.96, ε≤.01 and ξ≤.00001 the directed calculation gives 306178 completed calls sufficient at 1% half diamond error.','rates.json','Directed rational calculation')
add('guard','Conditional differences','Every one of thirty leaked parity slices spans the four shift directions with worst nonconstant Walsh magnitude 4 out of 8. Four seed bits and four change products are each necessary for this all-slice coverage in the stated menu.','GUARD.md')
add('act','Two actions in both charts','Six shared actors implement every address shift by two squared actions, minimal for this full command alphabet.','GUARD.md')
add('private','Independent shift after tagging','After private translation, conditional on one preselected seed parity, even orthogonal raw tags give complete error ≤16κᵗ where κ²=(1+ε)(1−3g/4), under per-branch balance and no additional return.','GUARD.md')
add('blind','Single-copy blind directions','A bias of operator defect one in any one of 120 skew grades agrees exactly with balance on all real symmetric single-copy effects.','BALANCE.md')
add('panel','Seventeen signed panels','Full single-output balance testing by commuting independent four-sign frames needs 17 settings, at least 15 phase sensitive. Both charts attain this.','BALANCE.md')
add('price','Fifty positive turns','At 17 panels using one real and one mixed installed frame, fresh starts in the stated F18 menu require at least 50 positive turns over the settings. Both charts attain equality.','BALANCE.md')
add('budget','From signs to a balance interval','For r branches and N independent fresh shots per setting per branch, simultaneous sign error √(2 log(510r/α)/N) costs at most √3825 times that in operator norm at risk α.','BALANCE.md')
add('flip','Perturb the unique free address','Changing a units of conditional weight onto the native seam yields flip probability a/12 in both sectors and a gap asymptotic to 6δ²/(2−6ε) at the transient boundary.','POWER.md')
add('saturate','Every input fills its sector','In a perfect complementary eight-to-eight transition at threshold, the pass block alone contributes at least (1−ε)/128 times the destination projection to every sector input.','POWER.md','Written operator proof')
add('match','Forward and backward matching','For an exactly surviving binary distinction over twelve calls at threshold, forward supports equal backward extreme eigenspaces on both sides of step 5→6 or step 11→12.','POWER.md','Written proof with rank checks')
add('all','Sharp power through both transitions','At every fixed admissible h and ε below 1/4, even at a tie, twelve calls contract trace distance by 1−K(h,ε)(f−B)² or better for some positive K. Worst call count at fixed small error is Θ((f−B)⁻²).','POWER.md','Written proof with finite mechanism checks')
add('next','An effective critical coefficient','Can forward and backward matching yield a computable quadratic coefficient through the transient threshold, including a tie with the complementary threshold?','HANDOFF.md','Open')
delta=read('intake/closing.json')['delta']
def peer(i,name,k,t,s):
    d=delta[i]
    p,=[v for v in d['paths'] if v.endswith('/'+name)]
    add(k,t,s,'https://github.com/WILLxORxBILLY/obelisk-everything/blob/'+d['new']+'/'+p,'Closing snapshot. Selected peer claim, no independent replay here.')
peer(3,'OUTSIDE.md','advance','Disclosure of a future bank','One advance bank bit can lower the changing dimension from 256 to 16 in the 39-press experiment. At 16 it is the unique successful binary disclosure up to relabeling.')
peer(3,'CAUSAL-FRONT.md','front','Where to count wires','With the extra binary intervention forcing direction in the acyclic model, the 270 late questions constrain capacity across the entire future boundary without locating individual wires.')
peer(8,'Memory.md','singleton','Delayed singleton','Under the fixed-grade zero-sum and simplex promise with h labels, unlimited classical retention and quantum dimension at least h−1 give minimax delayed equality error 1/(1+(h−1)²).')
peer(11,'CORE-XCI-SHARP-NOISE-EXPONENT.md','root','Sharp exchangeability loss','For 0<t≤1/10 an infinitely extendible source with diagnostic error t² stays at total variation distance at least t/3 from every mixture of the twelve cycle laws on two tables.')
peer(17,'REPORT-54.md','resident','Preservation by the other resident','In a live turn every grade pair that the changed resident stops distinguishing is distinguished by the acting resident before and after the turn.')
peer(18,'Rigidity.md','frame','Binary signature rigidity','In the calibrated frame model, pairwise distinct slot signatures for every frame are equivalent to reconstruction of the full ordered frame, precisely when the kernel avoids nonzero primal and dual pairs with zero pairing.')
for row in """ix-next x-sharp-threshold implication Resolve the two-group question with mixed tags and a defect budget.
ix-angle x-middle shared-lemma Charge both principal-angle loss and wrong support to one budget.
ix-projection x-miss construction Count every corner of the repeated block.
x-head-tags x-sharp-threshold instantiation Recover the exact IX criterion at zero defect.
x-head-joint x-cal-margin construction Invert the old test to a positive score margin.
x-head-cut x-front construction Change the intervention to locate a capacity constraint.
x-head-wire x-advance resource Compare what advance information reaches each cut.
x-head-rigid x-blind unresolved A finite button test alone gives no measurement of the processor output.
x-head-supply x-guard unresolved Independent fresh signs still require physical supply.
x-head-hidden x-budget unresolved A positive instrument and access to its output are separate premises.
x-root x-rows unresolved Two-table TV control does not bound conditional quantum tag drift.
x-resident x-private unresolved Isolate the acting resident before claiming the parity is the only returning record.
x-advance x-private countermodel Advance bank disclosure illustrates the danger of routing an additional selection bit in a different experiment.
x-front x-rows unresolved Identify the entire return boundary before bounding row errors.
x-singleton x-rate unresolved A delayed query with uncharged classical memory cannot certify complete forgetting.
x-frame x-panel unresolved Extend the calibration law from binary slot signatures to signed output effects.
x-miss x-move implication Concavity extends the integer miss count to fractional responses.
x-miss x-middle construction Only the half cut needs an overlap argument.
x-move x-rate implication Set the off-center weight differences.
x-middle x-rate implication Set the central loss and solve backward.
x-rate x-power implication Uniform lower bound on the exponent.
x-sharp-slow x-power counterexample Rule out every smaller critical power.
x-rate x-rows resource Pay for drift inside each group.
x-rows x-actual instantiation Evaluate the uncertainty box by rational enclosures.
x-cal-mean x-rows construction Private averaging removes within-group variation.
x-cal-noisy x-rate construction Convert joint confidence margins by the endpoint ratio bound.
ix-nonlinear x-guard construction A returned seed comparison breaks the previous three-bit design on every slice.
x-guard x-act construction Compile the selected shifts into issued grades.
x-guard x-private implication Square the maximal conditional Walsh ratio.
x-act x-private resource Charge four more positive pulses for private dispatch.
x-blind x-panel counterexample Real effects alone miss a unit defect.
x-panel x-price construction Optimize the two installed frames.
x-panel x-budget construction Estimate every signed mean.
x-budget x-actual resource Independently charge the operator defect interval.
x-price x-budget resource Pay 50 turns per branch and repetition.
x-sharp-transient x-flip construction Spend a small amount of allowed weight on the native address whose destination changes.
x-sharp-threshold x-saturate implication Equality in both principal-frame inequalities fixes every input weight.
x-saturate x-match implication Fill the true supports when enlarged backward spaces reach full rank.
x-match x-all implication Matching prevents square-root losses when bounding projection leakage.
x-sharp-slow x-all counterexample The two-plane family caps the complementary exponent.
x-flip x-all counterexample The perturbed incidence table caps the transient exponent.
x-middle x-all shared-lemma Transfer the clean projection by the square-root miss triangle.
x-power x-all instantiation Compare the explicit weighted bound in the small defect subregion.
x-sharp-robust x-next unresolved Replace the very conservative explicit gap.
x-all x-next unresolved Quantify the matching and spectral constants.""".splitlines():
    a,b,k,c=row.split(' ',3)
    edges.append(dict(zip(['from','to','type','claim'],(a,b,k,c))))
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
if Path('plates.html').exists():
    t=Path('../reference/template.html').read_text()
    top=t[:t.index('<section>')].replace('Obelisk VI · Reading a hidden phase','Obelisk X · Stability under feedback').replace('Master VI','Master X').replace('Observation before decoding','Quantitative mixing')
    gr=t[t.index('<section hidden><h1>Follow'):t.index('const [graph,')].replace('JAN 02 2027','JAN 02 2027')
    lib=t[t.index('const $='):t.index(";['Orbit'")]
    tail=t[t.index('function button(n)'):t.index('for(let [id,fn]')].replace('six Master','ten Master')
    data=json.dumps([g,dict(guard=read("data/guard.json"),ranks=read("data/ranks.json"),balance=read("data/balance.json"),rates=read("rates.json"))],ensure_ascii=False,separators=(',',':')).replace('</','<\\/')
    a,b=Path('plates.html').read_text().split('<!--script-->')
    Path('atlas.html').write_text(top+a+gr+'const [graph,schedule]='+data+';\n'+lib+tail+b+t[t.index('</script>'):])
