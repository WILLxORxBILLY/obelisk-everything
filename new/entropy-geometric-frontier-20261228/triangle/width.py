"""Translate products and the cost of one exposed composite address command."""
from pathlib import Path
import os,json,sys
if not __debug__:raise RuntimeError('enable assertions')
os.chdir(Path(__file__).resolve().parent)
s=list(map(int,Path('../cycle/winner.txt').read_text().strip()))
def high(u):
    a=u[:]
    for j in range(9):
        for i in range(512):
            if i>>j&1:a[i]^=a[i^(1<<j)]
    return max((i for i,x in enumerate(a) if x),default=-1)
assert high(s)==264
echo=json.loads(Path('echo.json').read_text())['rows']
assert [r['rank'] for r in echo[:9]]==[505,503,505,488,505,497,505,257,512]
def sign(u):return [1-2*x for x in u]
def profile(v):
    deg=high(v)
    a=sign(v)
    miss=[]
    for i in range(1,10):
        p=1<<i
        if all(sum(a[j::p])==sum(a[j+p//2::p]) for j in range(p//2)):miss.append(p)
    return dict(width=deg+1,total=sum(a),rank=512-sum(i//2 for i in miss),missing=miss)
def word(w):
    return [sum(s[(i+j)%512] for j in w)%2 for i in range(512)]
def record(w):
    z=profile(word(w))
    h=next(j for j in range(512) if sum(i&j==j for i in w)%2)
    assert z['width']==max(265-h,0)
    return dict(slots=w,**z)
doubles=[record([0,t]) for t in range(1,257)]
assert all((r['total'],r['rank'])==(e['total'],e['rank']) for r,e in zip(doubles,echo))
complete=[r for r in doubles if r['rank']==512]
assert min((r['width'],r['slots'][1])for r in complete)==(261,12)
balanced=[r for r in complete if not r['total']]
assert len(balanced)==11 and balanced[0]['slots']==[0,31]
print('Two slides, full rank and unit entropy',*[r['slots'][1] for r in balanced])
cases=[[0],[0,9],[0,12],[0,31],[0,8],[0,1,2,6,7,11,12,13],[0,4,6,10]]
rows=[record(w) for w in cases]
for r in rows:print(r)
assert [(r['width'],r['total'],r['rank'])for r in rows[-2:]]==[(258,4,512),(259,0,512)]
# Check every possible last slot below the reported minima, including denser masks.
best={}
for x in range(1,1<<14,2):
    slots=[j for j in range(x.bit_length()) if x>>j&1]
    h=next(j for j in range(14) if sum(i&j==j for i in slots)%2)
    if h not in [6,7]:continue
    r=record(slots)
    if r['rank']!=512:continue
    key=(r['width'],abs(r['total']))
    best.setdefault(key,slots[-1])
assert (best[258,4],best[259,0])==(13,10)
print('Earliest last slots at the two respective optima',best[258,4],best[259,0])
# In every dimension 2^k, the two general opposite-half witnesses.
for k in range(5,11):
    n=1<<k
    for level in (1,2):
        a=[1]*n
        for i in range(n//2):
            split=i>> (level-1)&1
            if level==1:neg=i%2==0 and i//2<n//8-1
            else:neg=(i%4==0 and i//4<n//16-1)or(i%4==1 and i//4<n//16+1)
            a[i]=1-2*neg;a[i+n//2]=a[i]*(1-2*split)
        assert sum(a)==(4 if level==1 else 0)
        for h in range(1,k+1):
            p=1<<h
            assert any(sum(a[j::p])!=sum(a[j+p//2::p]) for j in range(p//2))
        if k==9:assert high([(1-u)//2 for u in a])==256+level
print('General witnesses 32 through 1024 passed')
f=Path('width.json')
txt=json.dumps(rows,separators=(',',':'))+'\n'
if '--build' in sys.argv:f.write_text(txt)
assert f.read_text()==txt
print('PASS')
from fractions import Fraction as Q
a=Q(4,147);d=Q(6,7);t=Q(16,21)
assert 3*t*t==64*a and d*d+a==t
def check(w,priors):
    # Compact integer laws, one active cell per list, each cell equally weighted.
    f=sign(word(w))
    assert sum(f)==0
    e=g=0
    for j in range(512):
        c=[Q(sum(f[(i+j)%512]*p for i,p in enumerate(r)),sum(r))for r in priors]
        u=sum(c)/len(c);v=sum(x*x for x in c)/len(c)
        U=a*(1-v);T=(d+a*u)**2+U
        e+=3*T*T-64*U
        g+=3*(T-t)**2+6*t*a*a*u*u+a*(64-6*t)*v
    assert e==g>=0
    return e/512
for w in [[0],[0,31],[0,4,6,10]]:
    x=check(w,[[1]*512])
    y=check(w,[[2+(-1)**(i+b) for i in range(512)]for b in [0,1]])
    z=check(w,[[1 if i%32==0 else 0 for i in range(512)]])
    assert x==0 and (y==0)==(z==0)==(len(w)==1)
    print('mean crossing residual',w,'uniform',x,'opposite parity tilts',y,'one mod-32 cell',z)
print('Square identity passed')
