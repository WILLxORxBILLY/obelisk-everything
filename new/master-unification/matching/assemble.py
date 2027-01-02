"""Merge the ten previous graphs and current provenances. Embed the atlas offline."""
from pathlib import Path
import json,graphlib
def read(p):return json.loads(Path(p).read_text())
nodes=[];edges=[]
for p in ['../stability/graph.json','intake/graph.json','boundary/graph.json']:
    g=read(p)
    for n in g['nodes']:
        if not n['source'].startswith('http'):
            n['source']=str(Path(p).parent/n['source'])
            assert Path(n['source'].split('#')[0]).exists(),n
        nodes.append(n)
    edges.extend(g['edges'])
def add(i,t,s,f,status='Written proof and selected exact controls'):
    nodes.append(dict(id='xi-'+i,title=t,statement=s,source=f,status=status))
def calc(i,t,s):add(i,t,s,'COEFFICIENT.md')
def wire(i,t,s):add(i,t,s,'WIRE.md')
def source(i,t,s):add(i,t,s,'SOURCE.md')
calc('cap','The price of one missing line','For an output of rank p the first omitted eigenvalue across the two conditional images is at most leakage/gₚ when keeping 2p−1+[p=8] lines.')
calc('floor','Forward floor','After any five performed calls in the high-score contract the sixth largest eigenvalue of every output is at least the explicit product L.')
calc('six','Transient charge','On matched sixes the larger projection leak is at least g₆ J δ². The eleven retained lines in each group give an invertible square map on their span.')
calc('surplus','Minimum joint rank repair','The two surplus bits do not individually tell whether the rank sum exceeds twelve. One product and one retained bit are optimal in that binary menu.')
calc('grow','Four backward payments','Above total twelve, successive backward thresholds with ratios r₄,r₃,r₂,r₁ force complementary eights. Four steps are necessary in the sum-only relaxation.')
add('fill','Delete two ranks','At complementary eights with both leakages ≤t², t≤2⁻¹⁵ and f≥b, the excess f−b is at most 4t. Each six-dimensional subprojection puts at least 1/100 times identity on its output sector.','FILL.md')
calc('rate','Explicit quadratic coefficient','Under the two-group cut twelve calls contract trace distance by 1−Kδ² or better with K=L a₆ g₆ J, including the tied threshold. The complete replacement prefactor is sixteen.')
add('tie','Rational check at the crossing','At ε=163/768 and c=221/605, b=√(2/3+ε)=15/16. For the two indicated margins .001 and .0005 the directed gaps have exact ratio four.','data/budgets.json','Exact enclosure')
source('pair','Common complementary frames','Four positive turns 1,2,8,32 move both terminal frames to the same four grades 165,153,214,38. Every shorter word leaves a nonzero silent error.')
source('live','From dummy to correlated use','For the same isometry test path with any correlated side memory, the live cost to replace it by the nominal isometry times a side contraction is at most d√(2r) at conditional dummy rejection r.')
source('unmasked','Stopping without resetting','Without masking, n private geometric crossings of probability θ have half trace cost at most d√(2nθ/(1−θ)) on accepted substates.')
source('correlated','The dimension costs a factor d','A rotation on one maximally entangled direction of the incoming payload and side system makes the ratio of live error to √r approach d.')
source('span','Reachable closure','Zero rejection on a faithful random-length prelude on the same stationary apparatus forces factorization on every reachable input, with identity on the wire for the identity test.')
source('select','A reset can be selected away','A perfect SWAP can still have conditional error tending to 1−p when discarded labels reach a controller that can trigger rejection.')
wire('stock','Two squared actions suffice','All 256 grades are products up to phase of two squared positive actors in a common 88-actor stock. One such action even with idle misses 167.')
wire('nine','Nine simultaneous real frames','Eight four-turn paths and the initial frame partition the 135 nonzero real symmetric grades in each chart. Under uniform frame choice the worst nonidentity pass is 1/9, optimal for real ray tests.')
wire('twirl','Private conjugation','Irreversibly hiding the uniform grade makes the live map a positive sum of grade actions tensored with side operations. Eight random bits are necessary for exact universal grade dephasing.')
wire('risk','The whole-run risk','With D=2ˢ−1 dummy words and private grade masks, the accepted nonidentity mass is ≤1/(1+D−⌈D/9⌉) across all guarded crossings. This is sharp in the deterministic real stabilizer frame assignment menu.')
wire('seven','Seven decision signs','At seven decision signs the sharp joint mass is 1/113. At six it is 1/57. Each slot at seven needs 19 preparation reads and 130 positive turns before delivery.')
wire('compose','Mixing on accepted output','At success probability p>0 the distance to nominal replacement on the original spectator is at most β+1−p+min(p,(1−p)/112) in the seven-sign experiment, where β bounds nominal complete mixing.')
add('next','Selection without hidden waste','How much independent control of the waste path is necessary to remove selection bias while still guaranteeing useful delivery probability on one source?','HANDOFF.md','Open')
late=read('intake/closing.json')['delta']
def peer(i,p,k,t,s):
    item=late[i]
    f,=[x for x in item['paths'] if x.endswith('/'+p)]
    add(k,t,s,'https://github.com/WILLxORxBILLY/obelisk-everything/blob/'+item['new']+'/'+f,'Selected closing passage. Peer proof, not independently replayed here.')
