"""Cross-check the installed packet, waiting bound, and own-step serialization."""
from pathlib import Path
from collections import Counter
from fractions import Fraction as F
import os,json,csv
assert __debug__
os.chdir(Path(__file__).resolve().parent)
d=json.loads(Path('../../marked/data.json').read_text())
rows=list(csv.DictReader(open('../../marked/packet.csv')))
assert len(rows)==4382 and len({r['name']for r in rows})==294
def code(x): return (x&3)+((x>>2)&12)
def sign(x): return (-1)**x.bit_count()
p=[code(x)for x in d['X']]
assert len(p)==512 and set(p)==set(range(16))
for name in range(286,294):
    raw=[r for r in rows if int(r['name'])==name]
    assert [int(r['X6']) for r in raw]==d['X']
    assert [int(r['four_slide']) for r in raw]==[sign(x)for x in p]
    assert [int(r['phase']) for r in raw]==list(range(512))
def defect(c,record=11):
    a=[0]*16;b=[0]*16
    for x,n in enumerate(c):
        i=record(x)if callable(record)else x&record
        a[i]+=n;b[i]+=n*sign(x)
    return 1-sum(F(y*y,x*sum(c)) for x,y in zip(a,b)if x)
def signed6(x):return (x&8)+((x&3).bit_count()%2)
def signed7(x):return (x&12)+((x&3).bit_count()%2)
def list16(c):return [c[i]for i in range(16)]
raw=list16(Counter(p))
orbit=[32+3*sign(x&11)for x in range(16)]
def tilted(bias):
    cells=[]
    for x in range(16):
        n=32*2+6*sign(x&11)
        b=bias[sign(x&3)==-1][n==58]
        z=sign(x)*(-1 if x&2 else 1)
        cells.append((n+z*b)//2)
    return cells
half=tilted([[42,40],[56,42]])
near=tilted([[50,42],[50,42]])
assert defect(raw)==F(42671,42840)
assert defect(orbit)==1 and defect(half)==F(1,2)
targets=[('Archive',raw),('Even pairs',orbit),('Half radius',half),('Near peak',near)]
for name,a in targets:
    assert sum(a)==512 and min(a)>0 and defect(a,15)==0
    assert defect(a,signed6)==1 and defect(a,signed7)==0
    assert all(a[i]+a[i^3]==raw[i]+raw[i^3]for i in range(16))
    assert sum(x*sign(i)for i,x in enumerate(a))==0
    print(name,a,'U',defect(a))
# Translated Lincoln's own-step rule. Same-depth letters can be permuted.
def ownstep(cap):
    dep=[0,0];kind=[1,2];done=set();n=2
    for h in range(cap+1):
        old=range(n)
        req=[{k for k in old if dep[k]<j}for j in range(h+1)]
        acts=[(u,v)for u in old for v in old if kind[u]!=kind[v] and max(dep[u],dep[v])==h]
        acts.sort(key=lambda z:(min(dep[z[0]],dep[z[1]]),(kind[z[0]]^kind[z[1]])!=3))
        for u,v in acts:
            assert (u,v)not in done
            for x,y in [(u,v),(v,u)]:
                assert all((x,w)in done for w in req[dep[y]] if kind[x]!=kind[w])
            done.add((u,v));kind.append(kind[u]^kind[v]);dep.append(h+1)
        n=len(kind)
    return n,kind.count(3)
assert ownstep(2)==(92,50) and ownstep(3)==(5084,882)
B=d['B'];assert B==[36,20,11,4,2,1]
def hit(x,y):return sum(((x>>i)&1)*(y&r).bit_count()for i,r in enumerate(B))%2
V=range(64)
adj=[[j for j in V if hit(i,j)]for i in V]
assert not adj[0] and all(len(adj[i])==32 for i in range(1,64))
assert all(hit(x,y)==hit(y,x) and hit(x,x)==0 for x in V for y in V)
def paired(x,y):
    a=[0]*64
    for i in V:
        for j in adj[i]:a[i^j]+=x[i]*y[j]
    return a
def add(*vecs):return [sum(x)for x in zip(*vecs)]
def project(x):
    c=[0]*16
    for i,v in enumerate(x):c[code(i)]+=v
    return c
old=[0]*64
seed=cur=[d['X'].count(i) for i in V]
seen=[]
for h in range(4):
    cohort=[x-y for x,y in zip(cur,old)]
    base=add(cur,paired(cohort,old),paired(old,cohort))
    free=paired(cohort,cohort)
    nxt=add(seed,paired(cur,cur))
    assert nxt==add(base,free)
    assert min(cohort[1:])>0
    print('depth',h,'prior',sum(cur),'after mixed',sum(base),'free',sum(free))
    old,cur=cur,nxt
steps=[]
def record(title,c):
    if title:print(title, 'events',sum(c),'U',float(defect(c)))
    steps.append(dict(label=title,total=str(sum(c)),counts=list(map(str,c))))
at=project(base);end=project(nxt)
record('After mixed',at)
def move(title,b):
    global at
    assert all(x<=y<=z for x,y,z in zip(at,b,end))
    for r in range(1,33):
        a=[x+(y-x)*r//32 for x,y in zip(at,b)]
        record(title if r==32 else '',a)
    at=b
for title,a in targets:
    k=max((x+y-1)//y for x,y in zip(at,a))
    move(title,[k*y for y in a])
move('Positive first',[u if sign(i)>0 else v for i,(u,v)in enumerate(zip(end,at))])
move('Depth four',end)
assert defect(project([0]+[1]*63))==F(440,441)
assert defect(project([0]+[1]*63),signed7)==0
assert defect(project([0]+[1]*63),signed6)==F(944,945)
# Sharp waiting discrepancy on the chronological cycle. One centred charge per cell.
wait=[]
for chart in ['name','signed','rollback']:
    cell=lambda x:0 if chart=='name' else (x&11 if chart=='rollback'else signed6(x))
    for label in sorted(set(map(cell,p))):
        size=sum(cell(x)==label for x in p)
        bias=sum(sign(x)for x in p if cell(x)==label)
        v=[int(cell(x)==label)*(size*sign(x)-bias)for x in p]
        s=0;f=[]
        for x in v:s+=x;f.append(s)
        assert s==0
        med=sorted(f)[256];f=[x-med for x in f]
        drift=sum(abs(x)for x in f)
        nz=[1 if x>0 else -1 if x<0 else 0 for x in f]
        for i,t in enumerate(f):
            if not t and sum(nz):nz[i]=-1 if sum(nz)>0 else 1
        assert sum(nz)==0
        h=[0]
        for y in nz[:-1]:h.append(h[-1]-y)
        h=[x-min(h) for x in h]
        assert all(abs(x-h[i-1])<=1 and f[i]-f[i-1]==v[i] for i,x in enumerate(h))
        assert sum(x*y for x,y in zip(v,h))==drift
        # Explicit lawful schedule to reach the certificate.
        visits=[0]*512
        for k in range(max(h)):
            for i,a in enumerate(h):
                if a>k:
                    assert visits[i]<=min(visits[i-1],visits[(i+1)%512])
                    visits[i]+=1
        assert h==visits
        print(chart,label,size,bias,'sharp discrepancy',F(drift,size))
        wait.append(dict(chart=chart,label=label,size=size,bias=bias,drift=str(F(drift,size)),heights=h))
Path('sweep.json').write_text(json.dumps(dict(steps=steps,wait=wait),separators=(',',':'))+'\n')
