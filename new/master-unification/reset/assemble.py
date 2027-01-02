"""Merge the seven previous graphs and current provenances. Embed the atlas offline."""
from pathlib import Path
import json,graphlib
def read(p):return json.loads(Path(p).read_text())
nodes=[];edges=[]
for p in ['../continuity/graph.json','intake/graph.json','sign/graph.json','horizon/graph.json']:
    g=read(p)
    for n in g['nodes']:
        if not n['source'].startswith('http'):
            n['source']=str(Path(p).parent/n['source'])
            assert Path(n['source'].split('#')[0]).exists(),n
        nodes.append(n)
    edges.extend(g['edges'])
for row in """orbit|A single repeated question|With J₆ and a fixed repeated word seven positive root pulses are necessary. Of 10,080 candidate orders 368 give a sharp commuting prefix and an eight-question full basis in both charts.|SENSOR
four|Sharp preparation|Four successive reads with the issued word yield an outcome-labelled pure ray. Sixteen feedback actions suffice and are necessary to send all outcomes reversibly on their respective branches to a fixed ray.|SENSOR
eight|Exact visible erasure|With isolated outcomes, eight binary Lüders reads give tracial replacement in either chart, even against a reference. Eight is minimal among binary single-Kraus branches.|SENSOR
fresh|From the fifth reading|After the four-read window, each subsequent sign is fair even conditional on the prior outcomes and initial outside reference. The live ray records the last four bits.|SENSOR
leak|The returned suffix|Exposing r independent linear bits of the last four signs costs exactly 1−2^(−r) in joint trace distance from product with a tracial carrier.|SENSOR
score|A score against all hidden axes|Each pair of hypothetical transported eigenbases yields an amplitude matrix of squared leading singular value at least dh, where h bounds the best visible reset score from below.|MIXING
gap|One-score mixing theorem|Under the d-level cap a visible reset above 1−1/d forces squared singular contraction at most 1−(Δ/d)(1−2(1−Δ)/d)², Δ=dh−d+1.|MIXING
star|The sealed level|The threshold is exact. A partial exchange retains a hidden distinction with eigenvalue at least 1−Δ/(d−1). For d≥3 even a perfect score need not yield finite exact replacement.|MIXING
trials|An uninterrupted calibration|When every conditional score under the null is at most a, the fixed-count upper-tail probability is bounded by the binomial upper tail with parameter a.|TRIALS
complete|Reference-inclusive reuse|With Hilbert–Schmidt factor κ, k forward contacts bracketed by independent visible erasures yield half diamond error ≤ d κ^k/2. Adaptive composition costs at most the sum of these errors.|MIXING
gram|Applying the bound to two panels|For independent fresh inputs and common work initialization after each block, H/T differs from the ideal reset value by ≤8(2ⁿ+1)η/T for block error η before other errors.|TRIALS
floor|Imperfect preparation|With independent visible inputs dominating β times the tracial state, success above 1−β/d forces strict block contraction even under future imperfect preparations. A fixed preparation selects a unique possibly biased state.|FLOOR
yield|Private signs with carrier return|With n binary single-Kraus reads and m private output bits the minimum half diamond error for a joint uniform and tracial return is max(0,1−2^(n−m−8)).|YIELD
ready|Exact pure return with private bits|With feedback it takes exactly m+4 binary contacts to release m private signs and a fixed pure carrier on the same sensor.|YIELD
next|Open calibration problem|What is the sharp contraction norm at fixed score, and which extra physical intervention can bound the return of discarded detector records into the same service?|README""".splitlines():
    k,t,s,f=row.split('|')
    nodes.append(dict(id='viii-'+k,title=t,statement=s,source=f+'.md',status='Open' if k=='next' else 'Written proof with checked components'))
for row in """vii-next viii-orbit construction Seek a tracial input through an actual continuation.
vii-next viii-sign-fork construction Test a conditional sign instead of resetting all hidden memory.
vii-next viii-horizon-cut construction Test all futures on a bounded memory law.
viii-head-mask viii-eight shared-lemma A uniform grade mask and the eight discarded measurements eliminate the same nonidentity grades.
viii-orbit viii-four implication The four commuting measurements span a maximal isotropic space.
viii-orbit viii-eight implication Every hidden grade component loses at least one question.
viii-four viii-fresh implication The incoming probe anticommutes with the oldest of four signs.
viii-fresh viii-leak obstruction The exposed ray itself retains the latest answers.
viii-four viii-trials construction Charge and read the fixed rank-one detector with two four-read windows.
viii-eight viii-score construction Replace the visible input without supplying a random word.
viii-head-storage viii-score shared-lemma The successful projection has the rank of hidden memory.
viii-score viii-gap implication Isolate the leading singular direction and bound the residual uniformly over axes.
viii-gap viii-star resource The star bounds the best possible gain at the threshold.
viii-trials viii-complete construction A lower confidence bound selects a reset length.
viii-gap viii-complete implication Extend the contraction to an untouched reference.
viii-complete viii-gram construction Telescope the two preparations in the Gram bounds.
viii-sign-fork viii-gram shared-lemma Compare the product mean with one-use predictions.
viii-horizon-frame viii-gram resource Testing complete histories requires a conditioned finite frame.
viii-leak viii-next unresolved A participating meter record changes the hidden capacity.
viii-head-frozen viii-next obstruction Classical resampling can preserve a coherent private distinction.
viii-complete viii-floor construction The all-tracial contribution suffices in a finite block.
viii-star viii-next unresolved The coefficient of the score margin is bracketed but open.
viii-floor viii-next unresolved The stationary state need not be tracial.
viii-fresh viii-yield construction Tag the middle m signs. Initial, tag and terminal labels separate every Kraus history.
viii-four viii-ready construction Apply the sixteen-way correction to a sliding terminal window.
viii-fresh viii-ready shared-lemma The new symbols are independent of the original outside reference.
viii-yield viii-head-uniform resource Supply the demanded private signs on a physically separate bank.
viii-yield viii-next unresolved Conditional independence can fail if a meter record later enters the apparatus.
viii-gram viii-next unresolved Control the return of measurement history in a composed service.""".splitlines():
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
    top=t[:t.index('<section>')].replace('Obelisk VI · Reading a hidden phase','Obelisk VIII · A test for reset').replace('Master VI','Master VIII').replace('Observation before decoding','Mixing on one specimen')
    gr=t[t.index('<section hidden><h1>Follow'):t.index('const [graph,')].replace('JAN 02 2027','JAN 02 2027')
    lib=t[t.index('const $='):t.index(";['Orbit'")]
    tail=t[t.index('function button(n)'):t.index('for(let [id,fn]')].replace('six Master','eight Master')
    data=json.dumps([g,read('data/plan.json')],ensure_ascii=False,separators=(',',':')).replace('</','<\\/')
    a,b=Path('plates.html').read_text().split('<!--script-->')
    Path('atlas.html').write_text(top+a+gr+'const [graph,schedule]='+data+';\n'+lib+tail+b+t[t.index('</script>'):])
