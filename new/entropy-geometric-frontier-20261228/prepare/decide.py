"""Decide the remaining bit by rank tests. The full pair loop can be very large."""
from pathlib import Path
import runpy,sys,os
os.chdir(Path(__file__).resolve().parent)
globals().update({k:v for k,v in runpy.run_path('orders.py').items() if not k.startswith('_')})
def divides(X):
    n=len(X);m=n//2;k=n.bit_length()-1;mask=(1<<m)-1
    R=trans(X,k)
    def dv(x):return (x^(x>>m))&mask
    def candidates(B):
        S=span(B)
        for i in range(1,len(S)):
            for j in range(i+1,len(S)):
                if j<i^j:yield (i,j),S[i]&S[j]
    def good(B):
        # B has independent opposite differences. Cells are sets of residue indices.
        V=span(B);D=list(map(dv,B))
        cells=[mask]
        while len(cells)<m:
            def refine():
                # First check products with known cell indicators.
                for s in cells:
                    if s.bit_count()==1:continue
                    for g in null([v&s for v in D]):
                        t=linear(B,g)&s
                        if t and t!=s:return t
                # A necessary condition modulo the cell indicators can often exclude
                # all factor planes at once by exterior-rank filtering.
                B2=[s|s<<m for s in cells[1:]]
                U=B+[x&y for y in B2 for x in B]
                edges=[(i,j) for i in range(len(B)) for j in range(i)]
                K=[h>>len(U) for h in null(list(map(dv,U+[B[i]&B[j] for i,j in edges]))) if h>>len(U)]
                if len(K)<13:
                    pairs=[]
                    for h in span(K)[1:]:
                        rows=[0]*len(B)
                        for a in selected(h):
                            i,j=edges[a];rows[i]|=1<<j;rows[j]|=1<<i
                        i=next(x for x in rows if x)
                        j=next(x for x in rows if x and x!=i)
                        if all(x in (0,i,j,i^j) for x in rows):pairs.append((i,j))
                else:pairs=((i,j) for i in range(1,len(V)) for j in range(i+1,len(V)) if j<i^j)
                for i,j in pairs:
                    u,v=V[i],V[j]
                    P=B+[u&(s|s<<m) for s in cells]+[v&(s|s<<m) for s in cells]+[u&v]
                    K=list(null([dv(x) for x in P]))
                    pivot=next((h for h in K if h>>(len(P)-1)),None)
                    if pivot is None:continue
                    for h in K:
                        w=linear(P,h)&mask
                        # A varying homogeneous row also witnesses growth by
                        # comparing a particular solution with its translate.
                        if any(w&s and (w&s)!=s for s in cells):return w
                return None
            w=refine()
            if w is None:return False
            cells=[v for s in cells for v in (s&w,s&~w) if v]
        return True
    return R,candidates,good,dv
def decide(k):
    X=windows(family['check'](k)[0],k)
    m=1<<(k-1)
    R,choices,good,dv=divides(X)
    if k<8 and good(R):return m-1,[]
    if k<8 and rank([dv(x) for x in R]+[dv(x&y) for i,x in enumerate(R) for y in R[:i]])<k*(k+1)//2:
        raise ValueError("Early gains possible. Use the unrestricted closure criterion.")
    if k<8:
        for ij,p in choices(R):
            if good(R+[p]):return m,[ij]
        # Matching witnesses at six and seven. Their one-auxiliary lower
        # checks above exhaust every choice of the first product plane.
        ij,lm={6:((1,2),(4,32)),7:((1,30),(14,16))}[k]
        p=linear(R,ij[0]) & linear(R,ij[1])
        q=linear(R+[p],lm[0]) & linear(R+[p],lm[1])
        assert rank(list(map(dv,R+[p,q])))==k+2 and good(R+[p,q])
        return m+1,[ij,lm]
    for ij,p in choices(R):
        for lm,q in choices(R+[p]):
            if rank(list(map(dv,R+[p,q])))!=k+2:continue
            if good(R+[p,q]):return m+1,[ij,lm]
    return m+2,None
if __name__=='__main__':
    if len(sys.argv)>1:
        k=int(sys.argv[1]);assert k>=8
        print('Order',k,decide(k))
    else:
        for k in range(3,8):
            print('Order',k,decide(k),flush=True)
