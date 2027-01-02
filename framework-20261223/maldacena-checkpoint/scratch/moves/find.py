"""Hub states as graph states: T_pq = C_a^p C_b^q |0>, with C_a = prod turns by X_j Z(M_j) Z(N_j) (j = cells of spokes 0,2)
and C_b = prod turns by X_k Z(M'_k) Z(N^T_k) (k = cells of spokes 1,3). All eight words are mutually silent iff the two N's are transposes.
Adjacency: 0a-2a,0b-2b ; 1a-3a,1b-3b ; N between. Find N so that T_11 is perfect on every split of the four spokes."""
import itertools
from collections import Counter
def rank(rows):
    b=[]
    for v in rows:
        for x in b: v=min(v,v^x)
        if v:b.append(v)
    return len(b)
# cell order: 0a0b 1a1b 2a2b 3a3b = 0..7
S02=[0,1,4,5]; S13=[2,3,6,7]
def adj(N):
    G=[0]*8
    def e(i,j): G[i]|=1<<j; G[j]|=1<<i
    e(0,4);e(1,5);e(2,6);e(3,7)
    for i in range(4):
        for j in range(4):
            if N[i]>>j&1: e(S02[i],S13[j])
    return G
def cut(G,legs):
    A=[c for l in legs for c in(2*l,2*l+1)]; B=[c for c in range(8) if c not in A]
    return rank([sum(((G[a]>>b)&1)<<k for k,b in enumerate(B)) for a in A])
good=[]
for N in itertools.product(range(16),repeat=4):
    if rank(N)<4: continue
    G=adj(N)
    if all(cut(G,l)==4 for l in((0,1),(0,2),(0,3))) and all(cut(G,(l,))==2 for l in range(4)): good.append(N)
print("invertible N giving a perfect 4-line joint:",len(good),"fewest edges:",min(sum(bin(x).count("1") for x in N) for N in good))
N=min(good,key=lambda N:(sum(bin(x).count("1") for x in N),N)); print("chosen N rows (bits over 1a,1b,3a,3b):",N,[format(x,'04b')[::-1] for x in N]); print("adjacency masks:",adj(N))
