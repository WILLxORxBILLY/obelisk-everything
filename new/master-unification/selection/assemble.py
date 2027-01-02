"""Merge the eleven previous graphs and current provenances. Embed the atlas offline."""
from pathlib import Path
import json,graphlib
def read(p):return json.loads(Path(p).read_text())
nodes=[];edges=[]
for p in ['../matching/graph.json','intake/graph.json']:
    g=read(p)
    for n in g['nodes']:
        if not n['source'].startswith('http'):
            n['source']=str(Path(p).parent/n['source'])
            assert Path(n['source'].split('#')[0]).exists(),n
        nodes.append(n)
    edges.extend(g['edges'])
def node(i,t,s,f,status='Written theorem with finite controls'):
    nodes.append(dict(id='xii-'+i,title=t,statement=s,source=f,status=status))
def add(i,t,s,f):node(i,t,s,f+'.md')
for row in """twins|Two histories, one signed gate|Opposite integral lifts require eight total turns. The two indicated four-letter words give the same signed operation in both charts and attain eight.|TWIN
all|All 4,480 scalar orientations|Every E orientation has length-eight paired programs using the 88 common actors. They differ at four positions and preserve each chart’s whole gate with opposite E₈ signs.|TWIN
replace|Retain the original signed E action|Four substitutions with reordering change the integral sign while preserving the literal E gate. U differs for this witness.|TWIN
meter|An inside comparison on the live register|After the first actor a double pulse about 4 gives output grades 10 and 62. They have opposite comparison against 6. One extra clean binary factor suffices for 16 input levels.|TWIN
route|A read route for every pair|The five possible comparison labels 6,37,38,47,54 suffice over the stored pairs. One is used per known pair, at distance at most one from 6.|TWIN
post|The accepted spectator|For a positive substate of a product of mass g the unnormalized trace distance to replacement with its own spectator is ≤g(1−g). Equality is a commuting projection with constant weighted partial trace.|product/README
robust|Exposure after imperfect mixing|For an actual joint state within β of replacement the accepted substate bound increases by at most 4gβ. Completing the good filters recovers the prescribed nominal trajectory.|product/README
delay|Last exposed discard|Isolating all nominal discards on the final L contacts bounds the accepted spectator error by (b_bad+gβ_L)/p under the product action.|product/README
skew|The 120 locally invisible sectors|Each skew grade gives two orthogonal accepted sectors hidden from all local real tests even on repeated copies. One shared rebit pair of concurrence C gives optimal success (1+C)/2.|product/README
odd|One reset builds the higher-order state|N identical tracial resets with paired waste produce precisely the 2N+1 register encoding. Any proper subset of waste decouples, while the full address restores the input.|parity/README
recover|How correction competes with selection|For M equal syndrome cells, L classical recovery labels and success p, the optimal conditional entanglement fidelity is min(M,L/p)/256.|parity/README
geom|Measuring quaternionic split variance|The 135 separate positive-parity biases Q give Var(t)=(16ΣQ⁴−5/3)/54. The minimum worst balanced bias 1/6 is attained precisely on flat real rays.|parity/README
wyner|One bit versus exponential support|Flat rays at horizon n=2N+1 give noise parameter 1/3. The older minimizing conditional law needs 1+2^(n−1) labels while the acceptance test needs one running parity bit.|parity/README
flag|A repeatable question on all shares|One protected flag measures any linear sign on the net address with no change inside its eigenspace. The local controlled gate costs two charged turns for skew and four for symmetric.|READ
weight|Weighted exact charge acquisition|With those query prices the optimal worst and mean costs are m+2 and m+1 units, each unit 4N positive turns for the installed paired waste fixture.|READ
joint|A physical history carries one charge bit|Record which of two equal signed programs the source used, selected by the net address charge. Delivery on the zero charge can produce Bell bias 15/32 with zero faulty live terms.|PRICE
filter|The complete record criterion|A corrected tracial reset survives every record filter iff the unnormalized record matrix at each output address equals the unconditional record divided by the alphabet size.|PRICE
walsh|A single sign can require full averaging|An independent random grade on a classical linear leak of rank r costs r bits. For the nonsingular charge leak it costs 2m, even under mixtures of affine symplectic permutations.|PRICE
packet|The common divisor law|For a classical record with fibre counts n_j, arbitrary private permutation recoding costs 2m−log₂ gcd(n_j) fresh signs.|PRICE
price|Five fresh signs and three products|Against the charge alone, at dimension 2ᵐ the sharp attainable circuit region is s≥m+1 and s+k≥2m. A triangular reversible recoding realizes every corner.|PRICE
transverse|Which transcripts can escape together?|For a fixed comparison panel of polar rank 2t released with charge, the exact region is s≥min(2m,m+t+1), s+k≥2m. One recoder can protect either of two prescribed commuting panels.|PANELS
nine|The ninth possible frame|If the charge and any single XI frame can escape, every singular input requires fully uniform output. The minimum is eight fresh signs, even with unrestricted private tables.|PANELS
eight|Omit any one frame|For any prescribed eight of the nine frames, only one read with charge, seven signs are necessary and sufficient. A reversible table attains the price for every omission.|PANELS
fusion|Defect dimension and joint records|If both boundary labels on a fixed address escape with charge, minimum fresh signs are min(2m,m+1+2 log₂ Δ) for pointed defect dimension Δ.|LOOP
walk|What a closed walk retains|Let K be the intersection of all traversed boundaries. Joint escape with q costs min(2m,2m+1−dim K), reaching eight on an eight-turn closed walk in both charts.|LOOP
event|Exactly one actual delivery|For H≥1 hot single-actor deliveries allowed, with faithful parity, an autonomous reversible exact-one monitor needs and suffices with ⌈H/2⌉ extra states. Unbounded irreversible monitoring costs one event-coupled latch.|LOOP
short|The price of a missing operation|When s+k<2m the minority branch has Bell distance at least 1/[2(d−1)] and the majority at least 1/[2(d+1)]. Hyperplane noise attains both.|PRICE""".splitlines():
    add(*row.split('|'))
