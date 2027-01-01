"""Assemble the graph and offline interactive publication, separating source rows from proofs."""
import json, re, subprocess, hashlib
from pathlib import Path
def read(p): return json.loads(Path(p).read_text())
def dump(p,x):Path(p).write_text(json.dumps(x,indent=1,ensure_ascii=False)+'\n')
base="https://github.com/WILLxORxBILLY/obelisk-everything/blob/"
launch="698b9e129806a8346010fb2fbdc15400f938306c"
cons="d92abba426b55635cc47e15e88d22c280556e9bf"
main="243185caaf5a09a96cb0eba3c5782907bdcf5c40"
ind="a19407727e56bd635b50394c76cbb72261a7b83b"
pins=[
 (launch,"MASTER-HISTORICAL-COMPOSITION-20270101.md"),
 (ind,"ALL-HISTORICAL-RESULTS-COMPOSITION-INDEX-20270101.md"),
 ("890c6352db576f1aab60eb7d26f8902ce8afb84a","RESTORED-FOUNDATIONAL-CHARTER-20270101.md"),
 ("2a6cc702743860bab1e08c3130c63f59349935b9","UNPUBLISHED-THEOREM-REGISTER-20261231.md"),
 (main,"20261222-repo-obelisk-research-20261220/Top-25.md"),
 (main,"20261222-repo-obelisk-obl-foundations/obl-complete-edition/Complete.md"),
 ("a9267c36a5986ed997a1fc2a011e758469071bae","FEEDBACK-SUBSTRATE-SYNTHESIS-20270101.md"),
 ("5b8665fd407adf1ce37ad770f9785e6a4d4c3665","HOSTILE-FRONTIER-REFEREE-20270101.md")]
receipts=[]; cross={}
for sha,path in pins:
    if '/' not in path:path='new/joint-acquisition-frontier/'+path
    spec=sha+':'+path
    data=subprocess.check_output(['git','show',spec])
    lines=data.decode().splitlines()
    if sha==ind:
        cross={int(re.search(r'CSV data row (\d+)',l)[1]):i for i,l in enumerate(lines,1)
               if 'CSV data row ' in l}
    receipts.append(dict(url=base+sha+'/'+path,lines=len(lines),bytes=len(data),
        blob=subprocess.check_output(['git','rev-parse',spec],text=True).strip(),
        sha256=hashlib.sha256(data).hexdigest()))
assert len(cross)==301
dump('data/entry-pins.json',receipts)
data=read('history/checkpoint.json')
nodes=[];edges=[]
def node(id,title,statement,source='THEOREM.md',status='Written here'):
    nodes.append(dict(id=id,title=title,statement=statement,status=status,source=source))
def edge(a,b,typ,claim): edges.append(dict(zip(('from','to','type','claim'),(a,b,typ,claim))))
node('force','A collision forces refinement','Splitting classes by successors stabilizes at the coarsest record preserving all future colours. The maximum profiles per old fibre is the minimum supplement alphabet.')
node('orbit','Orbit and carrier theorem','For free finite case action, spectral command and colour tests yield blocks (|O|a, Na/|K|) by twisted stabilizer irreducibles of degree a. Exact D sums the first coordinates.')
node('price','Generation cancels the phase','The worst rank at b copies is max(1,ceil((1−ε)Qᵇ)) where Q=|G|/min N. This uses the full direct-sum output.')
node('quad','Quadratic future profile','For t+a·b and h shift axes, future labels number 2^(h+1). D=2^h(2^(j−s)+2^s) where j is the polar radical dimension on shifts and 2s the commutator rank there.')
node('matrix','Calibrated compass','Timelike angular ranks 5,10,14,17,19 become 20 with trace. On the three inverse columns, four observers, five and trace yield 1,4,8 classes.',base+cons+'/3-studies/memory-and-records/earlier/minimum-recovery/gravity/verify.py','Exact recomputation')
node('six','Four labels, dimension six','On the eight inverse-column preparations the nonlinear read t+ab and the a flip give the least panel (t+ab,b). Four scalar blocks plus M₂ require six dimensions.')
node('compatible','Reusing a contact code','The b shift is implementable on the six-grade contact code exactly at B(P,Q)=1 with all four cross entries equal. At rank six 51,840 of 129,600 placements pass on J6.','native/Theorem.md')
node('count','A counting obstruction','For the two-shift circuit wrapper D=20·2ⁿ+8·#SAT(F). Each cyclic service costs 20·2ⁿ. Unsigned D is 28·2ⁿ. Exact signed D is #P-complete under metric reductions.')
node('twist','The missing joint test','Fixed counts for all nonzero shifts together with the total leave one parameter, the number of zero maps. Each extra zero map reduces signed D by eight.')
node('hit','Nine gate histories','The 34-turn placement gives nine hit labels and entropy 5/2. Perfect leaked tags imply unavoidable half diamond distance 8/9 for the whole channel.','branches/Feedback.md')
node('cleanup','Seven safe labels','For the gate and panel service the finest safe exposed history has seven labels. One Toffoli attains this and affine operations alone permit at most five.','CLEANUP.md')
node('route','Common cleanup problem','Can the full routed F18 compiler erase all within-orbit tags without introducing another inaccessible tag using only its actual actor stock?','CLEANUP.md','Open')
node('mask','Joint mask sign decoding','At δ independent new masks and original rank h, the joint panel costs h−floor((w−δ−1)/2) ANDs at δ+1≤w<2h+δ. Repaired carrier dimension stays 2^t.','history/MaskSigns.md')
node('geometry','Distinct radial objectives','Combined entropy has global maximum at d=0,r²=1/2 with constant absolute conditional bias. Counted cancellation has d=6/7,r²=16/21.',base+'b672bc98c769fbef5eec3056d6d7aa177929dfd8/new/entropy-geometric-frontier-20261228/complement/Geometry.md','Read + scalar replay')
node('live','Productive continuation','In finite maximal-path semantics every run sees an event iff its avoiding paths cannot reach an original terminal or a cycle. Reapply from all reachable states for recurrence.')
node('prefix','Asymptotic complement','Uniform P equals its sequence double annihilator. The P vs NP separation would need an eventually invisible moving opposite pair.',base+cons+'/3-studies/obl-language/fundamental-9d56c052/lean/StandardComplexity.lean#L1406-L1458','Declaration read')
for folder in ('branches','history'):
    a=read(folder+'/graph.json')
    nodes+=a['nodes'];edges+=a['edges']

