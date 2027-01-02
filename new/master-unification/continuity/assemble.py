"""Merge the six previous graphs and current provenances. Embed the atlas offline."""
from pathlib import Path
import json,graphlib
def read(p):return json.loads(Path(p).read_text())
nodes=[];edges=[]
for p in ['../reference/graph.json','intake/graph.json','port/graph.json','panels/graph.json','intake/closing.json']:
    if not Path(p).exists() and p=='intake/closing.json':continue
    g=read(p)
    for n in g['nodes']:
        if not n['source'].startswith('http'):
            n['source']=str(Path(p).parent/n['source'])
            assert Path(n['source'].split('#')[0]).exists(),n
        nodes.append(n)
    edges.extend(g['edges'])
for row in """pair|Joint repair|A local displacement modulo 96 resolves both hit bits on 54 of 64 ordered pairs. There are 10,860 admissible permutations.|BRIDGE
test|Unknown operation|With two masks and a matched eight-setting menu around the binary operation, the exact acceptance interval at joint fidelity F is [F, F+7(1−F)/8].|BRIDGE
exclude|Leakage as exclusion|With quantum side information about the row and secret masks, minimum rejection at fixed defect equals minimum state-exclusion error at that conclusive mass.|EXCLUSION
budget|Sharp cost of a leak|At leak budget α and rejection ε, joint defect is at most α+(√(8ε)+√(7α))², capped at one and attained in the tolerance model.|EXCLUSION
transfer|Dimension of the payload|An initialized three-slot process of defect δ is within trace distance 4√(rδ) of a common binary phase-damping isometry on rank-ratio r inputs. Encoded inputs cost r≤16 at all n.|TRANSFER
record|Energy record|With perfect audit and independent matched repetitions, the squared distinguishability of the two environment records is (2T−S₀−S₁−K₀−K₁)/T at T>0.|TRANSFER
drift|A shared conjugate|A hidden common sign of the quarter-time binary rotation preserves every real transcript although the single-use channel can dephase completely.|TRANSFER
time|Price of an invisible detour|For a D-level system with ideal unitary endpoints, the least integrated spectral half-width in angle units to pass through a constant channel is 2 arccos(1/D). For an entanglement-breaking channel it is 2 arccos(1/√D).|TIME
noisy|Speed with uncertain cuts|The two measured endpoint angle allowances subtract separately from the necessary one-way angle for an unobserved loss of entanglement.|TIME
wide|Sign sectors|The same sharp paired-axis bound holds for the full local sign algebra. At perfect wide acceptance each sign vector s controls a unit environment vector.|SPLIT
split|Internal and escaped coherence|With independent resets and perfect wide acceptance, the proper flag sum gives the variance of sector coherence and the residual defect gives mean squared distinguishability of energy tags conditional on sector.|SPLIT
keep|Recovering the logical input|The optimum entanglement fidelity with the sector retained is half of one plus the mean overlap modulus. Its sharp range follows from the capped polygon inequality at measured mean and second moment.|SPLIT
tag|Targeted spectator substitution|For N sign sectors the wide test rejects a certain spectator flip with probability (5N−1)/(4N²). From five odd registers onward an identity work service can match even the eight row means.|SPLIT
blank|Blank setting repair|One extra intact Bell read gives a dimension-independent normalized distance bound √(2(1−p₀)) to a sign-controlled work isometry. Both original charts permit the same optimal seven linear questions per wire.|SPLIT
skip|Two uncertain occupations|Two hidden relative signs pinch the four paths. Skipping either socket contributes exactly the accepted rank divided by D² per unit mass. The occupied narrow transfer bound survives on ordinary work.|BYPASS
pinch|Cost of the two signs|Complete pinching by relative scalar signs forces their uniform joint distribution, hence two private bits.|BYPASS
next|New source question|Can one price an independently verifiable reset or prove a finite-memory mixing rate from the same named physical cut, without assuming independent repetitions?|README""".splitlines():
    k,t,s,p=row.split('|')
    nodes.append(dict(id='vii-'+k,title=t,statement=s,source=p+'.md',status='Open' if k=='next' else 'Written proof with finite component checks'))
