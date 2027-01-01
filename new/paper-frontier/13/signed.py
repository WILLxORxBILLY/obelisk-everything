"""Exact Gaussian integer coefficients, denominator sqrt(2)^word_length."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'12'))
from core import *
from functools import lru_cache
@lru_cache(None)
def low(a):
    return add((lin(J,v) if v<64 else ej(v))&(v-1) for v in base(a.bit_length()) if a&v)
def unit(a):return dot(low(a),a)
def expand(word):
    L={(0,0):1}
    for pair in word:
        N=Counter()
        for (x,b),c in L.items():
            for y,(d,v) in pair.items():
                N[x^y,b^d]+=c*v*(-1)**(dot(low(x),y)^(b&d))
        L={x:c for x,c in N.items() if c}
    return L
def contact(p,q,a=1,b=1):
    assert B(p,q)
    return {p:(unit(p),a),q:(unit(q),b)}
roles=[[76,282,297,1156,692],[588,2522,2537,1156,180]]
parents=[[128,148,32,22,256],[75,95,607,22,598]]
def module(i):
    return [contact(p,p^a) for p,a in zip(parents[i],roles[i]) if a!=1156]

def tags(k):
    assert k>=4 and not k%2
    v=[1<<(12+2*i) for i in range(k-2)]
    return [0]+v+[add(v)]
def gate(i,k):
    u=tags(k)[i]
    return contact(22,22^1156^u,1,-1 if i==k-1 else 1)
def data(i,k):
    j=int(i==k-1)
    return [(x,x^a^(tags(k)[i] if a==1156 else 0)) for x,a in zip(parents[j],roles[j])]
def normal(k):
    # Literal and signed Cayley graphs and first encounter with -1.
    mask=(1<<k)-1
    D={(0,0):0};queue=[(0,0)]
    for x,z in queue:
        for j in range(k):
            high=x&(-2<<j)
            w=x^(1<<j),z^high^((high.bit_count()%2)<<j)
            if w not in D:D[w]=1+D[x,z];queue.append(w)
    assert len(D)==2**(2*k-1) and D[0,mask]==2*k
    assert all(D[0,z]==2*z.bit_count() for z in range(1<<k) if not z.bit_count()%2)
    return [k,len(D),len(D)//2,D[0,mask]]
def run():
    for i in range(2):
        assert expand(module(i)*2)=={(0,0):16}
        assert all(B(x,22)==B(x,1156)==0 for pair in module(i) for x in pair)
        assert all(walk(roles[i],x)%64==d[x] for x in base(6))
    assert expand((module(0)+module(1))*2)=={(0,0):256}
    # Exact operator check on all parent sign cases is separate from binary effect.
    assert lin(J,22)&63
    for k in [4,6,8,10]:
        assert all(expand([gate(i,k)]*2)=={(0,0):2} for i in range(k))
        for i,j in combinations(range(k),2):
            assert expand([gate(i,k),gate(j,k)]*2)=={(tags(k)[i]^tags(k)[j],0):4*(-1)**(j==k-1)}
        # The cyclic relation, and independence of the grade maps.
        xs=[1156^v for v in tags(k)]
        assert rank([sum(a<<(b*32) for b in range(32) if a>>b&1) for a in xs])==k
        assert expand([gate(i,k) for i in range(k)])=={s:-v for s,v in expand([gate(i^1,k) for i in range(k)]).items()}
    k=4
    full=lambda i:module(int(i==k-1))+[gate(i,k)]
    w=sum(map(full,range(k)),[]);v=sum([full(i^1) for i in range(k)],[])
    assert expand(w)=={s:-c for s,c in expand(v).items()}
    assert expand(w+v[::-1])=={(0,0):-(1<<20)}
    return dict(table=[normal(k) for k in range(4,11,2)],parents=[data(i,4) for i in range(4)],terms=len(expand(w)))
if __name__=='__main__':print(json.dumps(run(),indent=1))
