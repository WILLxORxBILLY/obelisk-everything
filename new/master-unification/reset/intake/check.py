"""Check exact snapshots, pinned passages, proof provenance and graph links locally."""
import hashlib,json,re
assert __debug__
from pathlib import Path
import subprocess as sp,sys
def git(*args):return sp.check_output(['git',*args]).decode()
def refs(p):return {k:v for v,k in map(str.split,Path(p+'.tsv').read_text().splitlines())}
a,b=map(refs,['../../continuity/intake/publication','refs'])
T={i:t for i,(k,t) in enumerate(sorted(b.items())) if a.get(k)!=t}
def files(i):
 k=sorted(b)[i]
 if k in a:return git('diff','--name-only','--no-renames',a[k],b[k]).splitlines()
 return git('show','--pretty=','--name-only',b[k]).splitlines()
def docs(i):return [p for p in files(i) if p.endswith('.md')]
def read(i,j):return git('show',T[i]+':'+docs(i)[j])

assert set(a)<=set(b)
assert all(re.fullmatch('[0-9a-f]{40}',x) for x in list(a.values())+list(b.values()))
for x in set(b.values()):assert git('cat-file','-t',x).strip()=='commit'
changes=[]
for i,t in T.items():
    k=sorted(b)[i]
    diff=a[k]+'..'+t if k in a else None
    changes.append(dict(head=k,old=a.get(k),new=t,commits=sorted(git('rev-list',diff).splitlines()) if diff else None,
        paths=sorted(x for x in git('diff','--no-renames','--name-only','-z',a[k],t).split('\0') if x) if diff else None,
        subject=git('log','-1','--format=%s',t).strip()))
print(len(b),'heads',len(T),'new or changed',len(b)-len(a),'new refs')
print(len({x for row in changes for x in row['commits'] or []}),'distinct interval commits',sum(len(c['paths'] or []) for c in changes),'net paths counted by changed existing head')
def check(file,data):
    out=json.dumps(data,ensure_ascii=False,indent=1)+'\n'
    if sys.argv[1:]==['--write']:Path(file).write_text(out)
    assert Path(file).read_text()==out