for row in """vi6-next vii-pair construction The previous open question requires a port test which tolerates an unknown advance.
closing6-port vii-port-missing obstruction The missing sign gives a coherent low-rejection counterexample.
vi6-production vii-pair construction Compose the original turns on left and right in each emitted bank.
vii-head-cut vii-test shared-lemma Grade masks dephase the exterior discrepancy coefficients.
vii-pair vii-test implication Two distinct hits cannot cancel on a matched row.
vii-test vii-exclude construction Assign each nonideal path one failing setting.
vii-port-early vii-exclude resource Compare an absent axis with the cost of an early classical disclosure.
vii-exclude vii-budget implication Coarsen to abstention, diagonal and off-diagonal label probabilities.
vii-budget vii-transfer implication Telescope three exposed losses on the initialized work map.
vii-port-reuse vii-transfer shared-lemma The norm telescope prices reuse on the same initialization.
vi6-motion vii-panels-interval construction Separate motion along the desired axis from off-axis correlations.
vi6-probe vii-panels-common construction Use the same turn before the complementary panel.
vi6-drift vii-panels-turn obstruction A turned cross-term detects a switched sign sector.
vii-panels-common vii-record shared-lemma Under a controlled binary isometry the same gain is valid throughout the disk.
vii-head-grams vii-record shared-lemma The relative sign output measures a squared imaginary coordinate.
vii-head-gauge vii-record instantiation Compare loss to a logical complement with a retained physical gauge.
vii-test vii-record implication Acceptance one forces the two-energy conditional dilation.
vii-transfer vii-record resource Transport noisy scalar intervals to the comparison channel.
vii-record vii-drift obstruction Relative signs at common drift can measure a mean of conditional squares.
vi6-token vii-drift resource A calibrated complex read distinguishes globally conjugate rotations.
vii-record vii-time construction Zero residual defect supplies unitary endpoint frames.
vii-transfer vii-noisy resource Charge the port and terminal vector errors separately.
vii-time vii-noisy implication Apply the angular triangle inequality from each endpoint.
vii-test vii-wide construction Repeat the local coset argument for independent middle signs.
vii-budget vii-wide resource The very same state exclusion tradeoff applies.
vii-wide vii-split implication The joint sign projections split the apparatus isometry into sector blocks.
vii-head-gauge vii-split shared-lemma Extend the sector phase response to arbitrary disk overlaps.
vii-record vii-split instantiation The narrow score fixes the sector amplitudes across each energy.
vii-split vii-keep implication Resolve attainable resultant lengths at fixed mean square.
vii-wide vii-tag obstruction A matching-tag gate targets a sector rarely presented under the masks.
vii-tag vii-blank construction Inspect the composite work channel with both interventions absent.
vii-blank vii-next unresolved A hidden change of initialization still requires a separate protocol.
vii-pinch vii-skip construction Each pair of distinct occupancy histories has zero mean cross sign.
vii-test vii-skip construction Apply the paired bound to subnormalized occupied amplitudes.
vii-wide vii-skip instantiation Change the skipped fraction from 2/D² to 2ⁿ/D² for the wide score.
vii-skip vii-next unresolved Two occupied summands alone cannot certify erasure between uses.
vii-drift vii-next unresolved Real transcripts alone cannot justify a fresh reset.
vii-head-contact vii-next unresolved Actual occurrence counts need a separate physical supply contract.
vii-noisy vii-next unresolved Action bounds on the system alone need not bound the dilation.""".splitlines():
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
    top=t[:t.index('<section>')].replace('Obelisk VI · Reading a hidden phase','Obelisk VII · Source continuity').replace('Master VI','Master VII').replace('Observation before decoding','Physical continuity')
    gr=t[t.index('<section hidden><h1>Follow'):t.index('const [graph,')].replace('JAN 02 2027','JAN 02 2027')
    lib=t[t.index('const $='):t.index(";['Orbit'")]
    tail=t[t.index('function button(n)'):t.index('for(let [id,fn]')].replace('six Master','seven Master')
    data=json.dumps([g,read('data/schedule.json')],ensure_ascii=False,separators=(',',':')).replace('</','<\\/')
    a,b=Path('plates.html').read_text().split('<!--script-->')
    Path('atlas.html').write_text(top+a+gr+'const [graph,schedule]='+data+';\n'+lib+tail+b+t[t.index('</script>'):])
