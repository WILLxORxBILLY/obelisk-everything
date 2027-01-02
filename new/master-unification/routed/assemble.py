"""Merge the released graph with source-pinned continuations and embed the measurements."""
from pathlib import Path
import json,re
def read(path):return json.loads(Path(path).read_text())
nodes=[];edges=[]
def node(id,title,statement,source,status="Written proof and component checks"):
    nodes.append(dict(id=id,title=title,statement=statement,source=source,status=status))
node("uniform","Universal menu","A clean prepared bank for every NOT, CNOT and Toffoli with a permanent record of every F18 comparison needs exactly 2ⁿ−2 mutable residents for n≥3 with freely wired charged stock.","CLEAN.md")
node("same","Equal records","A common transcript acts by an invertible binary mixing of resident indices and a fixed translation. Each projected column space including constants is preserved.","CLEAN.md")
node("loader","Loading obstruction","On the 10 moving pair a common log cannot take one grade difference 1 and produce an extra slot difference 6 from fixed helpers.","LIFT.md")
node("rails","Signed turns","On the prepared charged bank four binary auxiliary slots suffice and are necessary under affine auxiliary control with one common sheet direction. Five issued turns per command suffice.","LIFT.md")
node("layers","Acquired comparison panel","Repeated all-pairs production on J8 stabilizes at sizes 8,20,68,120. Three hot-production layers are optimal under parallel access.","LIFT.md")
node("odd","Restricted inversion","All 255 nonzero differences occur in 28 odd-grade pairs each. Thus labelled distances on the actual 120-case bank recover all nonzero panel weights.","TRANSPORT.md")
node("endpoint","Four paid products","Positioning one endpoint of each of 15 directions against a perfect six-element cover takes exactly four shared ANDs under the stated free affine decoder contract for explicit outputs.","TRANSPORT.md")
node("spectra","Changing the spectral demand","Charging the sharp transport tests raises 256,121,120 dimensions to 425,7680,10920 respectively. The signed permutation representation and the terminal service are specified.","TRANSPORT.md")
node("crosscheck","Independent corner check","The 85- and 28-dimensional common spaces on the aligned and all-odd partner sets are recovered via rational incidence ranks.","branches/late/SHARP.md")
node("rail17","Seventeen binary slots","For each frontier choice, binary encoding of the ordered endpoints and a linear orientation read needs 17 slots with uniform comparison logs. Two independent order-five actions force the last slot.","TRANSPORT.md")
node("leak","Routed macro obstruction","Each moved input has a singleton transcript fibre for any historical macro sequence. No nonidentity permutation can keep its own spectral read with a permanent complete transcript.","native/README.md")
node("cleaner","Cleanup can leak more","The 82-turn gate has 12 labels. Compiling an accessible-log repair back to the library yields 16 labels on the same inputs once cleaner hits are kept.","native/README.md")
node("triangle","Optimal selective tag","Actual hits 1 and 5 give three labels, optimal to recover the placed history after one known classical erasure. Two erasures are impossible.","december/Erasure.md")
node("audits","Accessible audit cost","In a binary common-direction code with constant new hits the minimal residual slots are the rank of old tags modulo retained bits and constants.","CLEAN.md")
node("loadprice","Nonlinearity of the sign","At minimum source size and with fixed affine commands no affine loading works. One shared product gives optimal D=14 and two give D=12, with one extra comparison beyond the closed future profile.","LIFT.md")
node("cornercheck","Final mask test","No six-bit triple passes the Corner tests at masks 31 or 63. Applying that test to arbitrary depth still requires a justified reduction.","branches/CLOSING.md","Lean component and scope challenge")
node("portable","Direct reconstruction","The new standalone relation is byte-identical to the 8192-response relation used for the 47 additional coordinate bound.","branches/CLOSING.md","Git object check")
node("rational26","Rational attainment","The two-wait report equates finite rational attainment with a specific series representation. Existence of that representation is open.","branches/CLOSING.md","Source report")
node("origin7","Generated or installed","Identical grade 7 and available roles cannot reveal pre-cut origin to profile-only continuations. An authenticated binary preparation receipt separates the two cases.","branches/CLOSING.md","Restricted written argument")
node("next2","Reversible recorder","Which interactions can clean a loaded variable record when all permanent histories are replaced by an explicitly coupled finite reversible recorder?","CLEAN.md","Open")
for line in """route leak obstruction The historical library has no nonidentity self-recording solution.
leak cleaner counterexample Recompiling the tag operation exposes the moving input.
same uniform implication The common action forces all even-weight functions into one linear projection.
same loader obstruction Even a second constant resident cannot add a new direction on a protected pair.
same audits implication Subtract the retained span and count independent residual rows.
audits next2 unresolved A reversible recorder breaks the fixed-transcript hypothesis.
uniform next2 unresolved Initial loading still needs a physical permission and mechanism.
hit triangle construction Use the historical one-erasure conflicts after gluing the signed edges.
triangle cleaner resource Permissible selective recording need not enable erasure of existing copies.
cleanup cleaner counterexample The external controlled product is insufficient once implemented by logged historical gates.
advance-corner rails construction Present constituents are realized on differences of two sheets.
advance-lift rails construction Four native binary slots update the source and orientation.
cornercheck loadprice resource Counting independent output columns survives arbitrary sharing and does not reorder a dependent product.
portable late-cut instantiation Both use the identical packed input table.
rational26 late-hidden shared-lemma Report 26 publishes the extraction and synthesis criterion.
layers origin7 counterexample Preparing a grade from two parents need not leave an observable origin record.
origin7 next2 unresolved Custody needs a physical link if the earlier source is to be identified.
layers loadprice construction The first joint-hit collision (2,4) selects a necessary fourth raw comparison.
loadprice rails construction Native queries prepare the four bits for the binary auxiliary action on known sources.
loadprice loader obstruction A Boolean product count alone supplies no coherent loader.
advance-lift loadprice resource Achieving the minimal carrier costs a second product at preparation.
rails loader obstruction The guaranteed input code needs a second varying profile.
advance-event rails resource A signed-change flag and an elementary hit are different tests.
advance-panel layers construction Generate the roster by actual produce and retain one parent per new value.
layers odd implication Reconstruct each production layer from the same measured odd bank.
advance-frame odd shared-lemma Quadratic character cancellation counts pairs.
advance-cover endpoint construction Give the selected pair an explicit orientation.
late-relations spectra resource Enlarge the service to include the sharp spectra of simultaneous transports.
crosscheck spectra shared-lemma Two independent stabilizer computations match.
spectra rail17 construction Binary implementation with all contacts positive.
uniform rail17 shared-lemma The projected column span is invariant under a uniform recorded word.
late-rigid rail17 resource Order-five symmetries are generated by the original actors.
late-cut audits shared-lemma Rank modulo retained data prices linear access in both cases.
late-register layers unresolved A closure schedule alone does not force an actual next event.
late-round layers unresolved Simultaneous layers have different sampling semantics from arbitrary prefixes.
late-hidden next2 unresolved A finite recorder needs one continuing state model.
late-projection endpoint resource Distinct output dimensions alone give a lower bound even for shared products.
advance-alias cleaner shared-lemma A new admitted pair invalidates a weaker calibration.""".splitlines():
    a,b,t,c=line.split(' ',3);edges.append(dict(zip(('from','to','type','claim'),(a,b,t,c))))
