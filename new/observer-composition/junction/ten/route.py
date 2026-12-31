"""Conditional rank-six physical actuator using only F18 on one recipient.
Six controls are immutable profiles 1 or 2, positive symbols in JSON are
fixed actors, negative symbols -(j+1) read control j again.
"""
from itertools import combinations
from collections import deque
from functools import lru_cache
from pathlib import Path
import json
P=(1,3,5,8)
F=(3,5,8,16,32,17)
E=[1<<i for i in range(6)]
V=range(1,64)
def hit(a,b):return ((((a&21)<<1)|((a&42)>>1))&b).bit_count()%2
def turn(a,x):return x^a if hit(a,x) else x
def actor(t,n):return t if t>=0 else 1+((n>>(-t-1))&1)
def apply(w,n,x):
    for s in w:x=turn(actor(s,n),x)
    return x
def comm(u,v):return u+v+u[::-1]+v[::-1]
def wrap(u,w):return u+w+u[::-1]
def pair_orbits():
    out={(5,2):[]}; queue=deque(out)
    while queue:
        a,b=queue.popleft()
        for t in F+(2,):
            p=turn(t,a),turn(t,b)
            if p not in out:
                out[p]=out[a,b]+[t]
                queue.append(p)
    assert set(out)=={(a,b) for a in V for b in V if hit(a,b)}
    return out
paths=pair_orbits()
def test_equal(u,v):
    assert all(apply(u,0,x)==apply(v,0,x) for x in E)
def select(I):
    # Literals +/- (j+1), true when the listed rail is respectively 2 or 1.
    if len(I)==1:
        x=[-abs(I[0])]
        if I[0]<0:x=wrap([3],x)
        return (x+[5])*2
    j=len(I)//2
    return wrap([3],comm(select(I[:j]),wrap([3,8,5],select(I[j:]))))
@lru_cache(None)
def pairs(a):
    # Seven commuting transvections of a three-dimensional isotropic space
    # have product identity. Pair the six others via an intermediate hit.
    for b,c in combinations(V,2):
        if hit(a,b) or hit(a,c) or hit(b,c):continue
        m=[b,c,b^c,a^b,a^c,a^b^c]
        if len(set(m+[0,a]))<8:continue
        out=[]
        for i in (0,2,4):
            l,r=m[i:i+2]
            k=min((q for q in V if hit(q,l) and hit(q,r)),
                  key=lambda q:len(paths[l,q])+len(paths[q,r]))
            out.extend([(l,k),(k,r)])
        test_equal([t for p in out for t in p],[a])
        return out
def conditional(a,I):
    # I has at least one positive literal.
    i=next(i for i in I if i>0)
    u=select(I)
    acc=[]
    for p in pairs(a):
        transport=[-i if k==2 else k for k in paths[p]]
        acc+=wrap(transport[::-1],u)
    return acc
def make():
    blocks=[]
    for j,p in enumerate(E):
        b=E[j^1]
        v=[]
        for k in range(j+1,6):
            if k==(j^1):
                v+=conditional(b,[k+1])
            else:
                for t in (b,E[k],E[k]^b):v+=conditional(t,[k+1])
                if k%2==1:v+=conditional(b,[k,k+1])
        central=conditional(p,[j+1]+[-(i+1) for i in range(j)])
        blocks.append((j,len(v),len(central),wrap(v[::-1],central)))
    return blocks
def verify():
    blocks=make()
    word=sum((b[-1] for b in blocks),[])
    assert set(word)==set(F)|set(range(-6,0))
    test_equal([2,5,2,5],[5,2])
    c=[5,2]
    test_equal(wrap([3],comm(c,wrap([3,8,5],c))),c)
    # Evaluate every target simultaneously as six bit columns. This is
    # a verification method, not a primitive operation in the device.
    src=[sum(((y>>i)&1)<<y for y in range(64)) for i in range(6)]
    for n in range(64):
        z=src[:]
        for w in [word,word[::-1]]:
            for k in w:
                a=actor(k,n)
                m=0
                for j in range(6):
                    if (a>>j)&1:m^=z[j^1]
                for j in range(6):
                    if (a>>j)&1:z[j]^=m
            if w is word:
                assert [sum(((b>>y)&1)<<j for j,b in enumerate(z)) for y in range(64)]==[turn(n,y) for y in range(64)]
        assert z==src
    out=dict(turns=len(word),schema='positive fixed, -(j+1) addresses rail j, low bit first',
             maximumRoute=max(map(len,paths.values())),orderedHittingPairs=len(paths),
             operands={str(k):word.count(k) for k in sorted(set(word))},
             branches=[dict(pivot=j,frame=l,test=c,total=len(w)) for j,l,c,w in blocks],word=word)
    Path('route.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
    print('Conditional T_a',out['turns'],'turns. Input symbols',out['operands'],'all 4096 pairs and literal inverse passed.')
if __name__=='__main__':verify()
