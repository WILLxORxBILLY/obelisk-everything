"""Complete local truth tables for moving the coupled anchor and the mixed cut."""
from pathlib import Path
from itertools import product,combinations
from operator import xor
from functools import reduce
import sys
sys.path.insert(0,str(Path('../closure21').resolve()))
from native import run,plus,save,array
def b(x,j):return x>>j&1
def d(x,y):return (x&y).bit_count()%2
def spread(t):
    s={0}
    for x in t:s|={a^x for a in s}
    return s
G=[0,1,2,4,8,15];W=list(product(G,repeat=2));total=(1<<36)-1
def mask(pred):return sum(int(pred(x,y))<<i for i,(x,y) in enumerate(W))
T=[mask(lambda x,y:b(p,G.index(x))^b(q,G.index(y)))for p,q in product(range(32),range(64))]
assert len(set(T))==2048
def vanish(off):return [f for f in T if not f&off]
S=[];P=[];count=0
for l in range(1,16):
    D=[x for x in G if d(l,x)];minor=D if len(D)==2 else list(set(G)-set(D))
    delta=reduce(xor,minor);K=[x for x in range(16)if not d(l,x)]
    off=mask(lambda x,y:d(l,x^y))
    assert set(vanish(off))=={0,total^off}
    planes=list(set(tuple(sorted(spread([u,v])))for u,v in combinations(K[1:],2)))
    valid={(x^y,d(l,x))for x,y in W}
    for t in range(16):
        if d(l,t):assert all((t,h)in valid for h in (0,1))
        if t in K[1:]:assert (t,int(t==delta)^(len(D)>2))in valid
    for x,y in W:
        if d(l,x^y):continue
        N=[p for p in planes if x^y in p and any(d(l,x)==d(j,x^y)^s and
           all((t,d(j,t)^s)in valid for t in p)for j,s in product(range(16),range(2)))]
        assert N;count+=1
    S.append(dict(l=l,minor=sorted(minor),delta=delta,support=[int(b(total^off,i)) for i in range(36)]))
for l,r in combinations(range(1,16),2):
    f=lambda x:d(x,l)+2*d(x,r)
    colors={f(x)for x in G}
    assert len(colors)in (3,4)
    if len(colors)==3:
        off=mask(lambda x,y:f(x)!=f(y))
        assert vanish(off)==[0]
        H=[4*a+c for a,c in product(colors,repeat=2)if a!=c]
        assert reduce(xor,H)==0 and len(spread([x^H[0]for x in H]))==16
        for a,c in product(colors,repeat=2):
            if a!=c:assert len({x^y for x,y in W if f(x)==a and f(y)==c})==4
        P.append([l,r])
print('tables',len(T),'single masks',len(S),'diagonal plane witnesses',count,'rank2 unordered bases',105,'three colors',len(P))
# Four free cuts after reversing one paid coefficient.
rows=[i for i in range(1<<14)if not b(i,4)and not (((i>>10)^(i>>12))&3)]
src=['model Polar { case 2048 }']+['read f%d = '%j+array(b(i,j)for i in rows)for j in range(14)]
def term(i,m):return plus(['f%d'%i]+['g%d'%j for j in range(4) if b(m,j)])
for j,(a,c) in enumerate([(0,0)]*4+[(6,11),(3,13),(3,13),(3,12)]):
    i=min(j,6)*2
    src.append('read g%d = change(%s,%s)'%(j,term(i,a),term(i+1,c)))
src+=['read zero = other(f0,f0)','read first = other(g2,other(g5,g6))',
      'read second = other(g2,other(g5,g7))','prove force(zero,0,first,0)',
      'prove force(zero,0,second,"free")','refute covers(first,second)',
      'prove force(f0,0,second,0)','prove force(f0,1,second,"free")']
out,rec=run(Path(sys.argv[1]).resolve(),'Polar','\n'.join(src)+'\n')
assert not any(out['first']) and sum(out['second'])==256
def productword(f,c):
    w=0
    for j,(a,v)in enumerate([(0,0)]*4+[(6,11),(3,13),(3,c)]):
        w|=((b(f,2*j)^d(w,a))&(b(f,2*j+1)^d(w,v)))<<j
    return w
grid=[[i,productword(i,13),productword(i,12)]for i in rows]
assert all(d(w,100)==out['first'][j] and d(v,100)==out['second'][j]for j,(_,w,v)in enumerate(grid))
save('anchors.json',dict(labels=G,scalar=S,three=P,grid=grid,native=rec))
