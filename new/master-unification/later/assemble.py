"""Pin both comparisons. Merge prior proof graphs and generate an offline atlas."""
from pathlib import Path
import json,graphlib,subprocess
def read(p):return json.loads(Path(p).read_text())
old=read('../joint/graph.json')
nodes=old['nodes'];edges=old['edges']
for n in nodes:
    if not n['source'].startswith('http'):
        n['source']='../joint/'+n['source']
        assert Path(n['source'].split('#')[0]).exists()
def node(i,t,s,f,status='Written theorem with exact component checks'):
    nodes.append(dict(id='xiv-'+i,title=t,statement=s,source=f,status=status))
lines=['# Incoming proof checkpoints','','[Opening intervals](open.json) · [Closing intervals](closing.json) · [Replay](logs/replay.log) · [Direct composition](COMPOSE.md)','',
'The first comparison covers 107 branch heads with six advances and five additions since the previous snapshot, 34 distinct commits in those intervals. The second covers 108, seven advances and one addition, 17 distinct interval commits. Includes our own publication steps. Several names share tips. These are selected passages and claims used here. Only explicitly listed controls were replayed. No private sessions or unexamined manuscripts are counted as audited.','']
for row in """o0 PORTS-AND-FUSION.md transport|Consolidated correction|The fixed 270-label cardinality obstruction does not rule out the real map and dyadic resolution tower.
o1 PROOF.md organic|Native joint change|The first comparison leaves the product free at profiles 2 and 3. The pair derives it.
o2 native-odd-quarter-profile/PROOF.md quarter|Quarter support|A monomial arrow operation cannot implement the two-term odd quarter.
o3 PROOF.md odd|Odd exchange|W changes sector while the specified even operators preserve it.
o4 PORTS-AND-FUSION.md main|Port generation|The physical port-binding premise survives the passage from finite labels to historical transport.
o7 core-cxvii-historical-port-generation/README.md ports|CXVII|Signed T and J from the transport grammar generate every primitive projective rational line.
o7 core-cxviii-entropy-fusion-causal/README.md defect|CXVIII|On the positive signed chart the F09 defect is 1−g². Fixed dyadic counts do not determine it.
o7 core-cxix-holonomy-temperature-fusion/README.md square|CXIX|The generated square has holonomy eigenvalues −x and −1/x at ratio x.
o7 core-cxx-l2l3-thermal-fusion/README.md motion|CXX|At pure input the normalized R046 reading is one minus the exponential of negative dephased entropy.
o9 README.md eight|Eight-call exclusion|The specified trace input needs at least nine additional raw contacts under the stationary hidden-qubit menu.
o10 HANDOFF.md omission|Omitted equations|A single moving equation is redundant under the normalized Euler hypotheses, two adjacent omissions leave a free series.
c1 PROOF.md stars|Generated boundary|The added T,J ports carry the shared-port boundary in the specified chart.
c2 PROOF.md nappe|Nappe distinction|Actor 64 flips the C76 nappe character without implementing the coherent annulus exchange.
c3 RAYS.md rays|Exceptional targets|Under at most three exceptional destinations, pure equivariant writes in the peer model require at least 50 dimensions.
c4 01-gram.md gram|Report 40 §1|The perfect closed sender forces the complementary remainder constant on real products under the aligned chart.
c4 03-price.md price|Report 40 §3|At Q≤32 the double-skew sum of normalized squared responses is at least 864.
c5 core-cxxi-dynamism-critical-binary/README.md crit|CXXI|M fully resolved record classes give pure normalized motion ceiling 1−1/M with the stated generator.
c5 core-cxxii-five-velocity-conformal/README.md null|CXXII|At a normalized flat first jet each null Ricci evaluation equals twice the conformal Hessian evaluation. A scalar completion still needs a marked measurement.
c7 README.md sparse|Twelve-call histories|The peer stationary controller at twelve contacts requires an identity on at least sixteen refined histories under its hypotheses.""".splitlines():
    tag,t,s=row.split('|')
    i,f,j=tag.split()
    r=read(('open' if i[0]=='o' else 'closing')+'.json')['delta'][int(i[1:])]
    path,=[x for x in r['paths'] if x.endswith('/'+f)]
    pin=r['new']
    subprocess.check_output(['git','cat-file','-e',pin+':'+path])
    url='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'+pin+'/'+path
    node(j,t,s,url,'Selected peer result under source hypotheses')
    lines.append('* ['+t+']('+url+')  '+s)