for prefix,fn in [('branches/','branches/graph.json'),('branches/late/','branches/late/graph.json'),('../','../data/graph.json')]:
    g=read(fn)
    for x in g['nodes']:
        if not x['source'].startswith('http'):x['source']=prefix+x['source']
        if x['id']=='route':x['status']='Open in release I • see linked obstruction'
        nodes.append(x)
    edges+=g['edges']
ids=set(x['id'] for x in nodes)
assert len(ids)==len(nodes)
assert all(x['from'] in ids and x['to'] in ids for x in edges)
graph=dict(nodes=nodes,edges=edges)
Path('graph.json').write_text(json.dumps(graph,indent=1,ensure_ascii=False)+'\n')
old=Path('../atlas.html').read_text().split('const [graph,records]=',1)[1]
records=json.JSONDecoder().raw_decode(old)[0][1]
rows=[list(map(int,s.split()[:5]))+[s.split()[5]] for s in Path('native/replay.log').read_text().splitlines()if re.fullmatch(r'\d+ \d+ \d+ \d+ \d+ [01]{17}',s)]
assert len(rows)==16 and len(records)==540
print(len(nodes),'nodes',len(edges),'edges',len(records),'ledger entries')
pack=[graph,records,rows,read('generated/layers.json'),read('generated/transport.json'),read('generated/lift.json')]
path=Path('template.html')
if path.exists():Path('atlas.html').write_text(path.read_text().replace('/*DATA*/',json.dumps(pack,ensure_ascii=False,separators=(',',':')).replace('</','<\\/')))
