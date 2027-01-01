"""Control the permutation quotient and the six-factor identity in CP13."""
import json,sys
from pathlib import Path
sys.path.insert(0,str(Path.cwd().parent/'13'))
from cut import matrix,U,Z,H,sections,gram,lin,transpose,rank,combinations,product
def chain(a,b):
    return [lin(a,x) for x in b]
def reduceMasks(v):
    basis={}
    for x in v:
        while x:
            y=x.bit_length()
            if y in basis:x^=basis[y]
            else:basis[y]=x;break
    return list(basis.values())
def control(m):
    colors=[i//2 for i in range(2*m)]
    blocks=[Z if colors[i]!=colors[j] else U[2] for i,j in combinations(range(2*m),2)]
    G=matrix(blocks,2*m)
    # Full actor pairing is H plus auxiliary block, on each pair.
    M=[u^sum(H[i%5]<<(j*5) for j in range(2*m)) for i,u in enumerate(G)]
    assert rank(M)>=5*(m-1)
    def act(i,x):
        b=(x>>(5*i))&31
        return x^lin(M[5*i:5*i+5],b)
    def perm(w):
        p=list(range(m+1))
        for a in w:
            i=a//2+1;p[0],p[i]=p[i],p[0]
        return p
    def invisible(p):
        mask=(1<<(m+1))-1
        return all(((1<<i)^(1<<p[i])^1^(1<<p[0])) in [0,mask] for i in range(1,m+1))
    from itertools import permutations
    assert sum(invisible(p) for p in permutations(range(m+1)))=={1:2,3:4}.get(m,1)
    # Build a basis of successive images for a supplied family of kernel words.
    W=[[i,i^1] for i in range(0,2*m,2)]
    W+=[list(ab)*3 for ab in combinations(range(2*m),2) if ab[0]//2!=ab[1]//2]
    if m==3:W+=[[0,2,4,2],[2,0,4,0]]
    for w in W:assert invisible(perm(w))
    V=[1<<i for i in range(10*m)]
    counts=[len(V)]
    # First five differences leave in ker M in the pairing record; then one
    # more gives zero on actual carrier. Include the full accumulated coefficients.
    for _ in range(6):
        out=[]
        for x,w in product(V,W):
            y=x;z=0
            for i in w:
                z^=y&(31<<(5*i))
                y=act(i,y)
            out.append(y^x)
            if _==5:assert z==0
        V=reduceMasks(out);counts.append(len(V))
    return [m,rank(M),len(W),counts]
if __name__=='__main__':
    for u in U:
        a=[x^y for x,y in zip(H,u)];b=transpose(a)
        assert not any(chain(a,chain(b,a)))
    print(json.dumps([control(m) for m in range(1,8)],indent=1))
