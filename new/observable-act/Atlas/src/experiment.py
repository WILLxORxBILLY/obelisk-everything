"""Rebuild finite models, run upstream Swift finite and native archived .obl with inverse controls."""
import sys, subprocess, hashlib, json, os, math
from itertools import product
from collections import defaultdict
from pathlib import Path
from check import *
from emit import vec
root=Path(__file__).resolve().parents[1]
out=root/'evidence'
out.mkdir(exist_ok=True)
core=os.getenv('FINITE','/workspace/scratch/finite')
obl=os.getenv('OBL','/workspace/scratch/engine/w/fundamental/rust/target/debug/obelisk-lang')
def save(p,d): (out/p).write_text(json.dumps(d,ensure_ascii=False,sort_keys=True,indent=1)+'\n')
def run(args,b=None):
    p=subprocess.run(args,input=b,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
    if p.returncode!=(2 if str(args[-1]).endswith('Reverse.obl') else 0):raise RuntimeError((p.returncode,p.stderr.decode()[:600],p.stdout[:300]))
    return p.stdout
summ={}; native={}
def test(name,r,q,**kw):
    data={'op':'finite','input':dict(records=r,targets=q,**kw)}
    raw=json.dumps(data,separators=(',',':')).encode()+b'\n'
    ret=json.loads(run([core],raw))
    save(name+'.input.json',data);save(name+'.result.json',ret)
    info={'n':len(q),'conflict':ret['current'].get('collision')}
    if 'repair' in ret:info['repair']=ret['repair'].get('minimum','none')
    if 'memory' in ret:info['states']=ret['memory']['states']
    print(name,info);summ[name]=info
    return ret
def identity(xs):
    codes={};return [codes.setdefault(x,len(codes)) for x in xs]
def program(name,cols,lines):
    N=len(next(iter(cols.values())))
    assert all(len(x)==N for x in cols.values())
    header=['model '+name+' { case '+vec('c'+str(i) for i in range(N))+' }']
    header+=['read '+k+' = '+vec(v) for k,v in cols.items()]
    return '\n'.join(header+lines)+'\n'
def native_test(name,s):
    results=[]
    for inv in [False,True]:
        text='\n'.join(('refute '+l[6:] if l.startswith('prove ') else 'prove '+l[7:] if l.startswith('refute ') else l) if inv else l for l in s.splitlines())+'\n'
        file=out/(name+('Reverse' if inv else '')+'.obl');file.write_text(text)
        ret=run([obl,'run',file]);assert ret==run([obl,'run',file])
        payload=json.loads(ret)['payload'];js=payload['result']['judgments']
        assert js and all(x['satisfied']!=inv for x in js),(name,inv,[x for x in js if x['satisfied']==inv][:1])
        assert hashlib.sha256(file.read_bytes()).hexdigest()==payload['input']['source_sha256']
        file.with_suffix('.json').write_bytes(ret);results.append(len(js))
    print(name,results);native[name]=results
# GR: F_s(t)=exp(-1/t^2) poly(t) past the crossing. At t=1/2 scale by 4 exp(4).
C=list(product([0,1],repeat=3))
u,v,w=map(list,zip(*C));code=[4*a+2*b+c for a,b,c in C]
assert len(set(code))==8
test('Jet',[0]*8,code,probes=[u,v,w]);test('Later',[0]*8,code,probes=[code])
native_test('Horizon',program('Horizon',dict(cross=[0]*8,high=u,mid=v,low=w,later=code),[
'refute covers(cross,low)','prove force(cross,0,low,"free")','prove force(cross,1,low,"infeasible")','prove covers(later,low)','prove covers(later,high)','refute perp([high,mid])','prove perp([high,mid,low])','refute derive([high,mid],low)']))
# Newtonian planar projection, direct reflection check including motion.
G=list(product([0,1],repeat=2));L,R=map(list,zip(*G));odd=[a^b for a,b in G]
def bodies(a,b,t):
    return [(3,t,4*(-1)**a,1),(t,4,3*(-1)**b,2)]
def moment(pair,t,m,ij):
    z=0j
    for X in bodies(*pair,t):
        r=math.sqrt(sum(x*x for x in X[:3]))
        z+=X[3]*complex(X[ij[0]],X[ij[1]])**m/r**(2*m+1)
    return z
for t in [-.5,0,.5]:
    for m in range(2,9):assert len({moment(ab,t,m,(0,1)) for ab in G})==1
assert [int(moment(ab,0,2,(0,2)).imag<0) for ab in G]==L
assert [int(moment(ab,0,2,(1,2)).imag<0) for ab in G]==R
test('Reflection',[0]*4,odd,probes=[L,R])
native_test('Tides',program('Tides',dict(plane=[0]*4,xz=L,yz=R,opposite=odd),[
'read predicted = other(xz,yz)','read gap = other(predicted,opposite)','refute covers(plane,opposite)','prove force(plane,0,opposite,"free")','refute covers(xz,opposite)','refute covers(yz,opposite)','prove force(plane,0,gap,0)','prove derive([xz,yz],opposite)','prove build([xz,yz],[opposite],0)','prove perp([xz,yz])']))
# Actual prefix automaton. Refusal is visible as a sink. E is a committed stationary operation.
H=list(dict.fromkeys(h[:i] for h in names for i in range(10)))
H.sort(key=len);N=len(H);assert N==231
idx=dict(zip(H,range(N)))
x={'':128}
for h in H[1:]:
    a=h[-1];g=x[h[:-1]]
    assert B(actors[a],g)==(a!='E')
    x[h]=g^(actors[a] if a!='E' else 0)
live=[h for h in H if len(h)<9]
offers={h:[a for a in actors if h+a in idx] for h in H}
steps=[[idx.get(h+a,N) for h in H]+[N] for a in actors]
labels=[0 if len(h)<9 else 1+sign(h) for h in H]+[3]
for tag,r in [('Legal',[0]*N+[1]),('Signed',labels)]:
    result=test(tag,r,r,actions=steps)
    assert result['memory']['states']==(61 if tag=='Legal' else 86)
    if tag=='Signed':state=result['memory']['ids'][:-1]
events=[(h,a) for h in live for a in ['-']+offers[h]]
commit=[int(a!='-') for h,a in events]
start=[idx[h] for h,a in events];end=[idx[h] if a=='-' else idx[h+a] for h,a in events]
changed=[int(x[H[i]]!=x[H[j]]) for i,j in zip(start,end)]
E=[int(a=='E') for h,a in events]
test('Occurrence',start,commit,probes=[changed,E])
test('GradeChange',start,commit,probes=[changed])
test('Actor',[i*2+c for i,c in zip(start,commit)],[a for h,a in events])
boundary=[h for h in H if len(h)==4]
assert all(offers[h]==['E'] for h in boundary)
path=lambda h:tuple(x[h[:i]] for i in range(1,len(h)+1) if h[i-1]!='E')
raw=identity([path(h) for h in H])
assert len(set(raw))==N-len(boundary)
test('Silent',raw,state,probes=[[int('E' in h) for h in H]])
native_test('Commit',program('Commit',dict(now=[0,0,0,1,1],allowed=[1]*5,did=[0,1,1,0,1],moved=[0,1,1,0,0],receipt=[0,0,0,0,1],actorA=[0,1,0,0,0]),[
'refute covers(now,did)','prove force(now,1,did,"free")','prove force(now,1,allowed,1)','refute covers([now,moved],did)','prove covers([now,moved,receipt],did)','refute covers([now,did],actorA)','prove force(did,1,actorA,"free")','prove derive([moved,receipt],did)','prove build([moved,receipt],[did],0)']))
# Time transfer. Margins and local passage are different obligations.
native_test('Transfer',program('Transfer',dict(scale=[1]*4,clock=[0,0,1,1],arrival=[0,1,0,1],both=[0,0,0,1]),[
'refute covers(scale,both)','refute covers(clock,both)','refute covers(arrival,both)','prove covers([clock,arrival],both)','prove force(scale,1,both,"free")','refute build([clock,arrival],[both],0)','prove build([clock,arrival],[both],1)']))
# A scheduler-independent test for unavoidable E. No issuance counted on denial.
def attract(stutter=False):
    reached={h:0 for h in H if 'E' in h}
    for i in range(1,7):
        for h in H:
            nxt=[h+a for a in offers[h]]+([h] if stutter else [])
            if h not in reached and nxt and all(k in reached for k in nxt):reached[h]=1+max(reached[k] for k in nxt)
    return reached
assert attract()['']==5 and '' not in attract(True)
# Arithmetic paper I, rank example and joint measurement from records.
test('RankMod16',[0,0],[1,2],probes=[[16,0]])
native_test('Residue',program('Residue',dict(residue=[0,0],high=[1,0],rankTwo=[0,1]),[
'refute covers(residue,rankTwo)','prove force(residue,0,rankTwo,"free")','prove covers(high,rankTwo)','prove perp([high])']))
sig4=optimal(mixed,'sign')[0];hist7=optimal(mixed,'history')[0]
assert set(sig4)<=set(hist7)
cols=[[B(bank[h][t-1],mixed[p]) for h in names] for t,p in hist7]
panel=[tuple(B(bank[h][t-1],mixed[p]) for t,p in sig4) for h in names]
answers=list(map(sign,names))
test('PanelSign',[0]*44,answers,probes=cols)
test('PanelHistory',identity(panel),list(range(44)),probes=cols)
native_test('ReturnSign',(root/'src/ReturnSign.obl').read_text())
# All nonempty families of independent parity demands for k<=3 tested via row spaces.
def count_formula(H,k):
    use=[j for j in range(k) if any(m>>j&1 for m in H)]
    total=0
    for mask in range(1<<len(use)):
        mask2=sum(1<<j for i,j in enumerate(use) if mask>>i&1)
        images={tuple((a&mask2&m).bit_count()%2 for m in H) for a in range(1<<k)}
        total+=2**(len(use)-mask.bit_count())*len(images)
    return total
M=[[a^b^c^d^((a^d)&b&c) for c,d in G] for a,b in G]
def direct(k):
    uv=list(product(range(4),repeat=k))
    responses=[[sum(M[u][v]<<i for i,(u,v) in enumerate(zip(a,b))) for b in uv] for a in uv]
    for mask in range(1,2**k):
        code=identity([tuple((s&mask).bit_count()%2 for s in row) for row in responses])
        yield code
def all_counts(k):
    codes=list(direct(k))
    for policy in range(1,1<<len(codes)):
        tests=[i+1 for i in range(len(codes)) if policy>>i&1]
        n=len(set(zip(*(codes[i-1] for i in tests))))
        assert n==count_formula(tests,k)
        yield [tests,n]
checks=[list(all_counts(k)) for k in range(1,4)]
save('tensor-checks.json',checks)
# Composition of two actual response records under multiplication of signs.
table=[(a,b) for a in range(4) for b in range(4)]
productRows=[tuple(M[a][i]^M[b][j] for i,j in table) for a,b in table]
test('Tensor2',[0]*16,identity(productRows),probes=[[a for a,b in table],[b for a,b in table]])
native_test('Joint',program('Joint',dict(together=identity(productRows),individual=list(range(16)),left=[a for a,b in table],right=[b for a,b in table]),[
'refute covers(together,individual)','prove covers([left,right],together)','refute covers(left,together)','refute covers(right,together)']))
# Separate closure in both slots using the four Boolean truth functions on one input.
fs=list(product([0,1],repeat=2));tab=[[fs.index(tuple(f[g[i]] for i in range(2))) for g in fs] for f in fs]
assert test('BothSlots',[f[0] for f in fs],[f[1] for f in fs],table=tab)['memory']['states']==4
# All 24 silent boundaries and reversed controls. These columns describe two histories, not an event source.
ends=[k for h in boundary for k in (h,h+'E')]
issued=[int('E' in k) for k in ends]
native_test('Boundary',program('Boundary',dict(log=[raw[idx[h]] for h in ends],grade=[x[h] for h in ends],receipt=issued,permitE=[int('E' in offers[h]) for h in ends],future=[state[idx[h]] for h in ends]),[
'refute covers(grade,permitE)','refute covers(log,permitE)','refute covers(log,future)','prove covers([log,receipt],future)','prove covers(receipt,permitE)','prove force(receipt,0,permitE,1)','prove force(receipt,1,permitE,0)']))
# Native nontrivial transvection case, all four profiles on the positive pair.
native_test('Reuse',"""model State {
 port [P,Q]
 compare = [2,1]
}
zero = other(P,P)
pq = other(P,Q)
case inputs = [zero,P,Q,pq]
read first = compare(P,inputs)
read second = compare(Q,inputs)
read meet = change(first,second)
stable = compile(inputs,meet,[turn(P)])
refute reuse(inputs,meet,[turn(P)])
prove compile(inputs,meet,[turn(P)],3)
refute compile(inputs,meet,[turn(P)],2)
prove reuse(inputs,stable,[turn(P)])
prove reversible(inputs,stable,meet,[turn(P)])
""")
# Relax completion promise and expose every locally legal path.
rawX={}
def visit(h,v):
    rawX[h]=v
    if len(h)==9:return
    for a,z in actors.items():
        if len(h)==4:
            if a=='E' and B(z,v)==0:visit(h+a,v)
        elif a!='E' and h.count(a)<2 and B(z,v):visit(h+a,z^v)
visit('',128)
assert {w for w in rawX if len(w)==9}==set(names)
local={h:[a for a in actors if h+a in rawX] for h in rawX}
dead=[h for h in local if len(h)<9 and not local[h]]
assert Counter(map(len,dead))=={5:2,7:16}
U=list(rawX)
def risk(goal):
    d={}
    for h in U[::-1]:
        z={a:d[h+a]['cost'] for a in local[h]}
        act='end'
        if not z:k=0 if len(h)==9 and goal in (-1,sign(h)) else 99
        else:
            k=max(z.values());act='allow'
            a=min(z,key=z.get)
            if z[a]+1<k:act='choose '+a;k=z[a]+1
        d[h]=dict(cost=k,decision=act)
    return d
policies={name:risk(g) for name,g in [('finish',-1),('positive',0),('negative',1)]}
assert [p['']['cost'] for p in policies.values()]==[2,2,4]
assert {h for h in U if policies['finish'][h]['cost']<99}==set(H)
save('policy.json',dict(menu=local,grades=rawX,policies=policies,dead=dead))
feasible=[int(h in idx) for h in U];inevitable=[int(policies['finish'][h]['cost']==0) for h in U]
test('Local',list(rawX.values()),feasible)
native_test('Viability',program('Viability',dict(grade=list(rawX.values()),length=list(map(len,U)),viable=feasible,guaranteed=inevitable,constant=[0]*len(U)),[
'refute covers([grade,length],viable)','refute covers(viable,guaranteed)','prove force(viable,0,guaranteed,0)','prove force(viable,1,guaranteed,"free")','prove force(constant,0,viable,"free")']))
# Clockless streams, observed differences of two simultaneous comparisons.
def stream(w):
    v=128; outp=''
    for a in w:
        z=actors[a];n=v^(z if B(z,v) else 0)
        d=B(68,n^v)*2+B(103,n^v)
        if d:outp+='DCBA'[d]
        v=n
    assert outp==w.replace('D','').replace('E','')
    return outp
logs=[stream(h) for h in H]
assert len(set(logs))==99 and all((len(l)==6)==(len(h)==9) for l,h in zip(logs,H))
J=[stream(w) for w in names]
assert all(sign(l)==sign(w) for l,w in zip(J,names))
assert len(set(J))==28
test('Stream',identity(logs),[int(len(h)==9) for h in H])
test('StreamFuture',identity(logs),state)
native_test('Stream',program('Stream',dict(zero=[0]*44,full=identity(J),four=identity([l[:4] for l in J]),five=identity([l[:5] for l in J]),negative=answers,historyID=list(range(44)),visibleParity=list(map(sign,J))),[
'refute covers(four,negative)','prove covers(five,negative)','prove covers(full,negative)','refute covers(full,historyID)','read wrong = other(negative,visibleParity)','prove force(zero,0,wrong,0)','refute force(full,0,wrong,1)']))
native_test('StreamEnd',program('StreamEnd',dict(stream=identity(logs),ended=[int(len(h)==9) for h in H],future=state,received=[int('E' in h) for h in H]),[
'prove covers(stream,ended)','refute covers(stream,future)','refute covers(stream,received)','refute covers([stream,received],future)']))
unfiltered=[stream(h) for h in U]
done=[int(len(h)==9) for h in U]
six=[int(len(l)==6) for l in unfiltered]
twoD=[int(h.count("D")==2) for h in U]
assert sum(a and not b for a,b in zip(six,done))==8
test('FalseFinish',identity(unfiltered),done,probes=[twoD])
native_test('FalseFinish',program('FalseFinish',dict(stream=identity(unfiltered),six=six,bothD=twoD,finished=done,grade=list(rawX.values())),[
'refute covers([stream,grade],finished)','prove force(six,1,finished,"free")','prove force(six,0,finished,0)','prove covers([six,bothD],finished)']))
patterns=sorted(set(zip(six,twoD,done)))
assert len(patterns)==4
native_test('FinishGate',program('FinishGate',dict(zip(['six','bothD','finished'],list(zip(*patterns)))),['prove build([six,bothD],[finished],1)','refute build([six,bothD],[finished],0)']))
save('summary.json' ,dict(core=summ,native=native,proper=len(live),boundary=len(boundary),stutterClasses=len(set(raw)),events=len(events),menu=Counter(len(v) for v in offers.values()),tensorTests=sum(map(len,checks)),histories=[dict(word=h,sign=sign(h),grades=bank[h],bits=panel[i]) for i,h in enumerate(names)],prefixes=[dict(h=h,x=x[h],s=state[i],offers=offers[h]) for i,h in enumerate(H)]))
