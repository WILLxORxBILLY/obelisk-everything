"""Merge the eight previous graphs and current provenances. Embed the atlas offline."""
from pathlib import Path
import json,graphlib
def read(p):return json.loads(Path(p).read_text())
nodes=[];edges=[]
for p in ['../reset/graph.json','intake/graph.json','audit/graph.json','finite/graph.json']:
    g=read(p)
    for n in g['nodes']:
        if not n['source'].startswith('http'):
            n['source']=str(Path(p).parent/n['source'])
            assert Path(n['source'].split('#')[0]).exists(),n
        nodes.append(n)
    edges.extend(g['edges'])
closing=read('intake/closing.json')['delta']
for row in """6 PROGRAM-PRICE.md price|Programming sharp stops|A fixed-data stop implementation of the two-button experiment needs 74 binary memory units for prefix permutations. The data can stay inactive before the stop.
6 BUTTONS.md buttons|Two-button interface|Perfect correlations in the stated separated-reader protocol force two logical 16-level factors and exchange on reachable histories.
10 ENDPOINT-CERTIFICATION-CRITICAL-BINARY-EXPONENTIAL.md certify|Decoding versus certifying|At rank eight, 15 adaptive answers decode a promised pair. Testing for exactly two endpoints among even parity supports takes 254.
14 REPORT-38.md offer|Activity is an extra assumption|A repeated offered letter need not be an effective visit to the final resident. Maximal positive continuation is a separate premise.
15 REPORT-52.md order|Activation and legal order|An ordered F18 word can update the permission code in the original eight. Unrestricted live contacts fail the intermediate-state requirement.
21 CALIBRATION.md positive|Scalar spectral calibration|For the fixed even rooted closed experiment, positive exchange scores above the moment ratios at arbitrarily large orders force its selected state.""".splitlines():
    q,t,s=row.split('|')
    i,f,k=q.split()
    d=closing[int(i)]
    path,=[p for p in d['paths'] if p.endswith('/'+f)]
    src='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'+d['new']+'/'+path
    nodes.append(dict(id='ix-peer-'+k,title=t,statement=s,source=src,status='Closing peer statement. Selected source checked, no independent replay.'))
for row in """kick|Connected returns|With a clean score above 1−1/d and classical bistochastic hidden kicks, universal mixing is equivalent to connectivity of the label graph.|KICKS
gap|Quantitative transfer|The squared hidden contraction is at most 1−(1−λ₂)g using the posterior walk and the tracial gap.|KICKS
tag|Coherent return failure|At overlap 7/25 a quantum program preserves a hidden bit under the same conditional balance while clean score reaches 1201/1250.|KICKS
projection|Complementary projection criterion|At a high clean score the only obstruction to guaranteed mixing under fresh quantum tags and conditionally unital processing is a feasible pair of normalized complementary output families meeting the score.|COHERENT
angle|Two pure tags|At dimension 16 with equally many labels per pure program and h above 15/16, universal mixing holds exactly for root overlap greater than (7+2√(h(1−h)))/8.|COHERENT
certify|Seventy-three all-pass tests|In the equal pure-tag model with separately interceptable tags and arbitrary charging, 47 clean passes plus 26 successful symmetry comparisons give a 5 percent test. This split is uniquely shortest in the fixed all-pass menu.|CERTIFY
live|Scoring through active feedback|A unital hidden update with successful compression capped by b has a sharp universal threshold h greater than (m−1)b.|LIVE
column|Whole-contact criterion|With a fresh classical selector of the whole unitary, universal mixing from the full score table requires and suffices that some complete column have sum greater than d−1.|CONTACT
omit|An omitted label|Given only the aggregate, a sharp universal criterion is h greater than 1 minus the sum of column minima. Each omitted row permits a sealed level.|CONTACT
entropy|Price of omission|For a perfect-score obstruction with s available return symbols, 2≤s≤d, minimum mutual information is (s/d) log₂(s/(s−1)).|CONTACT
measured|Measure first|For whole-contact control after a POVM, worst column mass equals minimum quantum state exclusion error.|CONTACT
repair|Translation cover|On additive supports of affine dimension r, kicks require 5−r private translations. Whole control requires a translate cover of the group and a revalidated score.|REPAIR
nonlinear|One paid product|Three independent private signs and one change attain the optimal posterior eigenvalue 1/4 against every classical raw return in the kick contract.|REPAIR
actions|Mean activation cost|At that optimal coefficient, budgets of one, two and three products give sharp mean squared-grade action counts 7/8, 6/8 and 5/8.|REPAIR
next|Noisy program certification|Under which independently tested degree of deviation from conditional unitality and which tag uncertainty does the sharp coherent criterion give a practical uniform contact count?|README""".splitlines():
    k,t,s,f=row.split('|')
    nodes.append(dict(id='ix-'+k,title=t,statement=s,source=f+'.md',status='Open' if k=='next' else 'Written proof, selected components checked'))
