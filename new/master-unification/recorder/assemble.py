from pathlib import Path
import json,graphlib
def read(p):return json.loads(Path(p).read_text())
nodes=[];edges=[]
def add(id,title,statement,source,status='Written proof and finite replay'):
    nodes.append(dict(id=id,title=title,statement=statement,source=source,status=status))
add('core3','Two residents','A raw grade and an odd marker support all 304 starts reachable from blank starts. Both feedback directions are necessary on this encoding. K² reads the joint predicate into the orientation bit.','MACHINE.md')
add('rot3','Four-letter rotation','Fourteen turns are necessary and sufficient for the specified oriented three-cycle over X,1,2,3 on all target starts.','SWITCH.md')
add('sw3','Full-target switch','An immutable actor controls a silent pair by one comparison in at most 74 turns. An odd conditional single turn is impossible in this interface.','SWITCH.md')
add('nc3','Bounded width','Polynomial-length fixed-target programs on independent binary input grades recognize exactly nonuniform NC¹. A NAND-depth d formula costs at most 75·4^d calls.','SWITCH.md')
add('borrow3','The missing correction','Applying U,D,U,D restores the borrowed bit and every intended grade. Omitting the final phase adjustment gets 24 oriented starts wrong.','MACHINE.md')
add('meter3','A reversible hit bit','Eight separable products are necessary and sufficient for the rank-eight pair comparison. One reusable meter grade works on all 28,800 pair and bit starts.','MACHINE.md')
add('no3','Permanent split','Inputs 2 and 5 start C-linked with only difference 7. K requires marker difference 6. Equal permanent hit logs cannot do this even with constant helpers.','MACHINE.md')
add('co3','Closed experiment','The packet (AKCK)⁴ resets source and monitor on every start in 20,240 turns including launch and unload. The serial Walsh emitter uses 3,576 further turns.','MACHINE.md')
add('bridge3','Faithful pulse','Which local coupling realizes a whole commanded update, leaves only orbit-safe evidence, persists at calibrated gain and distinguishes a stopped prefix?','README.md','Open physical requirement')
add('compass3','Block correction','With n trusted initial directions, generic extra calibrated angular blocks number m₀+e+2t for e erased and t wrong. The historical rank sequence still needs a trace to reach 20.','https://github.com/WILLxORxBILLY/obelisk-everything/blob/80433dbab706eb975d661f4a8520ac09d7e44f1f/new/joint-acquisition-frontier/FAULT-TOLERANT-CURVATURE-COMPASS-20270102.md','Peer theorem under calibration')
add('conj3','Lawful extension','On known frame word g, a fixed algorithm can first undo g on the grade, consult, and return along g, with exactly 2|g| extra issued turns and no additional spectral tests of g.','README.md','Written construction')
add('prot3','Silent quartet','Pairwise silent grades admit Pauli transvection lifts with arbitrary scalar commutator signs and scalar squares exactly for independent lists. Two corrections suffice for 1,7. Adding 8 and 14 creates a minimal obstruction.','PROTECTED.md')
add('ref3','Moving reference','The number of required Z tag qubits equals the dimension of the grade relation space. At this minimum each word flips the frame by the parity of its letter counts against a relation basis, up to invertible coordinates.','PROTECTED.md')
add('sync3','One common return test','On the quartet 1,7,8,14 under the minimum tagged realization, reference return on A,C,K coincides with permission to disclose the oriented return bit on the entire bank.','PROTECTED.md')
for pre in ['late','history','return','scale','../routed']:
    part=read(pre+'/graph.json')
    for a in part['nodes']:
        if not a['source'].startswith('http'):a['source']=pre+'/'+a['source']
        nodes.append(a)
    edges+=part['edges']
