"""Merge the twelve previous graphs and current provenances. Embed the atlas offline."""
from pathlib import Path
import json,graphlib
def read(p):return json.loads(Path(p).read_text())
nodes=[];edges=[]
for p in ['../selection/graph.json','intake/graph.json']:
    g=read(p)
    for n in g['nodes']:
        if not n['source'].startswith('http'):
            n['source']=str(Path(p).parent/n['source'])
            assert Path(n['source'].split('#')[0]).exists(),n
        nodes.append(n)
    edges.extend(g['edges'])
def node(i,t,s,f,status='Written theorem with finite controls'):
    nodes.append(dict(id='xiii-'+i,title=t,statement=s,source=f,status=status))
def add(i,t,s,f):node(i,t,s,f+'.md')
for row in """packet|One or three packets|The five-turn word in E and its transported U word report the binary occurrence choice on the promised bank. One and five packets or a split final letter collide.|ACCESS
same|Separate calibration fails|At error 1/4 the joint mark allows zero error or leaves a native collision at 0,25 behind the same calibrated marginals.|ACCESS
nine|Nine null cells certify occurrence|The pooled score equals actual error plus zero-address error divided by d. Its multiplicative distortion d+1 is optimal over positive singular witnesses.|ACCESS
omit|The exact missing-frame law|If h frames from the XI spread are omitted and at least one retained, worst XOR-decoder error matching perfect reference pools is 4h(d−1)ε/d².|ACCESS
all|All silent frames can miss selection|Every one of the 270 full singular frame pools agrees with the independent reference. A charged perturbation permits Bell bias 4/47 at error 1/3.|ACCESS
span|Which joint statistics certify reset?|At a mixed product reference the recoder deviations must be in the audited span and orthogonal to constants and charge. The conditions suffice for every compatible joint extension.|AUDIT
full|When one address costs eight signs|With every singular frame pooled at the product baseline each protected recoder row at zero is fully uniform. Eight signs are necessary.|ACCESS
rank|Minimum number of audit cells|Saving r signs requires dimension at least 2ʳ. At equality a partition consists of equal cells with disjoint uniform output blocks.|AUDIT
fixed|The role of polar rank|At restricted rank 2t the best saving is t if the radical is nontrivial and max(0,t−1) otherwise.|AUDIT
tree|Adaptive versus fixed audits|A positive saving of r signs forces depth 2r for an adaptive linear transcript and 2r+1 fixed comparisons. Both bounds are attained.|AUDIT
charge|All charged audit directions|At m=4 saving three signs uses 24N or 28N turns on 2N waste shares in the sequential flag menu. All 256 addresses pass in E and U.|AUDIT
norm|All selectors at once|The exact joint bias equals a maximum eigenvalue over group subsets. Relative operator calibration at tolerance a gives sharp bound a/2 for even group count.|AUDIT
response|A proper subset plus a meter|A binary choice on k of 2N Bell shares and an imperfect classical meter has an exact classical reduction to d^(2 floor(k/2)) slots for k<2N.|operator/README
herald|A rare exact address filter|If the complement of H has both charges the largest herald probability with per-address tolerance δ is 2 floor(min(rε,rδ/(2(1−ε)))) size(H)/(rD).|operator/README
guess|Guessing versus conditioning|Full-address guessing succeeds with probability at most 2/D. At two shares, error 1/256 permits bias 7/8 at acceptance 1/1024 for a five-sign recoder.|operator/README
forced|Which bit can actually be forced?|For ε<1/2 the only potentially forced nonconstant bit is charge up to complement. The best equal-prior error is distance(rε, integers)/r.|operator/README
kernel|Arbitrary correlated ports|One address with two mixed marginal states forces uniform addressing there for protection against every joint completion without other constraints.|operator/README
mass|Coherent counterfeit mass|For a given meter and accessible count path the best exact counterfeit probability is inverse squared minimal coefficient one-norm for synthesizing the honest vector from the bad orbit.|activity/README
minimax|Conditional occurrence minimax|With a cyclic difference set the optimal conditional error at acceptance p is (1−δ) min(1,[η+(1−η)(K−r)/(r(K−1))]/p).|activity/README
tag|A private auxiliary tag|Exact counterfeit from positive registered counts is impossible exactly under the protected span exclusion. A t-level tag requires t-fold frequency sumset coverage.|activity/README
connected|The incidence test|For periodic auxiliary tags, connectivity of the incidence graph including every residue is necessary and sufficient. Autonomous tags require (r−1)t≥K−1.|activity/README
rigid|Which tag protects a cyclic meter?|At index one and minimal periodic dimension the unique optimal spectrum up to translation is −F with uniform weights. Perfect-completeness minimax error over positive masses is (r−1)/r.|activity/README
spin|Hidden records and exact spin readout|On the balanced two-sector return the largest perfect conclusive mass is the greatest trace of a positive matrix below both hidden marginals.|ANNULUS
curve|The entire conclusive curve|At mass p the optimal spin read has success 1/2 plus the maximum root fidelity of hidden substates of joint mass p divided by p.|ANNULUS
binary|A bit can exhaust the address information|With a fixed return marginal, perfect recovery of q from a classical bit and the joint return forces the entire state to depend only on q.|BINARY
third|A minimal ternary meter|At error 1/3 a third outcome lets a perfect joint decoder coexist with distance 1/2 at acceptance 17/192, despite fixed return and charge-only meter marginals.|BINARY
square|The joint mass of bias|For a complementary decoder with error R and common return marginal, acceptance p and conditional bias V obey pV≤√(R(1−R))/2, with a linear bound (1−1/g)R for classical g-group recoding.|BINARY
overlap|Why the third share matters|At three returned shares a single shared position gives anticommuting tests and square-root bias, even at meter error 1/4. With two shares all admissible blocks commute.|BINARY
batch|Direct finite certification|The maximum retention at zero bias is the group count times the sum of smallest capacities per transcript. Unequal capacities admit an exact integer overlap optimum.|BATCH
sample|A sealed population audit|Simultaneous hypergeometric inversion on all subsets bounds selection on the remaining actual slots without independent errors.|BATCH
again|Reusing a batch|With a single balanced transcript of size n and g groups, two different draws have bias (1−1/g)/(n−1) even though each draw is protected.|BATCH""".splitlines():add(*row.split('|'))
def peer(j,file,i,t,s):
    r=read('closing.json')['delta'][j]
    f,=[x for x in r['paths'] if x.endswith('/'+file)]
    node(i,t,s,'https://github.com/WILLxORxBILLY/obelisk-everything/blob/'+r['new']+'/'+f,'Closing peer statement. Selected reading only.')