for line in """hist-dec12-F01 force shared-lemma Equality on fibres characterizes the coarsest sufficient record.
hist-F01 force implication Apply XOR saturation to differences of all pairs with unequal futures.
hist-F02 quad generalization Replace a linear detector with a nonlinear output whose first differences give all derivative coordinates.
hist-F04 quad instantiation For h=0 every input flip changes t+ab with probability 1 for t and 1/2 for each paired input. The entropy correction is m.
hist-11 orbit instantiation All pulled-back sharp tests remain sharp and the action on the final algebra is by automorphisms.
force orbit construction Fibre projectors are the diagonal corners after closing under all allowed translations.
orbit price implication Divide sector dimension by its regular multiplicity before maximizing.
br-packets price instantiation The packet construction applies to the measured direct sum, including its multiplicities.
hist-S1 price shared-lemma Partial trace multiplies the available output rank by at most the discarded dimension.
br-33 orbit shared-lemma Sharp pullbacks imply multiplicative-domain rigidity. Nonlinear profile corners need not be one Pauli span.
orbit quad instantiation The stabilizer is a hyperplane of the restricted polar radical or the whole radical.
quad six instantiation Take m=h=j=1 and s=0 on the inverse columns.
hist-dec12-F32 matrix instantiation Use the exact five timelike frames and append rest trace.
matrix six construction The inverse columns give the three-bit case bank before postprocessing.
compatible six construction Logical shifts on a common placed code supply the classical actions. A coherent lift remains an assumption.
br-46 compatible unresolved Can the available moving roles install the shortest fixed shifts without external constants?
orbit twist instantiation Only a full two-dimensional stabilizer carries the nontrivial commutator.
twist count implication Use the circuit output to select one of two balanced one-command menus.
price count instantiation All profile fibres have size four so the generating input can be pure.
prefix count unresolved A counting reduction supplies no sequence separating uniform P and NP.
hist-F06 prefix shared-lemma The same-formula criterion still requires a uniform separating family.
hist-C036 twist unresolved Higher cocycle response requires a separate test. Pair commutators need not see a three-loop sign.
br-44 hit construction Audit every actual hit of the placed word over all 32 leaf inputs.
hit orbit counterexample Fixed points invalidate regular multiplicity and give algebra dimension 13 instead of 18.
hit cleanup construction Keep exactly the orbit label while clearing the changing direction.
orbit cleanup shared-lemma The supported off-diagonal entries determine which labels must merge before discard.
cleanup route unresolved Compile conditional erasure with actual actors without leaking another record.
br-37 live resource Productive recurrence needs an extra condition excluding idle paths.
live route unresolved A finite cleanup word also needs an admitted schedule.
hist-masks mask construction Compare a sign on the old bank with signs for independent new masks.
hist-C034 mask generalization The old kernel bound is tightened by disjoint decoder ranges for distinct new linear answers.
mask quad shared-lemma Shared products are counted independently of the carrier. Both lower bounds use translation of collisions.
br-14 geometry instantiation The squared logarithmic midpoint in the upper return band is the counted value.
geometry matrix unresolved A matched radial statistic supplies neither a Jacobi response law nor calibrated volume.
hist-B03a route unresolved A permutation CNOT action cannot by itself supply nonlinear clean contact.
br-08 twist shared-lemma Binary endpoint equality alone does not test the relative sign of two ordered implementations.
br-critical quad counterexample The Pauli dimension rule on a single linear grade space cannot output six for the nonlinear experiment.""".splitlines():
    edge(*line.split(" ",3))
from wave import extend
extend(node,edge,base,cons)
ids={v['id'] for v in nodes}
assert len(ids)==len(nodes)
assert all(e['from'] in ids and e['to'] in ids for e in edges)
graph=dict(nodes=nodes,edges=edges)
dump('data/graph.json',graph)
rows=[]
for key in ('selected','programs','families','candidates'):
    for i,v in (enumerate(data[key],1) if key=='selected' else data[key].items()):
        rows.append(dict(id=key+' '+str(v.get('id',i)),title=v.get('title',v.get('section','')),
            statement=v.get('statement',v.get('formulation')),status='Historical · '+str(v.get('readiness',v.get('status',v.get('evidence','')))),
            source=v['source'] if 'source' in v else receipts[1]['url']+'#L'+str(cross[i])))
assert len(rows)==540
print(len(nodes),'graph nodes',len(edges),'links and',len(rows),'source rows')
if Path('template.html').exists():
    obj=json.dumps([graph,rows],ensure_ascii=False,separators=(',',':')).replace('</','<\\/')
    Path('atlas.html').write_text(Path('template.html').read_text().replace('/*DATA*/',obj))
