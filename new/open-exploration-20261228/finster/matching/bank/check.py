"""Report 101. Exact event, edge, tag, mixture and native checks. Use --write to emit the ledger."""
import csv, hashlib, io, sys, tempfile
from pathlib import Path
from fractions import Fraction as F
from itertools import combinations, product
sys.path.insert(0,str(Path('../../frames').resolve()))
from native import check
assert __debug__
p=Path('Switch.obl')
assert hashlib.sha256(p.read_bytes()).hexdigest()=='d08b2f16a846592f470c1d3fb7c0b5449d54f605b1a881221add2691c09a4c33'
with tempfile.TemporaryDirectory(dir='.') as d:
    values=check(p,Path(d))
assert values['broken']==[0,0,0,1]
bases=[[38,37,35,8,16,7],[42,41,4,35,16,11],[50,49,4,8,35,19]]
def tag(code):
    return sum((((m&code).bit_count())%2)<<i for i,m in enumerate((75,149,294,568,960)))
def code(f):
    return sum((sum(v&mask==mask for v in f)%2)<<i for i,mask in enumerate(
        map(sum,combinations((1,2,4,8,16),3))))
lookup={int(r['code']):int(r['tag']) for r in csv.DictReader(Path('../../assembly/six/isolation.csv').open())}
assert len(lookup)==32 and {c:tag(c) for c in lookup}==lookup
assert all(tag(c)==tag(1023-c) for c in lookup)
codes=[code(b) for b in bases]
assert codes==[1,2,4] and code([7,11,19,35,37,38,41,42,49,50])==7 and 7 not in lookup
for i,c in enumerate(codes+[7]):
    assert [values['s'+str(4<<j)][i] for j in range(3)]==[(c>>j)&1 for j in range(3)]
tags=list(map(tag,codes))
assert tags==[3,5,6]
D=sorted(set(lookup.values()))
H=[a for a in D if a&4==0]
assert len(D)==16 and len(H)==8
assert all({a^x for a in H}=={a for a in D if a&4==x&4} for x in tags)
print('Codes',codes,'tags',tags,'kernel',H,'triple rejected')
def cost(p):
    return F(47,50)+F(5,8)*(2*p-1)**2
def exact(q):
    L=F(0)
    for a,b in product(D,repeat=2):
        # Squared radius 5/2 and 1/5-scaled Hamming cosines
        scaled=5-2*(a^b).bit_count()
        L+=(F(63,200)+max(0,(1+F(scaled,2))**2-F(9,4)))*q[a]*q[b]
    return L
for p in [F(0),F(1,3),F(1,2),F(2,3),F(1)]:
    q={a:F(0) for a in D}
    for a in H:
        for x,t in zip(tags,(p,(1-p)/3,2*(1-p)/3)):q[a^x]+=t/8
    assert exact(q)==cost(p)
    assert sum(q.values())==1
def graph(r):
    eb=[(0,r)]
    for z in (0,r):
        eb.extend((z+j,z+(j+1)%r) for j in range(r))
    red={0,*range(2,r,2),*range(r+2,2*r,2)}
    ll=[[i for i,e in enumerate(eb) if v in e] for v in range(2*r)]
    assert len(red)==r and all(len(red.intersection(l))==1 for l in ll)
    return eb,red,ll
# Check all reusable endpoint assignments through 14 vertices.
for r in (3,5,7):
    edges,red,ll=graph(r)
    n=eq=0
    for c in product(*ll):
        n+=1
        d=sum((c[u]==i)!=(c[v]==i) for i,(u,v) in enumerate(edges))
        a=sum(i in red for i in c)
        assert d%2==0 and d*r>=2*r-a
        if d==0:eq+=1; assert a==2*r
    assert eq==1
    print('r',r,'assignments',n,'exact assemblies',eq)
rs=(3,5,7,9,15,31)
s=io.StringIO()
w=csv.writer(s,lineterminator='\n')
w.writerow('r d common free x red'.split())
for r in rs:
    for d in sorted({F(i,40) for i in range(81)}|{F(2*r,r+1)}):
        x=max(F(1,r+1),1-d/2)
        red=F(r-1,2*r)+x*F(r+1,2*r)
        w.writerow([r,d,cost(red),cost(max(F(1,2),1-d/2)),x,red])
out=Path('frontier.csv')
if '--write' in sys.argv:out.write_text(s.getvalue())
assert out.read_bytes()==s.getvalue().encode()
print('Checked',len(s.getvalue().splitlines())-1,'exact mismatch budgets')