for row in """viii-next ix-kick construction Specify the return before the fixed contact.
viii-gap ix-gap shared-lemma Transfer the clean Hilbert–Schmidt bound.
ix-kick ix-gap implication Apply conditional expectation to hidden operators.
ix-audit-gap ix-gap resource Convert observed cut mass into a spectral estimate.
ix-gap ix-tag obstruction A coherent program need not factor through reading a symbol.
ix-tag ix-projection construction Replace a classical cut by an exactly transported projection.
ix-projection ix-angle implication Optimize the two normalized output families by principal angles.
ix-peer-buttons ix-peer-price resource A fixed-data alternative costs a large program.
ix-peer-price ix-projection unresolved Sharp measurement programming requires orthogonal supports. Mixed subspace preparation need not.
ix-head-spectator ix-live obstruction A hidden dimension cap cannot be omitted on the strength of a visible exchange.
viii-score ix-live shared-lemma Replace unitary rows by success-effect row caps.
ix-angle ix-certify construction Maximize the joint probability of a misleading perfect record.
ix-certify ix-next unresolved Find an efficient quantitative rate on the surviving confidence set.
ix-angle ix-live construction Test with the processor active instead of inferring a program overlap.
viii-floor ix-column shared-lemma Extract clean mass separately on complete columns.
ix-kick ix-column obstruction Connectivity alone cannot protect a controller that selects U.
ix-audit-branch ix-column construction Infer a qualifying arm with a time-uniform test.
ix-column ix-omit resource Forget the score table and retain its aggregate.
ix-omit ix-entropy implication Group symbols by least likely label.
vii-exclude ix-measured shared-lemma Assign every saturated failure to a named omission.
ix-omit ix-measured implication Optimize the readout before a classical choice of contact.
ix-omit ix-repair construction Select private translations covering one column.
ix-audit-active ix-repair shared-lemma Use the same actual terminal correction stock.
viii-yield ix-nonlinear resource Reserve three private signs before the last four.
ix-repair ix-nonlinear construction Protect against a complete copy using the Walsh spectrum.
ix-nonlinear ix-actions resource Additional paid products reduce expected pulses.
ix-peer-offer ix-finite-cover unresolved Execution requires the ordered mask calls actually to occur.
ix-peer-order ix-actions unresolved Keep routing and timing isolated during activation.
ix-finite-parity ix-next obstruction Arbitrary linear functions of the private signs can carry a full distinction.
ix-peer-certify ix-next unresolved An assumed interface and its physical certification have different costs.
ix-peer-positive ix-next unresolved Can a positive scalar test replace independent program tomography?
ix-angle ix-next resource Price loss of precision near the sharp boundary.
ix-live ix-next construction Seek a robust bound on the successful compression.""".splitlines():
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
    top=t[:t.index('<section>')].replace('Obelisk VI · Reading a hidden phase','Obelisk IX · When the record returns').replace('Master VI','Master IX').replace('Observation before decoding','When the record returns')
    gr=t[t.index('<section hidden><h1>Follow'):t.index('const [graph,')].replace('JAN 02 2027','JAN 02 2027')
    lib=t[t.index('const $='):t.index(";['Orbit'")]
    tail=t[t.index('function button(n)'):t.index('for(let [id,fn]')].replace('six Master','nine Master')
    data=json.dumps([g,read('data/masks.json')],ensure_ascii=False,separators=(',',':')).replace('</','<\\/')
    a,b=Path('plates.html').read_text().split('<!--script-->')
    Path('atlas.html').write_text(top+a+gr+'const [graph,schedule]='+data+';\n'+lib+tail+b+t[t.index('</script>'):])