def peer(index,f,i,t,s):
    item=read('intake/closing.json')['delta'][index]
    path,=[x for x in item['paths'] if x.endswith('/'+f)]
    node(i,t,s,'https://github.com/WILLxORxBILLY/obelisk-everything/blob/'+item['new']+'/'+path,'Peer result at closing snapshot. Selected passage only.')
peer(0,'PROOF.md','fixed','Silent occurrence','In the rank-four fixture eight profiles remain fixed. Joint original and current comparisons leave issuance free on the fixed locus.')
peer(1,'04a-cuts.md','cut','Round continuous angles','For the stated stabilizer input and Pauli rotations, the maximum retained Schmidt rank is attained with identity or quarter turns.')
peer(2,'CORE-CIV-ARF-ENTROPY-DECISION.md','civ','Square oracle decision','At J8 four optimal adaptive comparisons give Bayes correctness 3/4 while the entropy-optimal fixed panel gives only 17/32.')
peer(2,'CORE-CV-ARF-MINIMAX-GAME.md','cv','Worst-case sign prediction','For positive linear-query budgets k up to m, the randomized adaptive minimax correctness is (1+2^(k−m−1))/2.')
peer(2,'CORE-CVII-ROBUST-QUATERNIONIC-DIMENSION.md','lcs','Operator-norm dimension test','On the specified 20-equation fixture, operator row errors below 1/√663 force real dimension divisible by 16 and complex dimension divisible by 8.')
peer(4,'README.md','rays','Four rays in a phase simulation','If four visible rays are never reached on identity paths, the stated phase task has worst infidelity at least 1/(N²+1).')
peer(5,'Incidence.md','spare','Physical incidence','An equal-action spare with hidden rerouting can defeat physical incidence at every depth of a grade history.')
def release(j,name,i,t,s):
    r=read("intake/release.json")["delta"][j]
    f,=[p for p in r['paths'] if p.endswith('/'+name)]
    node(i,t,s,'https://github.com/WILLxORxBILLY/obelisk-everything/blob/'+r['new']+'/'+f,'Peer result at release. Selected statement only.')