for line in """layers rot3 construction Pair selection from the positive production roster.
force rot3 construction Twenty-four joint-hit grades survive the two-class test.
hist3-dec rot3 shared-lemma An ordered hot plane provides a three-cycle.
rot3 sw3 construction Remove either orientation by three repeated rotations and two fixed pairs.
sw3 nc3 implication A commutator implements a conjunction on a common destination.
sw3 meter3 construction Apply the dual basis expansion to a private bit.
nc3 core3 construction The polynomial recursion supplies all fixed-degree control terms.
rails core3 construction Substitute the auxiliary formulas before compiling the physical turns.
loadprice core3 resource Direct control by the raw grade replaces the no-grade-feed restriction.
borrow3 core3 construction Correct the grade-sensitive central sign on the live return.
same no3 obstruction The projected column span cannot contain the required new direction.
core3 no3 obstruction The obstruction is on the same installed command boundaries.
next2 meter3 construction A private reversible tag is restored across its own monitored turn.
hist3-seven sc3orbit instantiation One charged comparison repairs the sixteen missing pairs.
core3 co3 construction Implement the word and prove closure on the source.
sc3walsh co3 construction Gray order changes one held probe per emitted symbol.
ret3-safe co3 construction The public detector is a scheduled charged circuit.
core3 ret3-detector instantiation K reduces to AC on one invariant sector.
core3 sc3cost construction The original spectral price is preserved before requesting the audit.
sc3frame conj3 resource Storing a known transport word differs from storing a minimal live frame.
spectra conj3 resource Testing the spectrum of the transport is an extra demand.
compass3 sc3signal shared-lemma Surviving distance is measured on the common honest coordinates.
six compass3 resource Rank and comparison filters demand a calibrated physical front end.
geometry sc3radius resource Detector prices distinguish real scale and normalized count.
hist3-pn nc3 resource Bounded-width simulation does not construct a polynomial-time separating sequence.
hist-B03a prot3 instantiation Permutation CNOT supplies a conditional protected interface.
hist3-pauli prot3 shared-lemma Fixing Pauli grades leaves character freedom.
end3-css prot3 construction The canonical sign defect can be corrected on the full space.
end3-wick hist3-trace shared-lemma The grouped determinant supplies the trace hypothesis.
end3-sync bridge3 obstruction Preserving every canonical sector during the emitted word forbids a required comparison.
prot3 ref3 construction Add a Z coordinate to resolve each independent relation.
ref3 sync3 instantiation A single relation with four nonzero coordinates forces a flip on every letter.
ret3-safe sync3 implication The only unsafe words have an odd number of reflections.
sync3 bridge3 unresolved The common flag does not enact a protected controlled pulse.
prot3 bridge3 unresolved A dependent silent quartet must transfer some action away from the data algebra.
hist-B03a bridge3 unresolved A permutation code still needs protected implementation of the conditional operator.
hist-S1 bridge3 unresolved A discarded subsystem simulation does not certify coherent source return.
ret3-custody bridge3 unresolved Grade substitution cannot exclude a hidden sheet change.
co3 bridge3 unresolved A reversible word can still stop before the next act.
no3 bridge3 obstruction A persistent record of every hit is incompatible.
sc3signal bridge3 resource Physical separation must exceed the honest noise margin.
ret3-progress bridge3 unresolved The root sequence counts productive events conditionally.""".splitlines():
    a,b,t,c=line.split(' ',3)
    edges.append(dict(zip(('from','to','type','claim'),[a,b,t,c])))
ids={n['id'] for n in nodes}
assert len(ids)==len(nodes)
sort=graphlib.TopologicalSorter()
for a in ids:sort.add(a)
for e in edges:
    assert e['from'] in ids and e['to'] in ids,e
    sort.add(e['to'],e['from'])
order=list(sort.static_order())
rank={}
for a in order:rank[a]=max([rank[e['from']]+1 for e in edges if e['to']==a]+[0])
graph=dict(nodes=nodes,edges=edges,level=dict(sorted(rank.items())))
Path('graph.json').write_text(json.dumps(graph,ensure_ascii=False,indent=1)+'\n')
print(len(nodes),'statements',len(edges),'typed edges, acyclic, longest path',max(rank.values()))
if Path('template.html').exists():
    mp=[read('data/machine.json'),read('data/public.json'),graph]
    Path('atlas.html').write_text(Path('template.html').read_text().replace('/*DATA*/',json.dumps(mp,separators=(',',':'),ensure_ascii=False).replace('</','<\\/')))
