from fractions import Fraction as Q
from pathlib import Path
import sys,json,hashlib,math
def mix(lo,hi,t):
    out={}
    for key,(L,T) in lo.items():
        L=list(map(tuple,L));P,U=hi[key];P=list(map(tuple,P))
        J=sorted(set(L+P));D={}
        for z,f,w in [(L,T,t),(P,U,1-t)]:
            for i,j,a,b in f:
                l,r=sorted((J.index(z[i]),J.index(z[j])))
                u,v=D.get((l,r),(0,0))
                D[l,r]=u+w*Q(a),v+w*Q(b)
        out[key]=[J,[[i,j,a,b] for (i,j),(a,b) in D.items()]]
    return out
t=Q(sys.argv[2])
d=Path(sys.argv[1])
assert __debug__ and t in (Q(1,2),1)
for name,digest in [("fourteen/kernel_23_200.json","565fea3833058f58bbc90279e318d0adc925530155e5d54589736254df5ddb24"),("eleven/kernel_all.json","3ae8b9b4d034a4c3d174c65d71a193d951b7bd9bf43351764cf707252391144d")]:
    assert hashlib.sha256((d/name).read_bytes()).hexdigest()==digest
K=mix(json.loads((d/'fourteen/kernel_23_200.json').read_bytes())['K'],json.loads((d/'eleven/kernel_all.json').read_bytes())['K'],t)
n=1<<160
root=math.isqrt(2*n*n)
def bounds(a,b):
    z=[a+b*Q(x,n) for x in (root,root+1)]
    l=math.nextafter(float(min(z)), -math.inf)
    h=math.nextafter(float(max(z)), math.inf)
    assert Q(l)<=min(z)<=max(z)<=Q(h)
    return (-l).hex(),h.hex()
def poly(a,b,i):
    p={(i,0,b):1}
    for _ in range(a):
        d={}
        for (u,v,w),c in p.items():
            for x,y,z,t in [(0,0,0,1),(2,0,0,-1),(0,0,2,-2),(1,0,1,2),(0,1,0,-4)]:
                j=u+x,v+y,w+z
                d[j]=d.get(j,0)+t*c
        p=d
    return p
for name in 'ABCDEFGR':
    I,T=K[name]
    P=[poly(*i) for i in I]
    J=sorted(set().union(*P),key=lambda x:(sum(x),x))
    assert len(J)<=112
    print(len(J))
    for u in J: print(*u)
    M={}
    for i,j,v,w in T:
        a,b=Q(v),Q(w)
        for l,r in ([(i,j)] if i==j else [(i,j),(j,i)]):
            for x,h in P[l].items():
                for y,k in P[r].items():
                    u,t=M.get((x,y),(0,0))
                    M[x,y]=u+a*(h*k),t+b*(h*k)
    for x in J:
        for y in J:
            a,b=M.get((x,y),(0,0))
            assert (a,b)==M.get((y,x),(0,0))
            print(*bounds(a,b) if a or b else (0,0))