peer(0,'PROOF.md','organic','Organic joint comparison','On the four-profile bank the first comparison alone misses the joint change at cases 2,3. Both comparisons suffice.')
peer(1,'PROOF.md','neg','Opposite spin labels','The projective record identifies opposite representatives of the 32 spin matrices and leaves one common bit undetermined.')
peer(2,'PROOF.md','sign','Twist sign','Unsigned arrow outcomes agree for the two twists. The minus-sector signed read recovers the twist on that subbank.')
peer(3,'PROOF.md','wall','Coarse wall','The coarse wall labels fail to force the fine lift on the peer witness bank.')
peer(4,'03b-joint.md','pencil','Joint Gram obstruction','In the specified four-block family the smallest squared full Gram defect is 192 despite two one-slot isometries.')
peer(5,'CORE-CXIII-RESOLUTION-WALL-AND-HIGHER-GLUING.md','glue','Condensation wall','In the pointed resolution model pair constraints already suffice for joint common labels.')
peer(5,'CORE-CXIV-SAME-ANNULUS-SPIN-QUATERNIONIC-C76.md','ann','Common carrier','The specified spin and C76 representation has sharp minimal real dimension eight.')
peer(5,'CORE-CXV-ORIGINAL-C76-UNLABELLED-ANNULUS-INTERFEROMETER.md','cross','Cross-sector coherence','One-use trace distance equals twice the trace norm of the cross-sector block on the annulus with spectator.')
peer(5,'CORE-CXVI-HISTORICAL-NAPPE-CLIFFORD-ANNULUS-SANDWICH.md','nappe','Historical Clifford crossing','A supplied odd quarter and its inverse surrounding the actual boundary operation read the twist via the nappe sign.')
peer(7,'Origin.lean','radial','Formal series','Under separated eps starting false, Radial.simultaneous gives a unique normalized formal solution satisfying both origin null equations.')
peer(8,'Loss.md','loss','Directed reversibility','On the stated shortest-path interval exact finite detection requires and suffices that mandatory permutation edges form a DAG and M≥2+H.')
node('next','What is really isolated?','Certify a quantitative upper bound on interaction of the protected tag with all later accessible records by a physical test on the same path.','HANDOFF.md','Open')
for row in """xii-event packet construction Issue the full packet, then substitute the last actor.
xiii-peer-packet packet instantiation Transport the packet to U.
xiii-peer-triple packet counterexample Unwrapped pairs preserve the marked grade.
xiii-packet same construction Apply two report policies on the same occurrence bank.
xiii-organic same shared-lemma Recompute joint coverage after composition.
xiii-same nine construction Test the whole record through the zero-reply cells.
xi-nine nine construction Partition singular addresses by the XI spread.
xiii-nine omit resource Omit frames from the calibration and balance the exchanges.
xiii-nine all counterexample A positive separating witness can miss a signed perturbation.
xiii-all full implication All charged directions can still vary.
xii-filter kernel shared-lemma Separate operator effects using a Bell input.
xiii-kernel span implication Intersect the marginal kernel with joint calibration equations.
xiii-span full implication A singular coefficient function is fixed at zero by the charge moment.
xiii-span rank implication Apply the rank and row-support bound.
xiii-span fixed implication Compute the sign sum on every native affine cell.
xiii-fixed tree resource Compare a nondegenerate panel with an adaptive split.
xii-price tree construction Reuse the triangular address update.
xii-transverse fixed shared-lemma Swap the exposed and audited roles of the panel.
xii-flag charge construction Pay for controlled observations of every waste share.
xiii-tree charge construction Use only charged representatives via preceding answers.
xiii-rank norm implication Minimum groups have disjoint output supports.
xii-odd response instantiation Keep the complete Bell parent fixed.
xiii-response herald implication Count slots on which off-target events vanish.
xiii-response forced implication Test which address pairs have disjoint support.
xiii-herald guess resource Separate rare identification from average guessing.
xiii-peer-pair guess shared-lemma Compare actual and reported joint records.
xiii-response span construction Two intact shares supply a common variation.
xiii-peer-welch minimax shared-lemma Supply the cyclic overlap and test after selection.
xiii-peer-orbit mass construction Allow coherent labels of repeated bounces.
xiii-mass minimax implication Optimize the joint mass before conditioning.
xiii-minimax tag resource Keep another orbit out of reach of the selector.
xiii-tag connected implication Invert the witness equations on the cycle.
xiii-connected rigid implication Connectivity at minimum dimension forces a tree.
xiii-peer-spin ann construction Retain the full spin representation.
xiii-peer-port glue construction Compare successive resolutions.
xiii-glue wall counterexample Common labels do not determine the lift.
xiii-ann cross construction Use both sectors of one carrier.
xiii-ann neg counterexample Projective input loses the common sign.
xiii-cross nappe construction Install the odd quarter operation.
xiii-nappe sign instantiation Apply the actual return to the arrow basis.
xiii-cross curve shared-lemma Evaluate the off-diagonal trace norm after filtering.
xiii-sign curve construction Include a correlated phase error.
xiii-curve spin implication Set the conditional error to zero.
xiii-nappe spin construction Reconstruct the detector in integer matrices.
xiii-same binary construction Hold the binary mark and the common side marginal fixed.
xiii-binary third counterexample Splitting the zero outcome permits selection while retaining perfect recovery.
xiii-span square construction Only the two nominal moments are needed for this estimate.
xiii-nine square implication Upper bound the complementary decoding error by the measured score.
xiii-square binary implication Zero error forces equality of the two Hilbert–Schmidt vectors.
xiii-response overlap shared-lemma Restrict the commutant of the actual Bell parent.
xiii-square overlap instantiation Test sharpness on pairs sharing one operand.
xiii-charge overlap construction Use a retained balanced bit from the private triangular update.
xiii-overlap next unresolved A later third share changes the accessible algebra.
xiii-norm batch instantiation Use actual transcript frequencies.
xiii-batch sample resource Trade a complete census for a finite sample.
xiii-batch again counterexample Two hidden draws correlate without replacement.
xiii-again next unresolved An observer can retain a future inventory label.
xiii-spin next unresolved Establish the availability of coherent arms.
xiii-rigid next unresolved Exclude return of the conjugate tag.
xiii-peer-c76 next unresolved Identify the physical phase operation.
xiii-radial next unresolved Formal null equations require a separate measurement implementation.
xiii-wall next unresolved Check the recorded lift.
xiii-loss next unresolved Reversibility of the actual directed edges needs verification.
xiii-pencil next unresolved Separate tests do not certify a common implementation.
xiii-sample next unresolved A finite sample still assumes every visible return has been declared.""".splitlines():
    a,b,k,c=row.split(' ',3)
    edges.append(dict(zip(['from','to','type','claim'],(a,'xiii-'+b,k,c))))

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
    top=t[:t.index('<section>')].replace('Obelisk VI · Reading a hidden phase','Obelisk XIII · Which records meet?').replace('Master VI','Master XIII').replace('Observation before decoding','Which records meet?')
    gr=t[t.index('<section hidden><h1>Follow'):t.index('const [graph,')].replace('JAN 02 2027','JAN 02 2027')
    lib=t[t.index('const $='):t.index(";['Orbit'")]
    tail=t[t.index('function button(n)'):t.index('for(let [id,fn]')].replace('six Master','thirteen Master')
    data=json.dumps([g,dict(bank=read('data/charts.json'),check=read('data/controls.json'))],ensure_ascii=False,separators=(',',':')).replace('</','<\\/')
    a,b=Path('plates.html').read_text().split('<!--script-->')
    Path('atlas.html').write_text(top+a+gr+'const [graph,schedule]='+data+';\n'+lib+tail+b+t[t.index('</script>'):])
