"""Compose one pass of signed frame redundancy, dirty charge and fault response."""
from pathlib import Path
import sys,os,json,itertools as it,subprocess as sp
assert __debug__
root=Path.cwd()
dst=Path(sys.argv[2]).resolve()
binpath=Path(sys.argv[1]).resolve()
dst.mkdir(exist_ok=True,parents=True)
s=Path('source/check.py').read_text()
mask=json.loads(Path('data/bank.json').read_text())
ctx={'__file__':str(root/'source/check.py')}
os.chdir('source')
sys.argv=['check.py',str(binpath),str(dst)]
exec(s.split('banks=')[0],ctx)
G,B,Q,span,derive=(ctx[k] for k in ['G','B','q','span','derive'])
assert G==mask['actors'] and [Q(x) for x in range(256)]==mask['Q']
n,trial,u,v,w,*C=map(int,(root/'logs/joint.log').read_text().split())
assert n==12
types=[((u>>i)&1)+2*((v>>i)&1) for i in range(n)]
pr=derive(types,C,w,list(range(256)))
keys=[k for k,*_ in pr]
assert len(set(keys))==12
def word(x):return sum(B(x,k)<<j for j,k in enumerate(keys))
def dot(x,y):return (x&y).bit_count()%2
def syn(x):return sum(dot(x,k)<<j for j,k in enumerate(par))
I=range(n)
X=range(256)
par=[]
for p in range(1,1<<n):
    if not any(dot(x,p) for x in C) and p not in span(par):par.append(p)
d=min(word(x).bit_count() for x in X if x)
print('distance',d,'parity rows',par)
assert d==3 and len(par)==4
E=[0]+[1<<i for i in I]
assert len(set(map(syn,E)))==len(E)
for i,j in it.combinations(I,2):
    assert len({word(x)&~((1<<i)|(1<<j)) for x in X})==256
def apply(z,t,e):
    for i in I:
        if z>>i&1:
            e^=(t&(v>>i))^(w>>i&1)
            t^=u>>i&1
    return t,e
def pol(z,d):return apply(z,0,0)[1]^apply(d,0,0)[1]^apply(z^d,0,0)[1]
r=[next(k for k in X if all(B(k,x)==pol(word(x),delta) for x in X)) for delta in E]
assert len(set(span(r)))==256
print('repair keys',r,'singular nonzero',[a for a in r if a and not Q(a)])
extras=[a for a in r if a and not Q(a)]
assert len(extras)<=1
def check(x,err,t,e):
    z=word(x);y=z^err
    T,M=apply(y,t,e)
    j=list(map(syn,E)).index(syn(y))
    delta=E[j];key=r[j]
    T^=dot(delta,u)
    resp=B(key,x) if key in G else (dot(y^delta,aux) if key else 0)
    return T,M^dot(v,delta)*T^dot(delta,w)^resp
aux=next((p for p in range(1<<n) if extras and all(dot(p,word(x))==B(extras[0],x) for x in X)),0)
count=0
for x,err,t,e in it.product(X,E,range(2),range(2)):
    assert check(x,err,t,e)==(t,e^Q(x))
    count+=1
print('syndromes',list(map(syn,E)),'aux',aux,'all corruptions',count)
# Distinct fault values requiring different repairs with identical syndrome and end marker.
clash=next((x,j) for x in X for j in range(1,13) if B(x,r[j]))
print('collision with x=0 at equal output marker after choosing input marker',clash)
(root/'data').mkdir(exist_ok=True)
(dst/'fault.json').write_text(json.dumps(dict(keys=keys,u=u,v=v,w=w,parity=par,repair=r,aux=aux),separators=(',',':'))+'\n')
# Compile clean control against both residents, all 57,600 starts and native traces.
ctx.update(pr=pr)
part=s[s.index('allpairs='):s.index('# Force and coverage')]
exec('programs=[pr]*3\nbanks=[list(world)]*3\n'+part.replace('    pairs=[','    if j!=2:continue\n    pairs=['),ctx)
os.chdir(root)
