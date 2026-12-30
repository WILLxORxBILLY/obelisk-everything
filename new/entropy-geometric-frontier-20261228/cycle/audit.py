"""Independent check. No import of the constructor."""
from math import comb
from pathlib import Path
from collections import Counter
import hashlib,json,os,sys
os.chdir(Path(__file__).resolve().parent)
if not __debug__: raise RuntimeError("Enable assertions")
cases=json.load(open("cycles.json"))
def roll(w,n,j):return ((w<<n)|w)>>j&((1<<n)-1)
def rank(cols):
    basis={}
    for x in cols:
        while x:
            d=x.bit_length()
            if d not in basis:
                basis[d]=x;break
            x^=basis[d]
    return len(basis)
def details(word,k):
    n=len(word); w=int(word[::-1],2)
    shifts=[roll(w,n,j) for j in range(n)]
    assert sorted(x&((1<<k)-1) for x in shifts)==list(range(n))
    r=rank(shifts)
    cnt=[(w&x).bit_count() for x in shifts]
    odd=[x%2 for x in cnt];par=sum(b<<i for i,b in enumerate(odd))
    assert rank([roll(par,n,j) for j in range(n)])==2*r-n
    if k>=3:assert (r==n//2+k)==(odd==[comb(j+k-1,2*k-1)%2 for j in range(n)])
    a=w;weights=[]
    while a:
        weights.append(a.bit_count())
        a^=roll(a,n,1)
    assert len(weights)==r
    contrasts=[]
    for i in range(k):
        h=1<<i
        contrasts.append(max(abs(word[j::2*h].count('1')-word[j+h::2*h].count('1')) for j in range(h)))
    return dict(rank=r,weights=weights,counts=cnt,bits=word,contrasts=contrasts,
                real=1+sum(1<<i for i,d in enumerate(contrasts) if d))
def check_starts(c):
    k,L=c['k'],c['L']
    edge_labels=set()
    def step(x):
        t=list(map(int,format(x,'0%db'%k)))
        for end in (0,1):
            y=t+[end]
            while len(y)>1:y=[a^b for a,b in zip(y,y[1:])]
            if y[0]:return (2*x+end)%(1<<k)
    R=set(c['A'])|{x^1 for x in c['A']}
    assert len(R)*L==2**k
    left=set(range(2**k));orb={}
    for start in R:
        v=start
        for j in range(L):
            left.remove(v);orb[start,j]=v
            v=step(v)
        assert v==start
    assert not left
    seen={c['root']}
    for x,y,j in c['tree']:
        assert x in seen and y not in seen
        for b in (0,1):assert orb[x^b,j]^orb[y^b,j]==1
        seen.add(y)
    assert seen==set(c['A'])
    if not k&(k-1) and k>=8:
        seen={min(R)};queue=sorted(seen)
        for v in queue:
            for i in range(k):
                y=v^(1<<i)
                if y in R:
                    edge_labels.add(i)
                    if y not in seen:seen.add(y);queue.append(y)
        assert seen==R and len(edge_labels)==k
    s=c['bits'];n=len(s)
    assert all(orb[x,j%L]==int((s+s)[j:j+k],2)==c['states'][j] for j,x in enumerate(c['owners']))
for c in cases[2:12]:check_starts(c)
print('Base and projected representatives verified through 12')
def exhaustive(k):
    n=1<<k;m=n-1
    def dfs(v,path,seen):
        if len(seen)==n:
            if (v*2&m)==0:yield path
            return
        for x in (v*2&m,v*2&m|1):
            if x not in seen:yield from dfs(x,path+str(x>>(k-1)),seen|{x})
    count=Counter(details(w,k)['rank'] for w in dfs(0,'0',{0}))
    assert sum(count.values())==1<<((n//2)-k)
    assert min(count)==cases[k-1]['rank']
    return dict(sorted(count.items()))
small=[]
for k in range(1,6):
    small.append(exhaustive(k));print('Order',k,'all cycles by rank',small[-1])
s=Path('winner.txt').read_text().strip()
assert s==cases[8]['bits']
old=''.join(map(str,json.load(open('../gluing/trajectory.json'))['trace']))
best=details(s,9);prior=details(old,9)
print('Optimal',best['rank'],'old',prior['rank'],'real with constant',best['real'],prior['real'])
assert (best['rank'],prior['rank'])==(265,507)
assert all(x==128 for x in best['counts'][1:9]+prior['counts'][1:9])
assert {i for i,x in enumerate(best['counts']) if x%2}=={i for i in range(512) if i%32 in range(9,24,2)}
assert prior['counts']!=best['counts']
for w in [s[:256]*2,'0'+s,'1'+s[1:],'01'*256]:
    assert len(w)!=512 or len({(w+w)[i:i+9] for i in range(512)})<512
w=('1'+'0'*255)*2
bad=''.join(str(int(a)^int(b)) for a,b in zip(w,s))
assert rank([roll(int(bad[::-1],2),512,i) for i in range(512)])==265
badcount=len({(bad+bad)[i:i+9] for i in range(512)})
assert badcount<512
print('Same-rank defective trace has',badcount,'windows')
print('SHA256 of winner.txt',hashlib.sha256(Path("winner.txt").read_bytes()).hexdigest())
out=json.dumps(dict(best=best,prior=prior,small=small,bad=bad,distinct=badcount),separators=(',',':'))+'\n'
if '--build' in sys.argv:Path('audit.json').write_text(out)
assert Path('audit.json').read_text()==out
print('PASS')
