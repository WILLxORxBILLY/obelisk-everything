"""Verify the Master VII closing delta offline. Use --write to recreate closing.json."""
from pathlib import Path
import subprocess as sp,json,hashlib,sys
assert __debug__
def refs(p):
    rows=Path(p+'.tsv').read_text().splitlines()
    vals={k:v for v,k in map(str.split,rows)}
    assert len(vals)==len(rows)
    return vals
def git(*args):
    return sp.check_output(['git',*args])
a,b=refs('refs'),refs('closing')
assert set(a)==set(b)
delta=[]
for k,t in sorted(b.items()):
    if a[k]==t: continue
    c=sorted(git('rev-list',a[k]+'..'+t).decode().splitlines())
    p=sorted(git('diff','--no-renames','--name-only','-z',a[k],t).decode().rstrip('\0').split('\0'))
    delta.append(dict(head=k,old=a[k],new=t,commits=c,paths=p))
def docs(i):
    return [p for p in delta[i]['paths'] if p.endswith(('.md','.lean','.py','.obl')) and (p.endswith('.md') or i==13)]
def read(i,j):
    return git('show',delta[i]['new']+':'+docs(i)[j]).decode()

nodes=[];edges=[]
url='https://github.com/WILLxORxBILLY/obelisk-everything/blob/'
for row in """0 2 13 24|retention|Repeated neighbours|For the reported ring experiment over 150 rounds on 36 cells, acts alone gave 35 distinct other holders while acts and facts gave seven. This is a finite instance.
1 0 14 14|local|Local holder count|The small Lincoln scans found the combination of seven or more holders and locality only near the observed transition. The rates in these runs are empirical.
2 0 3084 3089|sheet|Two-sheet signs|Under the mirror construction a sign-reversed sheet gives E²=p²+m². Same-sign pairing gives p±m. These are statements about the specified two-sheet model.
3 0 8 11|round|Endpoints of rounds|The visual audit corrects equalization to a statement about completed rounds. It explicitly withdraws the same inference at interior cuts.
4 1 26 29|order|The first ten acts|Among 145,152 full runs of the depth-two bare frame, only the part relation orders distinct made things in every run. Unequal depths alone can mislead.
5 0 7 13|flux|A live inventory|With the prescribed exclusions and retirement the committed difference a−b equals X−U−V on live classes. Equal signed values can lose class identity.
6 1 5 12|kernel|Two surplus directions|In the six-label problem any successful rank 2k+2 linear read either reduces by recombination to 2k or has an optimal-block decomposition plus one of five irreducible exceptions.
7 3 5 7|latebit|Late return cost|The peer family of 3t+1 questions costs 6t+4 turns if known in advance and 6t+4+2⌈t/2⌉ with a late return bit. A common rank-one change instead limits the premium to four turns.
8 2 5 12|restore|Restoring the signed frame|On the stated positive-turn panel with the ordered signed frame restored, 14 through 17 turns require at least 40 readings. Eighteen turns admit 38.
9 1 19 25|simplex|Delayed predicate|In the twelve-call certain-grade model with h=256 signs, a later k-subset predicate has optimal worst-case quantum error k(h−k)/[(h−1)(k²+(h−k)²)].
10 0 7 15|module|Marked boundary capacity|In the pointed model the minimum simple-label count is 2^(d−r) for r the largest dimension of an invisible subgroup where the marked cubic vanishes.
10 2 7 13|charge|Preserving a quadratic class|For a nonzero axis s and nondegenerate polar form, a grade transvection preserves Q exactly when Q(s)=1. A quadratic-zero axis can change the intermediate class.
11 4 16 27|load|A returning controlled field|In the calibrated 18-mode model with added load and stated envelope conditions, a ten-unit hold after time five writes signed margins at least 1.1. The output margin exceeds 0.96 after four more units.
12 0 7 14|trees|Finite rotation subgroups|For six through nine leaves the peer classifies finite subgroups of the pure projective Fibonacci vacuum image by stable named trees and subspaces over F₅ with all edge projections nonzero.
13 1 4 18|colour|Three service colours|The specified quadratic colour map has nonzero values on the fifteen nonzero four-bit masks. Two distinct equal-colour masks have a sum outside that colour.
14 2 5 10|self|An acting sum|F18 at a+b fixes its own axis and exchanges a and b precisely on a hit for distinct endpoints. It fixes both on a miss.
15 0 5 13|live|Making a return matter|In both charts a six-hit principal return interleaved with two spectator writes turns an initial 03 miss into a hit. Removing the principal contacts instead leaves cancelling writes.
16 3 3 12|distort|Instability below orthogonal dimension|For fixed signed closed-word constraints of least positive orthogonal dimension m>1, each lower-dimensional real invertible solution has a bounded-length closed word with spectral radius above its determinant-normalized baseline by a uniform exponential factor.
17 3 3 7|stairs|Passive next-order kernel|At odd sizes n≥3 the reported order n+1 rational kernel dimension is between 1 and 1+D+e(n), D the binary fast nullity and e=floor((n+1)/8) except zero at seven.""".splitlines():
    spec,key,title,st=row.split('|')
    i,j,lo,hi=map(int,spec.split())
    rec=delta[i]
    path=docs(i)[j]
    kind='Selected peer passage at the closing pin. No full peer replay.'
    if key=='order':
        path=next(p for p in rec['paths'] if p.endswith('Common_22_Runs.obl'))
        lo,hi=1,25
        kind='Peer specimen read. Linear-extension count independently derived below.'
    if key=='colour':kind='Peer Lean declaration read and Boolean instance independently enumerated here.'
    raw=git('show',rec['new']+':'+path)
    assert len(raw.decode().splitlines())>=hi>=lo>0
    rec.setdefault('sources',[]).append(dict(path=path,first=lo,last=hi,sha256=hashlib.sha256(raw).hexdigest()))
    nodes.append(dict(id='vii-late-'+key,title=title,statement=st,source=url+rec['new']+'/'+path+'#L'+str(lo)+'-L'+str(hi),status=kind))
