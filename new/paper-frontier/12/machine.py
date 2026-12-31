"""One rank-22 profile. Bits 0..5 base, 6..11 residual core, 12..21 monitor."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path.cwd()))
from core import *
data=json.loads(Path("census.json").read_text())
I,J1=data['good']
# R and its dual live in the monitor space. Third role differs from first on Fu=6.
R=1<<20
dual=R<<1
roles=[I,J1,[I[0],I[1]^(R>>6),I[2],I[3]]]
actors=[lift(u) for u in roles]
triangle=[lift(u) for u in data['bad']]
U,V=1<<18,1<<19
gray=[0,1,3,2]
def quad(x):return dot(x&21,x>>1)
def code(mask,t):
    x=mask%16+16*gray[t%4]
    return V^(x<<12)^((quad(x)^(mask>>5))*U)^(((mask>>4)&1)*R)
def tr(x):return [x,x^U]+([U] if not quad(x>>12) else [])
clock=[48<<12]+tr(16<<12)
letters=[(tr(1<<(12+j)) if j<4 else [U^R,U] if j==4 else [U] if j==5 else [])+clock for j in range(7)]
words=[list(range(6)),[0,2,4,5,6,3],[4,2,1,3,0,5,6,6],[0,1,2,3,4,5,4,4,4,4]]
def schedule(i,j):
    # insert three role lifts interleaved with the first three ticks
    L=[actors[1],actors[0],actors[j]]
    instructions=[]
    for h,t in enumerate(words[i]):
        if h<3:instructions+=L[h]
        instructions+=letters[t]
    return instructions
def parity(w):return add(1<<i for i in w if i<6)
def run():
    assert rank(sum(roles,[]))==7 and rank(gram(roles))==6
    assert all(not hit(lin(v,6),p) for i,v in enumerate(roles) for j,t in enumerate(roles) if (i==1)!=(j==1) for p in t)
    for j,w in enumerate(letters):
        assert all(walk(w,x)==x for x in base(12)+[R])
        for m,t in product(range(64),range(4)):
            z=code(m,t);u=walk(w,z)
            assert u==code(m^(1<<j if j<6 else 0),t+1)
            assert walk(w[::-1],u)==z
    for x in range(64):
        for i,v in enumerate(roles):
            w=actors[i]
            assert walk(w,x)==d[x]^(lin(v,f[x])<<6)
            assert all(walk(w,a)==a for a in base(22)[12:21])
    assert all(walk(w,walk(w,a))==a for a in base(22) for w in actors+triangle)
    # linear identities imply commutation on every full input
    assert all(walk(w,walk(t,a))==walk(t,walk(w,a)) for a,w,t in product(base(22),actors,letters))
    for i,j in product(range(4),(0,2)):
        w=schedule(i,j);M=parity(words[i])
        for x in range(64):
            a=walk(w,x^V)
            b=walk(actors[1]+actors[0]+actors[j],x)
            assert a==b^code(M,len(words[i])) and Q(x)==Q(a&63)
            assert walk(w[::-1],a)==x^V
            peeled=walk((actors[1]+actors[0]+actors[j])[::-1],a)
            assert peeled==x^code(M,len(words[i]))
    assert walk(actors[0],63^code(0,0))==walk(actors[2],63^code(16,0))
    # All possible prefix states by length and exact count of accepted words.
    masses={V:1};log=[]
    for n in range(11):
        log.append([n,len(masses),masses.get(code(63,6),0)])
        if n<10:assert log[-1][-1]==(720 if n==6 else 0)
        dist=Counter()
        for v,h in masses.items():
            for w in letters:dist[walk(w,v)]+=h
        masses=dist
    assert log[10][2]>0
    paths=[]
    for j,w in product((0,2),range(4)):
        v=5^V;t=[v]
        for k,a in enumerate(words[w]):
            if k<3:v=walk(actors[[1,0,j][k]],v)
            v=walk(letters[a],v);t.append(v)
        paths.append(t)
    print(json.dumps(dict(roles=roles,actors=actors,triangle=triangle,letters=letters,
          words=words,paths=paths,counts=log,collision=walk(actors[0],63^V)),indent=1))
if __name__=='__main__':run()
