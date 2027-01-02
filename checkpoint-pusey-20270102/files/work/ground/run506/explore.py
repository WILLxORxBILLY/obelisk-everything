# a place of n points. Signed swaps of points that are their own undoing: x -> sign * point, symmetric, square 1 (can be a step both ways alike); minus the other way, square -1 (kept in the place)
import itertools, numpy as np
def things(n):
    sym=[]; anti=[]
    for p in itertools.permutations(range(n)):
        if any(p[p[i]]!=i for i in range(n)): continue
        for s in itertools.product((1,-1),repeat=n):
            M=np.zeros((n,n),int)
            for i in range(n): M[i,p[i]]=s[i]
            if (M.T==M).all(): sym.append(M)
            elif (M.T==-M).all(): anti.append(M)
    return sym,anti
def sets(n):
    sym,anti=things(n); V=[(1,m) for m in sym]+[(-1,m) for m in anti]; N=len(V); oth=[[0]*N for _ in range(N)]
    for i,j in itertools.combinations(range(N),2):
        if not (V[i][1]@V[j][1]+V[j][1]@V[i][1]).any(): oth[i][j]=oth[j][i]=1
    A=[sum(1<<j for j in range(N) if oth[i][j]) for i in range(N)]; full={}
    def go(c,k):
        if not c: full[k]=full.get(k,0)+1; return
    # all sets that can not be made larger, by (steps, kept)
    def bk(R,P,X):
        if not P and not X: k=(sum(V[i][0]==1 for i in R),sum(V[i][0]==-1 for i in R)); full[k]=full.get(k,0)+1; return
        u=max((i for i in range(N) if (P|X)>>i&1),key=lambda i: bin(P&A[i]).count('1')); Q=P&~A[u]
        while Q:
            i=(Q&-Q).bit_length()-1; bk(R+[i],P&A[i],X&A[i]); P&=~(1<<i); X|=1<<i; Q&=Q-1
    bk([],(1<<N)-1,0); return len(sym),len(anti),full
for n in (1,2,3,4): print(n,'points : swaps alike both ways, turned',sets(n)[:2],'; largest sets of things each two other (steps, kept) : how many',sets(n)[2],flush=True)