# Intersect the acting-sum and axis-charge criteria with both issued chart
# tables. This checks the grade action only. The three-share associator class
# has its own domain, so this does not establish common physical realization.
charts=json.loads(Path('../../reference/data/plan.json').read_text())['B']
for rows in charts:
    def polar(x,y):
        return sum((r&y).bit_count() for i,r in enumerate(rows) if x>>i&1)%2
    def charge(x):
        return (x.bit_count()+sum((r&x&((1<<i)-1)).bit_count() for i,r in enumerate(rows) if x>>i&1))%2
    assert 96^99==3 and polar(96,99)==1
    assert charge(96)==charge(99)==0
    for h in (1,2,4,8,16,32,64,128,3):
        assert charge(h)==1
        assert all(charge(x)==charge(x^(h if polar(h,x) else 0)) for x in range(256))
    assert all(x^(3 if polar(3,x) else 0)==y for x,y in [(96,99),(99,96),(3,3)])
nodes.append(dict(id='vii-late-issued',title='The issued conserved charge',
    statement='In both E and U all eight original axes and the acting sum 3 preserve the chart charge at all 256 offsets. The sum exchanges 96 and 99. The chart calculation alone places no fusion-class constraint on an external implementation.',
    source='closing.py',status='Independent finite check on the paired grade tables.'))
for row in """self issued instantiation The two energy axes are distinct and hit, with sum h.
charge issued shared-lemma The polarization identity holds on each chart with its own quadratic form.
local retention unresolved A localized count at a cut alone does not establish persistence across rounds.
round order obstruction A rule at full rounds cannot by itself order all interior acts.
order live shared-lemma A final summary can omit the order of intermediate operations that later decide an answer.
flux live shared-lemma Both require actual typed intermediates. Numerical conservation does not specify the causes.
self live construction Endpoint exchanges under a positive turn explain why intervening actors can differ.
latebit restore resource A late request can add turns. The signed-frame optimum has a specified fixed task.
module charge obstruction Exact label capacity within a fixed class need not permit every intermediate turn.
distort restore unresolved A closed signed program and stable reuse of an arbitrary lower-dimensional lift require different checks.
load live unresolved A voltage margin does not by itself certify which source supplied the requested sequence.
charge self instantiation Preserving the quadratic class while exchanging two distinct endpoints requires their nonzero sum to carry unit charge.""".splitlines():
    x,y,k,c=row.split(' ',3)
    edges.append(dict(zip(('from','to','type','claim'),['vii-late-'+x,'vii-late-'+y,k,c])))
assert len(delta)==18 and all(d.get('sources') for d in delta)
assert len(nodes)==len({v['id'] for v in nodes})
assert all(e[k] in {v['id'] for v in nodes} for e in edges for k in ('from','to'))
# Two starts give the two opposite ordered acts with the same value. Each has
# four depth-two children, pairing either start with that act in either order.
# The two child sets are disjoint. Interleave the two independent five-act lists.
from math import comb,factorial
assert comb(10,5)*factorial(4)**2==145152
def norm(v):
    a,b,c,d=(v>>j&1 for j in range(4))
    p=a*c;q=b*d;r=(a^b)*(c^d)
    return (a^b^p^q^d)+2*(b^r^p^c)
for x in range(1,16):
    assert 0<norm(x)<4
    for y in range(1,x):
        if norm(x)==norm(y):assert norm(x^y)!=norm(x)
s=dict(heads=len(b),changed=len(delta),commits=len({c for d in delta for c in d['commits']}),paths_by_head=sum(len(d['paths']) for d in delta))
payload=dict(summary=s,delta=delta,nodes=nodes,edges=edges)
text=json.dumps(payload,indent=1,ensure_ascii=False)+'\n'
if sys.argv[1:]==['--write']:Path('closing.json').write_text(text)
assert Path('closing.json').read_text()==text
print('closing',s,'selected statements',len(nodes),'typed links',len(edges),'order count and colour checks PASS')
