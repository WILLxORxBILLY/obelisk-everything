"""Dimension and timing controls, with exact signed permutation updates."""
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from factory import histories
from itertools import permutations,product
from fractions import Fraction as F
def app(p,v):
    out=[0]*len(p)
    for i,k in enumerate(p):out[abs(k)-1]=v[i]*(1 if k>0 else -1)
    return tuple(out)
def minus(r,M,v):
    out=[0]*len(v)
    for _,(x,y),mid,calls in histories(r):
        assert not mid
        w=v
        for a,b in calls:w=app(M[a],w)
        for i,z in enumerate(w):out[i]+=(-1)**(x+y)*z
    return tuple(out)
def test():
    perms=[tuple(i*s for i,s in zip(p,t)) for p in permutations([1,2,3]) for t in product((1,-1),repeat=3)]
    for a,b in product(perms,repeat=2):
        v=(1,0,0)
        seq=[]
        for i in range(3):
            v=minus((0,0),(a,b),v)
            seq.append(v)
        if any(v):
            print('qutrit',a,b,seq,'joint witness',F(sum(t*t for t in v),4**9))
            return True
assert test()
from factory import reports,programs,route
from triad import decode
A=(1,2,-3)
B=(2,3,1)
def step(r,v,verbose=False):
    table={}
    for _,ij,h,calls in histories(r):
        w=v
        for a,b in calls:w=app((A,B)[a],w)
        table.setdefault(h,{})[ij]=w
    found=set()
    for T in table.values():
        def relative(i,j):
            assert T[i,j]==T[0,0] or T[i,j]==tuple(-x for x in T[0,0])
            return int(T[i,j]!=T[0,0])
        assert relative(1,0)^relative(0,1)==relative(1,1)
        found.add(((relative(1,0),relative(0,1)),tuple(map(abs,T[0,0]))))
    assert len(found)==1
    return found.pop()
for r in ((0,0),(0,1,1),(0,1,0)):
    print(route(r),[step(r,tuple(int(j==i)for j in range(3)))for i in range(3)])
q=F(0)
for R in product(reports(),repeat=3):
    v=(1,0,0)
    signs=()
    for r in R:
        w,v=step(r,v)
        signs+=w
    q+=F(decode(signs)[2],2**sum(map(len,R)))
print('exact wrong block probability',q)
