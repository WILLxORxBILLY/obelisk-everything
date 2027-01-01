"""Exact sensor and degree obstructions. Nothing here chooses an occurrence."""
import json,itertools
from pathlib import Path
from collections import Counter
from fractions import Fraction as Q
from functools import reduce
assert __debug__
data=json.load(open('law.json'))
X=data['X'];R=[a+64*b for a,b in zip(X,X[1:]+X[:1])]
assert len(set(R))==512
def graph(r,k):
    c={x:x for x in r}
    for a,b in zip(r,r[k:]+r[:k]):
        if c[a]!=c[b]:
            x,y=c[a],c[b];c={i:(y if z==x else z) for i,z in c.items()}
    return [c[x]for x in r]
def basis(cols):
    b={};ker=[]
    for j,v in enumerate(cols):
        p=1<<j
        while v:
            t=v.bit_length()
            if t not in b:b[t]=v,p;break
            w,r=b[t];v^=w;p^=r
        if not v:ker.append(p)
    return ker
good=[];tested=0
for n in range(8):
    for bits in itertools.combinations(range(12),n):
        tested+=1
        k=sum(1<<i for i in bits)
        z=graph([x&k for x in R],128)
        if z[64:]+z[:64]!=z:good.append((k,sorted(Counter(z).values())))
assert good==[(2859,[4,508])]
pulse=[int(i%128==125)for i in range(512)]
where={R[i]&2859 for i,p in enumerate(pulse)if p}
assert where=={2088,41,778,2827}
assert {x for x in range(4096)if x&2859==x and all((x&m).bit_count()%2==y for m,y in zip([8,34,258,514,2051],[1,1,0,0,1]))}==where
assert pulse==[int(x&2859 in where) for x in R]
assert json.load(open('native/receipts/Pulse.obl0.json'))['payload']['result']['values']['pulse']==pulse
print('Seven or fewer coordinate sets',tested,'unique',good,'affine plane',sorted(where))
I=range(512)
mon=lambda m:sum(((r&m)==m)<<j for j,r in enumerate(R))
target=sum(v<<i for i,v in enumerate(pulse))
obs=[mon(m)for m in range(4096)if m&2859==m and m.bit_count()<=4]
assert len(obs)==99 and not basis(obs+[target])
print('Rank of degree at most four including constant',len(obs),'with pulse',len(obs)+1)
def ker(cols,k):return basis([v^(v>>k|v<<(512-k)&(2**512-1))for v in cols])
for degree in range(1,4):
    m=[i for i in range(4096)if i.bit_count()<=degree]
    cols=list(map(mon,m))
    dims=[len(ker(cols,k))-len(basis(cols)) for k in (1,64,128)]
    print('Twelve coordinates, degree',degree,'monomials',len(m),'rank',len(m)-len(basis(cols)),'function dimensions 1,64,128',dims)
    assert dims==([1,1,1] if degree<3 else [1,1,2])
cubic=next(a for a in ker(cols,128)if (v:=reduce(int.__xor__,(q for j,q in enumerate(cols)if a>>j&1))) not in [0,2**512-1])
if v.bit_count()>256:cubic^=1;v^=2**512-1
poly=[a for j,a in enumerate(m)if cubic>>j&1];assert v.bit_count()==4
loc=[j for j in range(128)if v>>j&1]
print('Cubic pulse phase mod 128',loc,'terms',len(poly))
# Named and active optima, using the same rational bounds as law.py.
exec(Path('bounds.py').read_text())
def cterm(q):
    a,b=f(Q(q['U']))
    return int(q['lo'])-a,int(q['hi'])-b
stable=data['stable'];C=list(map(cterm,stable));U=[Q(s['U'])for s in stable]
assert all(l<=h for l,h in C)
pools={}
from functools import lru_cache
f=lru_cache(None)(f)
for name,n,alpha,depth in [('single',1,Q(1),0),('active',8,Q(1),0),('named',8,Q(4,147),Q(36,49))]:
    z=[]
    for js in itertools.combinations_with_replacement(range(len(U)),n):
        u=sum(U[j]for j in js)*alpha/n
        r2=u+depth
        x,y=f(r2)
        l=x+sum(C[j][0] for j in js)*alpha//n
        h=y+up(sum(C[j][1]for j in js)*alpha.numerator,n*alpha.denominator)
        z.append((l,h,js,str(r2)))
    z.sort(reverse=True);top=z[0];runner=max(t[1]for t in z[1:]);assert top[0]>runner
    winner=[2**j for j in top[2]]
    print(name,len(z),winner,top[3],top[0]/Z,runner/Z)
    pools[name]=dict(checked=len(z),p=winner,r2=top[3],lo=str(top[0]),hi=str(top[1]),other=str(runner))
Path('construct.json').write_text(json.dumps(dict(R=R,plane=sorted(where),pulse=pulse,terms=poly,cubic=loc,pools=pools),separators=(',',':'))+'\n')