check('changes.json',changes)
def h(s):return hashlib.sha256(s.encode()).hexdigest()
url='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'
nodes=[];edges=[];pins=[];prefix='viii-head-'
for row in """1 0 9 11|record|Record versus event|A fixed record can force an answer without choosing, scheduling or authenticating an act. The archive, canonical and main refs coincide at this snapshot.
2 0 3 10|custody|Earlier snapshot|The afternoon custody report counted 62 heads at 13:39:44 UTC. Its comparison base is the 08:00 checkpoint.
3 0 585 589|written|Before and after|Ellis corrects the location claim. A writer need not be absent from its own places.
6 24 9 12|weights|Keeping an observation|Keeping a record restricts the firing orbit in the reader model. One retained item already introduces a free weight for one pair.
7 2 3 9|partial|Drive coverage|The partial copy reports 36 files with six redacted. It cannot establish original byte identity for those six.
9 0 3 5|premise|Conditional chains|The chain treats earlier selection decisions as testable hypotheses, including any claim applying to every run.
10 4 3 9|limits|Scope of small models|The visual audit separates next-act and same-bearer questions. Its small discrete tests make no physical occurrence claim.
11 1 7 17|reader|Language checks|The language session reports 58 programs and 3,748 claims in its own bank and pairs positive with inverted assertions.
15 8 7 15|seal|Intermediate cuts|For the stated additive test detecting all proper writes on the specified tree, the least group has four elements and is the binary plane.
16 5 7 8|pressure|Occupied anchors|In the fork report, two independent six-label blocks at an occupied six-flat obstruct a seven-product realization.
19 19 9 17|mask|Tracial challenge|An independent uniform native grade in the installed 16-level bank replaces its state by the tracial state with the hidden marginal retained.
19 19 17 29|storage|Storage from a reset|With the hidden dimension capped at 16, pass h above 15/16 forces dimension 16. The hidden channel is within half-diamond error 16(1−h) of a unitary for a newly installed input.
19 19 54 62|stock|Unrefreshed memory|With no replenishment and independent visible tracial inputs, n consecutive reset passes have probability at most m/16ⁿ for hidden dimension m.
19 19 66 76|exchange|Forcing exchange|Under the cap, with one fixed interaction on both calls, perfect charged-ray tests force a local exchange with scalar square exactly for a connected spanning ray menu.
19 15 3 11|spare|Memory crossing the cut|A first-use complete depolarization permits paired-test pass at most (1+min(1,K/256))/2 for K persistent states. A hidden 256-state strategy attains perfection.
19 8 11 16|wire|What has to count|The two-handle erasure theorem counts all writer-to-reader pathways through its finite specimen, including clocks, shared quantum resources and omitted wires.
30 1 5 10|rank|Disclosure rank|For finite public disclosure patterns of maximal sensor and request rank r≥3, worst-case turn price stabilizes by n=2r−1, sharply.
31 20 3 5|fixed|A stable target|On the stable 4,320-state bank, at least 16 signed states need at least 19 readings and six turns on the same run.
34 10 7 10|whole|Whole versus part|The whole-change study separates the negative physical incidence result from its positive response theorem.
36 2 3 7|release|Private histories|On the moving 135-position test, a width below 50 would require genuinely private pre-release histories. The current-position restriction matters.
37 8 5 10|width|Two writes|The report leaves 19≤Q≤64 at minimum persistent memory, with each single-slot sharp question erased for a putative Q≤32 sender.
38 9 6 9|markov|Descent on profiles|For a one-bit hidden line z and charged s, the next expression under the dual turn is well defined exactly when s·z=0.
38 10 7 24|flip|A returning pair|When v is the inverse comparison image of z, the paired dual turns s and s+v add (u·s)z to every profile satisfying u·v=0.
38 4 9 23|catalogue|The full character set|On each repair all 16,384 characters are implemented by at most two charged pairs. Exactly 6,080 and 4,544 nonidentity controls need one pair respectively.
38 4 25 38|safe|Chart agreement|Only 4,096 or 1,024 paired controls respectively give the same visible expression in both charts even outside the returning sector.
39 2 9 16|vii|Paired reset premise|The previous paired inference requires independent matched preparations. A common conjugation choice can imitate a fixed motion on the real transcripts.
40 2 5 9|completion|Settled contacts|The VI write identity uses completed discrepancies. The cold circuit proposal still requires a marked return and settled contacts.
44 3 3 9|station|Next station|A local controller can constrain the next effective station, while a schedule with no further effective engagement remains admissible under the dictionary.
45 5 3 5|act|Identity of acts|Under act identity and F2, a total ordering of the finite cube has a first act, yet unbounded rank permits a beginningless history.
45 0 3 9|past|Past parents|For L consecutive distinct nonzero acts explained by positive products using k distinct earlier parents outside the block, L≤3·2^(k−2)−k.
49 2 7 10|sheet|Two sheets|The two proof sheets carrying a generalized kernel case do not supply a source bit.
52 7 5 8|factory|Success without reset|A stationary private qubit with arbitrary controlled unitaries supports a six-contact heralded cat protocol. Its success effect is I/17 even after earlier failures.
52 12 5 16|return|Relative restoration|The successful 101 branch has scalar private action, restoring the input of that attempt. Earlier failed attempts can have changed the private state.
52 12 25 29|blind|Unobservable rotation|If the same private rotation acts at every contact with irrational relative eigenphase, no positive count restores all entangled private inputs.
55 1 5 9|role|Who moves next|Unordered symmetric input does not select a deterministic directed first contact. Charge on the recipient can distinguish roles after a cross-hit.
60 0 3 7|tower|Persistent losses|The passive model reports a nondecreasing normalized fast deficiency under prime-power extension.""".splitlines():
    place,k,title,s=row.split('|')
    i,j,first,last=map(int,place.split())
    blob=read(i,j)
    assert 1<=first<=last<=len(blob.splitlines())
    passage='\n'.join(blob.splitlines()[first-1:last])
    path=docs(i)[j]
    source=url+T[i]+'/'+path+f'#L{first}-L{last}'
    pins.append(dict(key=k,head=sorted(b)[i],commit=T[i],path=path,first=first,last=last,source_sha256=h(blob),passage_sha256=h(passage)))
    status='Peer statement, selected passage. No full independent replay.'
    if k in ('flip','catalogue','safe'):status='Peer statement with independent finite checks in characters.py.'
    nodes.append(dict(id=prefix+k,title=title,statement=s,source=source,status=status))
