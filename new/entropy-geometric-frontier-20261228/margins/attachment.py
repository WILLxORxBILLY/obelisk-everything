"""Rebuild without ever consulting the phase column for the rule."""
from collections import Counter
from pathlib import Path
import csv,json,hashlib
assert __debug__
rows=list(csv.DictReader(open('../marked/packet.csv')))
assert len(rows)==4382 and len(set(r['name']for r in rows))==294
assert Counter((int(r['original']),int(r['weight']))for r in rows[:286])=={(1,512):269,(-1,512):17}
def b(x,m):return (x&m).bit_count()%2
def sign(x):return 1-2*x
def bit(x,i):return (x>>i)&1
def sumv(a,b):return tuple(x+y for x,y in zip(a,b))
zero=(0,)*8
def data(x,u):
    q=b(x,17)+2*u
    r=b(x,257)+2*(bit(x,2)^u)
    s=sign(b(x,81)^u)
    return q,r,s
def cost(x,u):
    q,r,s=data(x,u)
    return tuple(s*int(i in (q,r+4))for i in range(8))
def jump(x,u):return (x>>1)+512*u
def x6(x,u):
    return sum(bit(x,t)<<i for i,t in enumerate([0,4,2,8,6]))+32*u
p=Path('../marked/packet.csv')
R=range(512);X=range(1024)
for l in range(286,294):
    a=sorted((r for r in rows if int(r['name'])==l),key=lambda r:int(r['raw_rank']))
    assert list(map(lambda r:int(r['raw_rank']),a))==list(R)
    G=[int(int(r['four_slide'])<0)^b(x,81)for x,r in enumerate(a)]
    for x,r in enumerate(a):
        u=G[x];q,y,s=data(x,u)
        assert s==int(r['four_slide']) and int(r['weight'])==1
        assert x6(x,u)==int(r['X6']) and sign(x%2)==int(r['original'])
    if l==286:g=G
    assert g==G
def u(x):return g[x%512]
nxt=[jump(x,u(x))for x in X]
def orbit(x):
    w=[];P={}
    while x not in P:
        P[x]=len(w);w.append(x);x=nxt[x]
    r=P[x];return w[:r],w[r:]
def net(path):
    a=zero
    for x in path:a=sumv(a,cost(x,u(x)))
    return a
def active(x):return b(x,257)
groups={};distance=[];roots=[]
for x in X:
    p0,w=orbit(x);k=min(w);roots.append(k);distance.append(len(p0))
    if k not in groups:
        W=orbit(k)[1]
        groups[k]=dict(nodes=W,net=net(W),active=sum(map(active,W)),basin=0)
    groups[k]['basin']+=1
assert len(groups)==10 and max(distance)==16
for k,row in sorted(groups.items()):print('Return',k,len(row['nodes']),row['net'],row['active'],row['basin'])
P=groups[1]['nodes'];H={x for x in X if roots[x]!=1}
assert len(P)==512 and set(x%512 for x in P)==set(R) and len(H)==40
assert all(not active(x)and distance[x]==0 for x in H)
assert {k for k,v in groups.items()if v['net']==zero}=={1}
assert {k for k,v in groups.items()if not any(v['net'][4:])}=={1,220,236}
assert all(not active(x) and not (b(x,4)^u(x))for x in H)
# Compare the recovered orbit with every archived phase only after the calculation.
j=next(i for i,x in enumerate(P)if x%512==164);A=P[j:]+P[:j]
ref=json.load(open('../cycles/data.json'))
assert all([x%512 for x in A]==[int(r['raw_rank'])for r in rows[286+512*i:798+512*i]] for i in range(8))
assert [x6(x,u(x))for x in A]==ref['X']
for k,i in [('six',0),('rim',1)]:assert [data(x,u(x))[i]for x in A]==ref['panels'][k]['F']
assert [data(x,u(x))[2]for x in A]==ref['S']
f={x%512:nxt[x]%512 for x in P}
assert roots[164]==roots[676]==1
for x in X:
    if x not in P:assert nxt[x]%512==f[x%512]^256
def wait(x):
    t=0
    while not active(x):
        x=nxt[x];t+=1;assert t<=528
    return t
