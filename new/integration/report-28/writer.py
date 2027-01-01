"""Exact signed permutations and pair additions. No density is discarded between calls."""
from itertools import product
from collections import defaultdict
import json
from fractions import Fraction as F

def W(a,v):
    return (v^int(a==1),-1 if a==2 and v else 1)
def step(x,j,a,T):
    s,v,q,p=x
    w,e=W(a,v)
    r=(q<<(1))%(1<<T)
    head=j^(q>>(T-1))
    return {(head,w,r,p):e,(head,v,r+1,p):1-2*s}

def gram(T):
    X=list(product(range(2),range(2),range(1<<T),range(2)))
    for j,a in product(range(2),range(3)):
        rows=defaultdict(dict)
        for x in X:
            for y,e in step(x,j,a,T).items():
                rows[y][x]=e
        assert len(X)==len(rows)
        for x in X:
            g=defaultdict(int)
            for y,e in step(x,j,a,T).items():
                for z,f in rows[y].items():g[z]+=e*f
            assert {z:w for z,w in g.items() if w}=={x:2}
    return len(X)
def test(T):
    hits=[0]*(T+1)
    def visit(t,s,x):
        hits[t]+=1
        if t==T:return
        for j,a in product(range(2),range(3)):
            z=defaultdict(int)
            for k,h in x.items():
                assert k[0]==s and k[2]<(1<<(T-1))
                for y,e in step(k,j,a,T).items():z[y]+=h*e
            # Compute the requested marginal for verification only. Recurse on z.
            R=[[0]*4 for i in range(4)]
            fibres=defaultdict(dict)
            for (v,w,q,p),h in z.items():
                assert v==j
                fibres[q>>1,p][2*(q&1)+w]=h
            for d in fibres.values():
                for i,u in d.items():
                    for l,v in d.items():R[i][l]+=u*v
            D=[[int(i==l)for i in range(4)]for l in range(4)]
            for v in range(2):
                w,e=W(a,v)
                D[w][2+v]=D[2+v][w]=(1-2*s)*e
            assert R==[[u*(1<<t)for u in row]for row in D]
            visit(t+1,j,z)
    visit(0,0,{(0,v,0,v):1 for v in range(2)})
    assert hits==[6**i for i in range(T+1)]
    return hits
def classical():
    # Nondegenerate balanced three-sign weights from an even-parity distribution
    p={z:F(1,4) for z in product([-1,1],repeat=3)if z[0]*z[1]*z[2]==1}
    assert all(sum(z[i]*w for z,w in p.items())==0 for i in range(3))
    assert all(tuple(-x for x in z) not in p for z in p)
    # Every possible 2-bit balanced integral weight table through weight 8
    good=0
    for a,b,c,d in product(range(9),repeat=4):
        if a+b==c+d and a+c==b+d:
            assert a==d and b==c
            good+=1
    return good
if __name__=='__main__':
    T=5
    print(json.dumps(dict(T=T,full_dimension=gram(T),accepted=test(T),patterns=classical()),sort_keys=True))