lines.extend(['','The signed port work contributes the actual rational comparison planes. The odd crossing and quarter controls impose distinct implementation requirements. The controller call counts, pure-write rigidity and null Hessian measurements have different admissible cases from the retry observer. No transfer of their numerical bounds is assumed. The formal Euler redundancy also cannot justify erasing a physical retry.'])
Path('PEERS.md').write_text('\n'.join(lines)+'\n')
for row in """period SHARE|First decoder|The two charged comparisons generate a 64-label minority. Its translation periods shrink from 64 to 4 to 1 in E and from 64 to 1 in U.
envelope SHARE|Sharp informative envelope|At decoder budget R≤ε and matched meter error ε, the largest pV is √(R(2ε−R))/2 with full third-share access.
channel SHARE|Late channel test|A uniform linear bias law holds iff the channel kills every signed word outside the decoder period group.
slope SHARE|Leading coefficient|The optimal pV divided by √R tends to half the largest normalized Hilbert–Schmidt norm of the pulled-back crossing block.
three SHARE|Three-turn threshold|For any minority of size 64, three original turns force every returned direction to vanish for linear safety. Two need not.
div COMPOSE|Critical divisibility|The December predictive record size for the exposed directions must divide the desired minority size and this suffices.
joint COMPOSE|Double-skew obstruction|Under Report 40 and joint reuse, a slot and at most one turn admit bias at least √(R(1/2−R)/3200) at half acceptance.
rank TAG|Companion rank test|For the conjugate index-one meter at r≥3 the imitation floor survives iff the accessible Choi matrix has full rank on input times output support.
priceTag TAG|Full companion price|The largest mass is β plus (1−β) times the optimum positive-count steering mass, obtained by a semidefinite program.
classical TAG|A classical frequency suffices|Returning the measured frequency attains full imitation. A uniform dummy has the same definite-count outputs and protects the floor.
erasure TAG|Erased companion|At seven counts with missed fraction 1/10, independent flagged release probability t gives exact imitation mass (1+2t)/10.
delay RETRY|Exact retry horizon|Stationary m-dimensional memory needs at most m²−1 steps to expose a transmitted signed difference, and this is sharp.
subset RETRY|Joint returns|Every proper retry subcollection may be a constant channel while all replies together recover a crossing comparison.
planes RETRY|Compression to bias|On the sharp half-acceptance planes the squared ratio V²/ε² equals the F09 compression defect.
drift RETRY|Weak stationary leak|Two fixed memory states suffice to hide a sign below every given finite tolerance through a bounded prefix but release it with limiting probability one.""".splitlines():
    a,t,s=row.split('|');i,f=a.split();node(i,t,s,f+'.md')
node('next','Quantitative continuation','Obtain an experimentally checkable residual contraction test uniform in correlated future interventions.','HANDOFF.md','Open')
for l in """xiii-next channel construction Specify a channel on the actual third share.
xiii-overlap envelope implication Impose the calibrated rank and optimize projection pairs.
xiii-square slope shared-lemma Split the selector into its diagonal and crossing parts.
xiii-connected rank construction Use the unique tree sums as an oblique projection.
xiv-organic period construction Test the joint change on the native bank.
xiv-channel slope implication Restrict the selector using the collective character blocks.
xiv-slope three implication Nonzero transmission makes a linear law impossible on a crossing.
xiv-period three construction Compute the orbit span at each depth.
xiv-crit div shared-lemma The common future span prices both quantities.
xiv-div three implication The rank cannot exceed six.
xiv-transport main shared-lemma Preserve the continuous carrier premise.
xiv-main ports instantiation Apply the historical transport.
xiv-stars planes construction Supply the signed directions.
xiv-ports planes construction Use opposite rational slopes.
xiv-square motion instantiation Restrict to the running-generator hypotheses.
xiv-motion planes instantiation Pure dephasing uses the reconstructed contrast.
xiv-defect planes implication Evaluate the defect on paired planes.
xiv-envelope planes instantiation Take the attaining rotations.
xiv-gram price implication Bound even mass with the full Gram contraction.
xiv-price joint construction Send two returned shares to the remainder.
xiv-envelope joint construction Pair the crossing blocks with the retained sign.
xiv-period joint resource Nine double-skew pairs at most survive one turn on both slots.
xiv-channel delay construction Propagate a tested signed difference through the memory.
xiv-delay drift counterexample Exact cutoffs need not be quantitative.
xiv-rank priceTag construction Optimize the dominated substate.
xiv-priceTag classical instantiation Undo a phase on the coherent labels.
xiv-classical next unresolved Probe the off-diagonal terms on the service path.
xiv-rank erasure instantiation Test the flagged release channel.
xiv-subset erasure shared-lemma A complete tuple may reveal a protected record.
xiv-odd nappe counterexample Distinguish sector exchange and the Boolean nappe.
xiv-quarter next unresolved Supply any coherent pulse used by an intervention.
xiv-nappe next unresolved Bind the actual phase operation.
xiv-null next unresolved Mark physical scale and path.
xiv-rays next unresolved Hidden memory dimension needs an independent bound.
xiv-eight sparse resource Separate conditional and unrestricted cut bounds.
xiv-sparse next unresolved A raw contact count differs from an observation horizon.
xiv-omission next unresolved Redundancy in a formal series needs a separate operational map.
xiv-drift next unresolved Finite precision cannot exclude arbitrarily slow returns.
xiv-joint next unresolved Bound the actual allowed two-share preparations.
xiv-three next unresolved Determine accessible directions with error.""".splitlines():
    a,b,k,c=l.split(' ',3)
    edges.append(dict(zip(['from','to','type','claim'],(a,'xiv-'+b,k,c))))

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
    top=t[:t.index('<section>')].replace('Obelisk VI · Reading a hidden phase','Obelisk XIV · When records return').replace('Master VI','Master XIV').replace('Observation before decoding','When records return')
    gr=t[t.index('<section hidden><h1>Follow'):t.index('const [graph,')].replace('JAN 02 2027','JAN 02 2027')
    lib=t[t.index('const $='):t.index(";['Orbit'")]
    tail=t[t.index('function button(n)'):t.index('for(let [id,fn]')].replace('six Master','fourteen Master')
    bank=read("data/paths.json")
    for k in 'EU':
        q=read('../joint/data/charts.json')[k]['q']
        bank[k]['skew']=[sum(x*(1-y) for x,y in zip(q,flags)) for flags in bank[k]['levels']]
    data=json.dumps([g,bank],ensure_ascii=False,separators=(',',':')).replace('</','<\\/')
    a,b=Path('plates.html').read_text().split('<!--script-->')
    Path('atlas.html').write_text(top+a+gr+'const [graph,schedule]='+data+';\n'+lib+tail+b+t[t.index('</script>'):])