peer(2,'LATE.md','late-load','Late selection','At rank 2k+1 the unrestricted public F18 acquisition menu has an example forcing k extra turns with at most (17/2)k+O(√k+log²(k+1)) observations.')
peer(4,'Design.md','late-design','No missed singletons','For d<h−1, attaining false alarm 1/[d(h−1)] with M classical results and no misses is equivalent to a positive weighted 2-design on h labels with blocks of size d+1 and at most M blocks.')
peer(12,'Boundary.md','late-reverse','Repeated productive arm','Without an additional guard an immediately repeated hot F18 arm remains hot and undoes its change by self-silence.')
for s in """x-next xi-rate implication Resolve the requested constant without a threshold-separation hypothesis.
x-miss xi-cap construction Pay for a saturated extra line via the four corner count.
xi-cap xi-floor implication Push the five successive eigenvalue floors.
xi-cap xi-six implication Bound every omitted conditional weight.
xi-surplus xi-grow construction Select the growth branch in the native bank.
xi-cap xi-grow implication Missing total weight would exceed transient supply.
x-saturate xi-fill construction Replace equality by simultaneous quantitative pass estimates.
x-match xi-grow construction Replace compactness by explicit backward spectral prices.
xi-grow xi-rate implication Reach the final eights.
xi-six xi-rate implication Exclude an early six-space match.
xi-fill xi-rate implication Fill the actual final output.
xi-floor xi-rate implication Anchor the forward state at cuts five and ten.
x-flip xi-rate counterexample Exclude a better power at the transient threshold.
xi-rate xi-tie instantiation Evaluate both thresholds at the crossing.
xi-peer-match xi-rate construction Quantify a former existence argument.
xi-peer-binding xi-live unresolved The same slot cannot be certified if controls follow a shadow.
xi-peer-twins xi-live counterexample Internal readings can move with their subject.
xi-peer-cut xi-span construction Random prelude gives a faithful mixture on reachable side states.
xi-peer-overlap xi-span shared-lemma Positive support propagation is needed for all continuations.
xi-peer-bypass xi-select counterexample A residual path can use the discarded output.
xi-peer-borrow xi-stock unresolved Restored actors may still have disclosed the mask.
xi-peer-monitor xi-twirl unresolved Any retained command log must stay isolated.
xi-late-load xi-pair unresolved Late public settings do not imply private release choices.
xi-late-design xi-nine unresolved Block designs for delayed questions do not give a physical turn schedule.
xi-late-reverse xi-stock shared-lemma A grade displacement is its own inverse on profiles.
x-panel xi-pair construction Change from full bias tomography to identity testing.
xi-pair xi-live implication Two frames bound normalized process loss.
xi-live xi-unmasked implication Pay over the actual decision tree.
xi-live xi-span implication Zero error implies a product isometry on accessible inputs.
xi-correlated xi-live counterexample Rule out a dimension-free estimate.
xi-pair xi-nine construction Keep all simultaneous geodesics and require mutual separation.
xi-stock xi-twirl construction Issue a uniform hidden grade.
xi-nine xi-risk implication Minimize the maximum silent count.
xi-twirl xi-risk implication Pay for nonidentity components by the first rejection.
xi-unmasked xi-risk resource Extra private key changes square-root control to linear risk.
xi-risk xi-seven instantiation Evaluate the sharp two consecutive decision lengths.
xi-seven xi-compose implication Combine the positive good substate with nominal contraction.
xi-rate xi-compose implication Supply β on a certified nominal path.
xi-select xi-compose counterexample The conditioning penalty cannot be omitted.
xi-cut-actor xi-risk counterexample A delayed actor challenges any assumption of fresh controllers.
xi-cut-initial xi-unmasked resource Replace a repeatable start by a protected random crossing.
xi-compose xi-next unresolved Can waste-dependent selective denial be constrained by native feedback?
xi-cut-open xi-next unresolved Include otherwise silent side records in the audit.""".splitlines():
    a,b,k,c=s.split(' ',3)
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
    top=t[:t.index('<section>')].replace('Obelisk VI · Reading a hidden phase','Obelisk XI · The physical return').replace('Master VI','Master XI').replace('Observation before decoding','The physical return')
    gr=t[t.index('<section hidden><h1>Follow'):t.index('const [graph,')].replace('JAN 02 2027','JAN 02 2027')
    lib=t[t.index('const $='):t.index(";['Orbit'")]
    tail=t[t.index('function button(n)'):t.index('for(let [id,fn]')].replace('six Master','eleven Master')
    data=json.dumps([g,dict(spread=read("data/spread.json"),mask=read("data/mask.json"),rank=read("data/rank.json"),rates=read("data/budgets.json"))],ensure_ascii=False,separators=(',',':')).replace('</','<\\/')
    a,b=Path('plates.html').read_text().split('<!--script-->')
    Path('atlas.html').write_text(top+a+gr+'const [graph,schedule]='+data+';\n'+lib+tail+b+t[t.index('</script>'):])