assert {p['commit'] for p in pins}==set(T.values())
check('pins.json',pins)
for row in """uniform|Blind classical reset|On each 14-dimensional returning expression space, exact fair flips for every sequence of k nonzero queries force 14k private bits of entropy for a blind preselected word list.
clock|Observed length|If length is visible and reset must hold conditional on it, four charged attempts per word are necessary and sufficient in the paired library.
frozen|Unmixed classes|Requiring chart agreement of final expressions off the returning sector freezes precisely three or fifteen nonzero expression classes on the respective repairs.
shared|When reuse works|Reusing a uniform character gives independent fair flips exactly on a linearly independent sequence of exposed queries.
ray|A protected hidden sign|Even a fully mixed classical bit admits two orthogonal perfectly remembered X eigenstates under the coherent permutation lift of these words.""".splitlines():
    k,t,s=row.split('|')
    nodes.append(dict(id=prefix+k,title=t,statement=s,status='Written proof with finite checks',source='CHARACTERS.md'))
for row in """record station obstruction The next effective station can be forced conditional on engagement while scheduling remains free.
station act unresolved Identifying acts with distinctions changes the admitted cases and demands a separate ordering premise.
role station unresolved The first directed activation requires a role selector or asymmetric incidence.
mask storage construction The tracial challenge is the input to the one-call rank estimate.
storage stock shared-lemma Defer the readings and apply the rank argument to the joint input.
storage exchange construction Compare overlaps of the unitary storage maps on a connected ray graph.
wire storage resource A hidden cap must account for the whole accessible specimen.
spare vii obstruction Dependent uses can pass by carrying a common label.
factory return instantiation Selecting just one of the six-contact factory settings yields a scalar action on success when nonzero.
blind return obstruction The scalar branch has no uniform positive probability on a blind update.
markov flip construction Both charged axes descend yet their product can write to the invisible line.
flip catalogue construction Compose paired actions by addition of the character labels.
catalogue uniform construction Use the full dual as the menu of conditional bit flips.
uniform clock resource Observed lengths require the same Fourier law conditionally.
safe frozen implication The annihilator of the chart-safe subgroup is unmoved.
uniform shared resource Reusing a character imposes linear dependence constraints.
flip ray obstruction The hidden Pauli X has two fixed eigenprojectors under every allowed actuator.
shared vii obstruction Individually fair flips can recur in a correlated history.
ray vii obstruction Classical mixing does not certify the coherent reference.
weights uniform unresolved The actuator orbit alone does not supply private uniform weights.
return vii obstruction Returning an earlier private state need not decouple it from the prior record.
whole wire unresolved An incidence claim needs control over the full material cut.
limits station unresolved A small discrete permission model does not establish physical progress.
seal completion shared-lemma Distinguishing intermediate from completed records requires a cut specification.
premise act unresolved Act identity is an explicit conditional premise.""".splitlines():
    x,y,k,s=row.split(' ',3)
    edges.append({'from':prefix+x,'to':prefix+y,'type':k,'claim':s})
import graphlib
g=graphlib.TopologicalSorter()
ids={n['id'] for n in nodes}
for e in edges:
    assert e['from'] in ids and e['to'] in ids
    g.add(e['to'],e['from'])
list(g.static_order())
check('graph.json',dict(nodes=nodes,edges=edges))
print(len(pins),'pinned passages for',len(set(T.values())),'distinct new or moved tips',len(nodes),'nodes',len(edges),'links PASS')