print('Depth counts',sorted(Counter(distance).items()))
print('Max delay to a negative A',max(wait(x)for x in X if x not in H),'on orbit',max(map(wait,P)))
# Permit a single wrong output at the correct copy of each raw rank.
test=[None]*512;safe=set();trap=set()
for x in A:
    y=jump(x,u(x)^1);q=x%512
    t=cost(x,u(x)^1)
    init,loop=orbit(y)
    if y in H:
        test[q]=dict(type='trap',first=x,alt=y,L=len(loop),net=net(loop),root=min(loop))
        trap.add(q);continue
    assert x in loop
    inside=init+loop[:loop.index(x)]
    t=sumv(t,net(inside));good=t==zero
    typ='safe'if good else 'cut' if not any(t[4:])else 'both'
    if good:safe.add(q)
    test[q]=dict(type=typ,first=x,alt=y,L=1+len(inside),net=t,active=sum(map(active,[x]+inside)))
print('Relaxation',sorted(Counter(t['type']for t in test).items()),sorted(safe))
assert safe=={83,249,436,466}and len(trap)==40
assert not ((trap|safe)&{x%512 for x in H})
# Full recurrent core with four freedoms. Every other allowed vertex
# is upstream or on a separate short orbit.
core=[A[0]];pot={A[0]:zero};arcs=[]
for x in core:
    for v in ([0,1]if x%512 in safe else [u(x)]):
        y=jump(x,v);t=sumv(pot[x],cost(x,v));arcs.append([x,y])
        assert y not in H
        if y not in pot:pot[y]=t;core.append(y)
        assert pot[y]==t
assert len(core)==563 and len(arcs)==567
assert all(orbit(x)[1][0] in P for x in core)
# Each off-core trajectory outside H enters the core no matter how marks are relaxed
# among the 44 candidates. Outside the core all alternate trap-key steps lead to P.
assert not (H&set(core))
remaining=set(X)-H-set(core)
rounds=[]
while remaining:
    old=set(remaining)
    for x in old:
        ys={nxt[x]}
        if x%512 in safe|trap:ys.add(jump(x,u(x)^1))
        assert not ys&H
        if not ys&old:remaining.remove(x)
    assert remaining!=old
    rounds.append(sorted(old-remaining))
assert all(jump(x,u(x)^1)in P for x in X if x not in P and x%512 in trap)
conflicts=[]
for v in sorted(safe):
    a=test[v]['first']
    init,loop=orbit(test[v]['alt'])
    assert not {x%512 for x in init}&safe
    for i,x in enumerate(init):
        if x%512 not in trap:continue
        y=jump(x,u(x)^1);assert y in P
        pre,L=orbit(y);assert not pre
        t=sumv(cost(a,u(a)^1),net(init[:i]))
        t=sumv(t,cost(x,u(x)^1));t=sumv(t,net(L[:L.index(a)]))
        assert t!=zero
        conflicts.append(dict(safe=v,trap=x%512,at=x,net=t,L=i+2+L.index(a)))
print('Incompatible pairs',[(r['safe'],r['trap'])for r in conflicts])
assert len({r['trap']for r in conflicts})==len(conflicts)==6
choices=[]
for mask in range(16):
    use=[v for i,v in enumerate(sorted(safe))if mask>>i&1]
    allow=trap-{r['trap']for r in conflicts if r['safe']in use}
    choices.append(sorted(set(use)|allow))
assert max(map(len,choices))==41
largest=[z for z in choices if len(z)==41]
assert len(largest)==2 and all(436 in z for z in largest)
print('Minimum marked at recurring activity',512-len(largest[0]),'attainers',len(largest))
print('Recurrent core, edges, frequency dimension',len(core),len(arcs),len(arcs)-len(core))
print('Minimum one-vertex-per-exception filters',__import__('math').prod(len(a['nodes'])for k,a in groups.items()if k!=1))
Path('attachment.json').write_text(json.dumps(dict(sha=hashlib.sha256(p.read_bytes()).hexdigest(),g=g,orbit=A,nxt=nxt,roots=roots,distance=distance,groups=groups,tests=test,safe=sorted(safe),trap=sorted(trap),core=core,potential=pot,arcs=arcs,conflicts=conflicts,largest=largest),separators=(',',':'))+'\n')
