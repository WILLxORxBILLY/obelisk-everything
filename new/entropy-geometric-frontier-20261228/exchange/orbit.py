"""Exact 512-cycle spectral support. Includes an independent finite-field rank and outward interval bounds."""
import json,sys,hashlib
from fractions import Fraction as Q
from pathlib import Path
from math import isqrt
if not __debug__:raise RuntimeError('enable assertions')
N=512
steps=[2**i for i in range(9)]
src=Path('../capture/rig.json').read_bytes()
rig=json.loads(src)
s=list(map(int,json.loads(Path('../cycle/native/words.json').read_bytes())['trace']))
X=[sum(s[(i+k)%N] for k in [0,4,6,10])%2 for i in range(N)]
assert X==rig['sign']==rig['series'][0]['bits']
def signature(x):
    assert len(x)==N and sum(x)==N//2
    return [sum((sum(x[i::2*m])-sum(x[i+m::2*m]))**2 for i in range(m)) for m in steps]
def rank(row):
    # Cyclic shifts by polynomial Euclidean division modulo 65537
    p=65537
    a=[p-1]+[0]*(N-1)+[1]
    b=[(1-2*x)%p for x in row]
    while b:
        c=pow(b[-1],-1,p)
        while len(a)>=len(b):
            t=a[-1]*c%p
            j=len(a)-len(b)
            if t:
                for i,v in enumerate(b):a[i+j]=(a[i+j]-v*t)%p
            while a and not a[-1]:a.pop()
        a,b=b,a
    return N+1-len(a)
A=[signature(rec['bits'])for rec in rig['series']]
assert len(A)==129 and all(min(t)>0 for t in A)
assert A[0]==[400,200,136,8,56,136,120,144,128]
assert A[18]==[256,128,128,32,96,152,136,128,128]
checks=[rank(rec['bits'])for rec in rig['series']]
assert checks==[511]*129
alternating=[i%2 for i in range(N)]
assert signature(alternating)==[65536]+[0]*8 and rank(alternating)==1
print('Actual F from phases 0,4,6,10. Cyclotomic squared remainder norms for the negative indicators')
print('F',A[0],'G',A[18])
print('All 129 give rank 511 by integer residues and independently mod 65537. Alternating gives 1.')
# Rigorous cos(2 pi j/512) bounds in fixed point.
S=10**170
a=b=0  # cos(pi/2)
for _ in range(7):
    a,b=isqrt((S+a)*S//2),isqrt((S+b)*S//2)+1
C=[(S,S),(a,b)]
for _ in range(2,129):
    l,h=C[-1];p,q=C[-2]
    v=[j*k for j in [a,b] for k in [l,h]]
    C.append((2*min(v)//S-q,-((-2*max(v))//S)-p))
assert C[128][0]<=0<=C[128][1]
def cosine(j):
    h=min(j%N,N-j%N)
    if h<=128:return C[h]
    l,u=C[256-h]
    return -u,-l
def weights(X):
    w=[1-2*z for z in X]
    auto=[sum(a*w[(j+i)%N] for i,a in enumerate(w)) for j in range(N)]
    out=[]
    for k in range(1,257):
        l=h=0
        for j,v in enumerate(auto):
            a,b=cosine(j*k)
            l+=min(a*v,b*v);h+=max(a*v,b*v)
        f=1 if k==256 else 2
        assert 0<l<=h and h-l<S//10**90
        out.append((Q(f*l,N*N*S),Q(f*h,N*N*S)))
    assert sum(a for a,b in out)<=1<=sum(b for a,b in out)
    return out
def summary(X):
    w=weights(X)
    i=min(range(256),key=lambda j:w[j][1])
    l,h=w[i]
    assert all(a>h for j,(a,b) in enumerate(w) if i!=j)
    # scaled lower and upper decimal bounds
    def bounds(a,b):
        M=10**18
        return [a*M//1,-((-b*M)//1)]
    return {'frequency':i+1,'weight':bounds(l,h),'inverse':bounds(1/h,1/l),'all':[bounds(a,b)for a,b in w]}
res={'input':hashlib.sha256(src).hexdigest(),'m':steps,'certificates':A,'scale':10**18,'F':summary(X),'G':summary(rig['series'][18]['bits'])}
for key in 'FG':
    print(key,{k:v for k,v in res[key].items() if k!='all'},'in units 1e-18')
file=Path('orbit.json')
if '--build' in sys.argv:file.write_text(json.dumps(res,separators=(',',':'))+'\n')
assert res==json.loads(file.read_bytes())