release(0,'CORE-CIX-NATIVE-SYMTFT-BOUNDARY-BRIDGE.md','cix','Pointed boundary change','In the plus space the charged distance is m−dim(L∩M), twice log₂ of the relative pointed defect dimension.')
release(1,'HANDOFF.md','trace','Specific trace rescue','For the precise six-call input of report 1948 the continuation requires at least eight more calls. The unrestricted interval is still 12–34.')
release(2,'Menu.md','menu','Moving actor criterion','With feasible independent windows of nonzero change and one extra contact allowed, singleton delivery is forced exactly when every menu actor is hot at both window endpoints.')
node('next','Unknown mixtures of records','Determine the least cost when only a bound on the record channel is calibrated, including correlations with nominal waste and intermediate turns.','HANDOFF.md','Open')
for row in """xii-peer-lift twins construction Keep both lifts of the same word.
xii-peer-words replace construction Preserve the full signed matrix in the repair search.
xii-peer-scalar all instantiation Apply the count after constructing the complete menu.
xii-twins all construction Split the common mates between the beginning and the end.
xii-twins meter counterexample Uninterrupted matrix equality rules out even coherently controlled endpoint access.
xii-fixed meter construction Intervene where the branch still matters.
xii-all route construction Use the common four-turn interval of each certificate.
xii-meter route construction Transport the meter axis by at most one turn.
xi-next post implication Control normalization against the selected spectator.
xi-rate robust instantiation Import the explicit twelve-contact estimate.
xii-post robust implication Apply the bounded functional calculus multiplier.
xii-robust delay resource Pay for a suffix of isolated waste.
xi-risk delay implication Keep the whole-run accepted fault mass.
xii-post skew instantiation Bell subset projections attain the product bound.
xi-nine skew construction Split grades by their transpose signs.
viii-fresh odd construction Use the actual uniform visible label.
xii-odd recover resource Retain only a priced number of correction labels.
xii-odd geom construction Use one parity as the selection event.
moment5 geom instantiation Substitute the measured fourth moment.
hist-01 wyner instantiation Check the older optimizer branch at λ=1/3.
xii-geom wyner implication Double each parity bias to obtain the noise magnitude.
xii-odd peer-schmidt construction Condition on symmetry of the waste address.
xii-peer-arf flag construction Encode the refinement by the observed address.
xii-odd flag construction The Bell shares are comparison eigenvectors.
xii-meter flag shared-lemma Reuse a controlled signed involution.
xii-flag weight resource Price queries by their controlled rotations.
xii-peer-alphabet weight resource Distinguish query depth and pulse cost.
xii-civ peer-predict instantiation The uniform prior gives identical prediction scores.
xii-civ cv resource Replace a uniform label by a fixed adversarial one.
xii-cv weight resource Affine symmetrization can change pulse prices.
xii-meter joint construction Retain the measured program bit as a real record.
xii-peer-schmidt joint construction Read the resulting selected channel by a Bell input.
xii-joint filter counterexample Passing all live slots can still fail complete reset.
xii-filter walsh implication Diagonalize independent corrections by the returned characters.
xii-filter packet instantiation Count the preimages in each record fibre.
xii-packet price implication Construct the optimal packets with reversible gates.
xii-walsh price resource Permit access to the private address.
xii-price short implication A missing gate or sign leaves an unbalanced character.
xii-price transverse resource Use both exposed and hidden coordinates in each product update.
xii-weight transverse construction Keep the whole decision transcript instead of just its last answer.
xii-filter nine implication Invert the singular comparison matrix on the majority charge.
xi-nine nine construction Cover every singular character by the nine actual frames.
xii-transverse nine counterexample Equal costs per panel need not hold for an unknown choice.
xii-nine eight resource Retain only the constraints from the remaining eight frames.
xii-eight next unresolved Determine the price for shorter menus or uncertain joint records.
xii-transverse fusion implication Compute the polar rank of the sum of two singular frames.
xii-cix fusion instantiation Use the comparison kernel of the boundary relation.
xii-fusion walk implication Replace the pair by the full intersection.
xii-menu event counterexample Two extra contacts can defeat a single hot endpoint.
xii-walk event shared-lemma Repeating the same charged turn restores its binary action.
xii-event next unresolved Verify event coupling on an independently attached source.
xii-trace next unresolved A bound on calls at a prescribed input does not identify the source.
xii-spare next unresolved Exclude untested routes for the actual record.
xii-price next unresolved Extend the exact price to uncertain joint records.
xii-cut next unresolved A rank bound need not control conditional output.
xii-lcs next unresolved A calibrated operator dimension does not identify the outgoing record.
xii-rays next unresolved The phase-controller lower bound requires its own simulated interface.
xii-route next unresolved Remove the paired-word promise or quantify its calibration.
xii-skew next unresolved Test the role of a correlated shared reference.""".splitlines():
    a,b,k,c=row.split(' ',3)
    edges.append(dict(zip(['from','to','type','claim'],(a,'xii-'+b,k,c))))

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
    top=t[:t.index('<section>')].replace('Obelisk VI · Reading a hidden phase','Obelisk XII · What the live record keeps').replace('Master VI','Master XII').replace('Observation before decoding','What the live record keeps')
    gr=t[t.index('<section hidden><h1>Follow'):t.index('const [graph,')].replace('JAN 02 2027','JAN 02 2027')
    lib=t[t.index('const $='):t.index(";['Orbit'")]
    tail=t[t.index('function button(n)'):t.index('for(let [id,fn]')].replace('six Master','twelve Master')
    data=json.dumps([g,dict(loop=read('data/loop.json'),twins=read('data/twins.json'),meter=read('data/meter.json'),privacy=read('data/privacy.json'),trigger=read('data/trigger.json'),stock=read('data/stockE.json'))],ensure_ascii=False,separators=(',',':')).replace('</','<\\/')
    a,b=Path('plates.html').read_text().split('<!--script-->')
    Path('atlas.html').write_text(top+a+gr+'const [graph,schedule]='+data+';\n'+lib+tail+b+t[t.index('</script>'):])
