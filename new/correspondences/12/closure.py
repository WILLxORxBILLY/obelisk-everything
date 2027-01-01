"""Character orbits, local signed switch truth table and the 13-role witness."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from online import *
def syndrome(V):
    # all sections related by characters versus all zero-grade subsets
    c={sum(((x&a).bit_count()%2)<<j for j,x in enumerate(V)) for a in range(256)}
    K=[m for m in range(1<<len(V)) if not reduce(xor,(x for j,x in enumerate(V) if m>>j&1),0)]
    assert len(c)==256 and len(K)*len(c)==1<<len(V)
    assert all(not ((a&m).bit_count()%2) for a in c for m in K)
    return c,K
def signed3():
 # formal free grades 1,2,4. Neighbours hit and ends commute.
 for (x,p,q0),ops in repairs.items():
    for a,c in {(p,q0),(q0,p)}:
     for t in [0,1]:
        l=[a,2*x+t,4*c+2*t]
        def pair(u,v):return t*(((u>>1&1)&((v^(v>>2))&1))^((v>>1&1)&((u^(u>>2))&1)))
        def mul(u,v):
            k=reduce(xor,(row for j,row in enumerate(l) if u>>j&1),0)
            return u^v^(((k&v).bit_count()&1)<<3)
        def turn(u,v):return mul(u,v) if pair(u,v) else v
        for m in range(8):
            A=[(1<<j)+8*(m>>j&1) for j in range(3)]
            U=A[:]
            for j in PULSE:U[j:j+2]=turn(U[j],U[j+1]),U[j]
            for j,k in ops:U[k]=turn(U[j],U[k])
            assert U==(A if t else A[::-1])
 print('PASS all formal echoes, both orders, both hit classes, all initial signs')
signed3()
for name,tag,p,i,prep,V,h in layouts():
 C,K=syndrome(V)
 assert K==[0,sum(1<<V.index(x) for x in H)]
 assert 1<<i in C
 c,L0=syndrome(V+[V[i]^h[0]])
 assert 1<<i not in c and ((1<<9)|(1<<i)|(1<<V.index(h[0]))) in L0
 ops,I,_=path(V,i,h)
 U=V[:]
 for a,j in ops:U[j]=turn(U[a],U[j])
 a,d=I[0],I[2]; y,z=U[a],U[d]
 assert b(y,z)
 six=(y,y,z,z,z,y)
 assert rank(list(map(lift,U+[y,y,z,z])))==9
 W=braid(six,[0,1,1]*2+[3,4,4]*2)
 assert not b(six[0],six[5]) and b(W[0],W[5])
 assert braid(W,[0,1,1]*2+[3,4,4]*2)==six
print('PASS 280 exact character quotients and 13-role initialized carrier central flips')
