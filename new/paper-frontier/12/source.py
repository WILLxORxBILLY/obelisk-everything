"""Extract actual components, enumerate dirty lift sensitivity and solve label allocation."""
import csv,io,json,subprocess,sys
from collections import Counter,defaultdict
from pathlib import Path
from functools import reduce,lru_cache
from operator import xor
sys.path.insert(0,str(Path(__file__).resolve().parent))
from game import experiment,F
assert __debug__
pin='2b2d9ef66a8a87ebc51878d7e3932691e4f7b202:new/entropy-geometric-frontier-20261228/marked/packet.csv'
rows=list(csv.DictReader(io.StringIO(subprocess.check_output(['git','show',pin]).decode())))
A=[int(z['X8']) for z in rows if z['name']=='286']
def dot(a,b):return (a&b).bit_count()&1
names=defaultdict(list)
for z in rows:
    if z['phase']:
        i=int(z['phase']);x=A[i]
        assert int(z['X8'])==x and int(z['X6'])==x%64 and z['weight']=='1'
        assert int(z['original'])==(-1)**(x&1) and int(z['four_slide'])==(-1)**dot(x,51)
        names[z['name']].append(i)
assert len(A)==512 and len(names)==8 and all(a==list(range(512)) for a in names.values())
assert sum(int(z['weight'])for z in rows)==294*512
lags=[0,4,2,8,6,10,1,3]
assert all(x==sum((A[(i+k)%512]&1)<<j for j,k in enumerate(lags))for i,x in enumerate(A))
B={6:[36,20,11,4,2,1,128,64,512,256],8:[22,41,73,134,97,146,148,104]}
D={6:[32,16,8,52,10,9],8:B[8]}
actors={6:[140,538,553,708,884],8:[23,142,178,212]}
def apply(M,x):return reduce(xor,(b for i,b in enumerate(M)if (x>>i)&1),0)
def span(M):
    s={0}
    for a in M:s|={x^a for x in s}
    return s
def frames(r):
    E=[1<<i for i in range(r)]
    return E,[14,13,11,7]+E[4:]
def geometry(r):
    u=(1<<r)-1
    def hit(x,y):return dot(apply(B[r],x),y)
    def turn(v,x):return x^hit(v,x)*v
    def lift(x):return reduce(lambda t,v:turn(v,t),actors[r],x)
    assert all(lift(lift(x))==x for x in range(1<<len(B[r])))
    F=[1,1,2,4,8,8] if r==6 else []
    assert all(lift(x)==apply(D[r],x)^apply(F,x)<<r for x in range(u+1))
    assert turn(32,7)==39
    P=[];dirty=set();original=full=0;counter=None
    for V in frames(r):
        d=[hit(v,7)*v for v in V];c=[hit(v,39)*v for v in d]
        s,t=apply(d,u),apply(c,u)
        P.append(dict(d=d,c=c,S=s,C=t,bit=hit(s,t)))
        assert s==apply(B[r],7)
        assert reduce(xor,(dot(v,s)*dot(v,apply(B[r],39))*v for v in V))==t
        for X in range(u+1):
            for a in range(1<<(len(B[r])-r)):
                x,y=lift(X^(a<<r)),lift(u)
                assert hit(x,y)==hit(X,u)
                E=apply(B[r],x&u)^X
                R=0
                for v in V:
                    m=turn(x,turn(v,y))
                    R^=turn(v,m)^m
                    assert turn(v,turn(x,turn(v,turn(v,m))))==y
                Q=R^turn(X,u)
                assert Q==X^((1^hit(X,u))*E) and not dot(51,Q^X)
                dirty.add(Q^X);original+=dot(1,Q^X);full+=int(X!=Q)
                if dot(1,Q^X) and counter is None:counter=[X,a,Q]
    e=len(span([a^b for a,b in zip(*( [d^(c<<r) for d,c in zip(p['d'],p['c'])] for p in P))])).bit_length()-1
    assert [p['bit']for p in P]==[1,0]
    passes=[x for x in A if not apply(F,x)]
    return dict(pools=P,e=e,states=2**(r+1)-2**(r-e),dirty=sorted(dirty),oldWrong=original,fullWrong=full,example=counter,
                passes=len(passes),negative=sum(dot(51,x)for x in passes))
T=[-1]+sorted(lags)
def mask(t):return sum(1<<i for i,k in enumerate(lags) if k<=t)
def groups(r,t):
    g=defaultdict(Counter)
    for x in A:
        x%=2**r
        g[x&mask(t)][x]+=1
    return g
S=10**15
def scaled(v,upper):
    return tuple(int(-((-x*S)//1) if upper else (x*S)//1)for x in v)
@lru_cache(None)
def dp(weights,V,floor):
    H=[0]
    for w in weights:
        J=[-10**64]*(len(H)+4)
        for i,c in enumerate(H):
            if c<0:continue
            for j in range(floor,5):
                J[i+j]=max(J[i+j],c+w*V[j])
        H=J
    return H
def allocate(r,t,z,floor=1):
    g=groups(r,t)
    vals=Counter(tuple(sorted(v.values(),reverse=True))for v in g.values())
    m=max(map(len,vals))
    def solve(V):
        tables=[(dp(w,V,floor),a)for w,a in vals.items()]
        return [sum(a*h[min(i,len(h)-1)] for h,a in tables) for i in range(m*floor,4*m+1)]
    L=solve(scaled(z['lo'],False));U=solve(scaled(z['hi'],True))
    assert all(0<=b-a<=1024 for a,b in zip(L,U))
    return dict(m=m,start=m*floor,curve=[round(a/(512*S),12)for a in L])
if __name__=='__main__':
    z=experiment(2,0,16)
    out={r:dict(geometry=geometry(r),weights=sorted(Counter(x%2**r for x in A).items()),
                frontier=[allocate(r,t,z)for t in T])for r in [6,8]}
    print(json.dumps(dict(banks=out,T=T,phases=A),separators=(',',':')))
