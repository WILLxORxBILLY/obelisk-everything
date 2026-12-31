"""Recognize a universal reversible target interface, with no hardwired control bit."""
from pulse import turn,hit
from collections import deque
import json
from pathlib import Path
from itertools import product

def prod(a,b):return bytes(b[i] for i in a)
def inv(a):return bytes(a.index(i) for i in range(len(a)))
def bracket(a,b):return prod(prod(a,b),prod(inv(a),inv(b)))
def closure(G,I):
    Q=[I]
    seen={I}
    for x in Q:
        for a in G:
            v=prod(x,a)
            if v not in seen:
                Q.append(v);seen.add(v)
    return seen

def normal(seeds,ambient,I):
    basis=[]
    seen={I}
    pending=deque(seeds)
    while pending:
        x=pending.popleft()
        if x in seen:continue
        basis.append(x)
        seen=closure(basis,I)
        for a in ambient:
            pending.append(prod(prod(inv(a),x),a))
    return basis,seen
def flips(X,n):
    values=set()
    for p in X:
        if {p[1],p[2]}=={1,2} and {p[n+1],p[n+2]}=={n+1,n+2}:
            values.add(str(p[1]-1)+str(p[n+1]-n-1))
    return sorted(values)
def analyze(n,anchors):
    def two(a,b):
        return bytes([turn(a,i) for i in range(n)]+[n+turn(b,i) for i in range(n)])
    I=two(0,0)
    h=[two(a,a) for a in anchors]
    r=two(1,2);s=two(2,1)
    H=closure(h+[r],I)
    F=h+[r,s]
    bs,L=normal([prod(inv(r),s)],F,I)
    result=dict(rank=n.bit_length()-1,fixed=anchors,H=len(H),diagonal=flips(H,n),F=len(closure(F,I)))
    # Normal closure under F gives [K,L] because both K and L are F-normal.
    b,K=bs,L
    stages=[]
    while True:
        stages.append([len(K),flips(K,n)])
        y,Z=normal([bracket(i,j) for i in b for j in bs],F,I)
        assert Z<=K
        if Z==K:break
        b,K=y,Z
    return dict(**result,stages=stages)
def raw():
    # Generate the kernels of "identity at y", projected at x.
    I=bytes(range(16))
    P=[bytes(turn(a,i) for i in I) for a in I]
    C=[P[j] for j in [1,3,5,8]]
    J=closure(C,I)
    assert len(J)==120
    results={}
    for x in range(1,16):
        A=C+[P[x]]
        size=len(closure(A,I))
        assert size in [120,720]
        for y in range(16):
            if y==x:continue
            if P[y] in J:seed=prod(P[x],P[y])
            else:
                h=next(v for v in sorted(J) if bracket(v,P[y])==I and bracket(v,P[x])!=I)
                seed=bracket(h,P[x])
            B,N=normal([seed],A,I)
            # The common even part includes the same 60-element group on five vertices.
            even=closure([prod(i,j) for i in C for j in C],I)
            assert len(even)==60 and even<=N
            results[str(size)]=results.get(str(size),0)+1
    return results
data=[analyze(4,[1,2,3]),analyze(16,[3,5]),analyze(16,[3,5,8])]
assert len(data[0]['diagonal'])<4
assert len(data[-1]['diagonal'])==4 and len(data[-1]['stages'][-1][1])==4
R=raw()
print('Complement tests',data)
print('All 225 ordered raw separations, sizes of projected groups',R)
Path('groups.json').write_text(json.dumps(dict(examples=data,raw=R),indent=2)+'\n')
