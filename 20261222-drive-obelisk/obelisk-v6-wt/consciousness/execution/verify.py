"""Exhaustive arithmetic for A,B,C,D plus a two-coordinate memory.
No libraries required. Words act from left to right. The reference j-turn
appears only in checks, never in the menu being searched."""
from collections import deque, Counter
import sys

assert __debug__, "Use Python without -O."
A,B,C,D,d,e = I = tuple(1 << k for k in range(6))
j=A^B^C
def wt(x):
    return bin(x).count("1")
def test(x,y):
    return (wt(x&y&15)+wt(x&15)*wt(y&15)+int(bool(x&d) and bool(y&e))+
            int(bool(x&e) and bool(y&d))) % 2
def turn(q,x):
    return x^q if test(q,x) else x
def ideal(v,x):
    return x ^ (v if test(x,j) else 0) ^ (j if test(x,v) else 0)
def quad(x):
    # Coordinates x = u + a*j + p*(D+A+B) + m.
    a,p=bool(x&C),bool(x&D)
    u=(x ^ (j if a else 0) ^ (A^B if p else 0)) & 3
    return int(a and p)^int(bool(u))^int(bool(x&48))
def mixed(x):
    return bool(x&48) and x&7 not in (0,j)

R=range(64)
T=tuple(tuple(turn(q,x) for x in R) for q in R)
def apply(G,x):
    r=0
    for i,y in zip(I,G):
        if i&x:r^=y
    return r
def run(word,x):
    for q in word:x=T[q][x]
    return x
def name(x):
    return ''.join(c for i,c in zip(I,"ABCDde") if i&x) or "0"
def text(word):
    if word is None:return "impossible"
    return str(len(word))+"   "+" ".join(map(name,word))

def close(menu):
    assert j not in menu
    seen={I:()};queue=deque([I])
    while queue:
        G=queue.popleft()
        for q in menu:
            t=T[q]
            H=tuple(t[x] for x in G)
            if H not in seen:
                seen[H]=seen[G]+(q,)
                queue.append(H)
    return seen

def axes(menu):
    orbit=set(menu)
    while True:
        new=orbit|{turn(q,x) for q in menu for x in orbit}
        if new==orbit:return new
        orbit=new

local=(A,B,C,d,e)
linked=local+(A^d,)
available=tuple(q for q in R if q and q!=j and not test(j,q))
assert len(available)==30
pure=tuple(q for q in available if not mixed(q))
assert len(pure)==12
cut=tuple(q for q in available if wt(q)<=2)
assert len(cut)==15
target=tuple(T[j][x] for x in I)
spec=tuple(ideal(d,x) for x in I)
weak=tuple(turn(j,x) for x in spec)
assert weak==tuple(run([d,d^j],x) for x in I)
assert all(quad(x^y)==quad(x)^quad(y)^test(x,y) for x in R for y in R)
assert all(quad(q)==int(not mixed(q)) for q in available)
assert all(quad(T[q][x])==quad(x) for x in R for q in pure)
assert quad(D)!=quad(D^j) and quad(D)!=quad(D^d) and quad(D)==quad(D^d^j)
assert all(run([A,B^C,d,d^j,A^d,A^d^j],x)==turn(j,x) for x in R)
assert all(ideal(d^e,ideal(e,ideal(d,x)))==turn(j,x) for x in R)
assert all((turn(j,ideal(d,x))&48)==(ideal(d,x)&48) and
           all(test(q,turn(j,ideal(d,x)))==test(q,x) for q in (A,B,C)) for x in R)
# Compute every subgroup from scratch. Basis images identify the linear maps.
if __name__=="__main__":
    print(sys.version.splitlines()[0])
    print("New direct axis   number of maps   shortest j-turn   shortest clean blank write")
    census=Counter()
    for q in available:
        G=close(local+(q,))
        wr=min((len(w) for g,w in G.items() if g[:4]==spec[:4]),default=None)
        assert (target in G)==(wr is not None)==mixed(q)
        if mixed(q):
            assert len(G)==23040
            assert axes(local+(q,))==set(available)
        key=(len(G),len(G[target]) if target in G else None,wr)
        census[key]+=1
        print("%6s %16d %17s %25s"%(name(q),*key))
    print("Summary",census)
    for menu,count,dist in [((A,B,C,D),120,None), (local,144,None),
        (pure,576,None),(linked,23040,24),(cut,23040,12),(available,23040,6)]:
        G=close(menu)
        assert len(G)==count
        if dist is not None:assert len(G[target])==dist
        else:
            assert target not in G
        print("\nMenu:",*map(name,menu))
        print("Maps",len(G),"     j in primitive axis orbit?",j in axes(menu))
        for label,g in [("Tj",target),("Wd",spec),("Tj Wd",weak)]:
            print(label,text(G.get(g)))
        if target in G:assert all(run(G[target],x)==T[j][x] for x in R)
        if D in menu:continue
        for flag,expected in [(0,spec),(1,weak)]:
            direct=[w for g,w in G.items() if g[:4]==expected[:4]]
            print("Blank flag hidden change",flag,"count",len(direct),
                  "shortest",text(min(direct,key=len,default=None)))
        if menu==linked:
            counts=Counter()
            for g in G:
                assert apply(g,j)==j
                if all((g[k]&48)==(spec[k]&48) and all(test(q,g[k])==test(q,I[k])
                    for q in (A,B,C)) for k in range(4)):
                    assert g[:4] in (spec[:4],weak[:4])
                    counts[g[:4]==spec[:4]]+=1
            assert counts=={False:6,True:6}
            print("Full flag and preserved internal readings",counts)
            repeat=(A,C,d,A^d,C,e,A^d,B)*3
            assert all(run(repeat,x)==T[j][x] for x in R)
            assert sum(len(w)>=24 for w in G.values())==1
            print("Repeated block, D trace",*[name(run(repeat[:i],D)) for i in range(25)])
            print("Lengths",sorted(Counter(map(len,G.values())).items()))
    print("Quadratic obstruction, closure, six-turn product and all 64 inputs passed.")
