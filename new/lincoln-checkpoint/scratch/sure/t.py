# numbers of things by meaning when each two are compared once, in step: new(r) = start(r) + half of the ordered pairs of others that give r
from fractions import Fraction as Fr
def frame(G):
    m=len(G); return lambda p,q: sum(G[i][j] for i in range(m) if p>>i&1 for j in range(m) if q>>j&1)&1
def run(G,start,D,half):
    B=frame(G); M=1<<len(G); st=[start.count(r) for r in range(M)]; c=st[:]; out=[c]
    for _ in range(D): c=[st[r]+sum(c[p]*c[p^r] for p in range(M) if B(p,p^r))//(2 if half else 1) for r in range(M)]; out.append(c)
    return out
path=lambda m:[[1 if abs(i-j)==1 else 0 for j in range(m)] for i in range(m)]
full=lambda m:[[1 if i!=j else 0 for j in range(m)] for i in range(m)]
for name,G,st in (('one x and one y',path(2),[1,2]),('four in a row',path(4),[1,2,4,8]),('four, all linked',full(4),[1,2,4,8]),('five in a row',path(5),[1,2,4,8,16])):
    for half in (0,1):
        o=run(G,st,16,half); r=[]
        for c in o: 
            live=[v for v in o[-1] if v]; cc=[c[i] for i,v in enumerate(o[-1]) if v]; r.append((float(Fr(min(cc)*len(cc),sum(cc))),float(Fr(max(cc)*len(cc),sum(cc)))))
        print(name,'| each two once' if half else '| both orders  ','| lowest and highest share, times even, at depths 4, 8, 12, 16:',[tuple(round(v,3) for v in r[d]) for d in (4,8,12,16)])
print([sum(c) for c in run(path(2),[1,2],5,1)],[sum(c) for c in run(path(4),[1,2,4,8],4,1)])
