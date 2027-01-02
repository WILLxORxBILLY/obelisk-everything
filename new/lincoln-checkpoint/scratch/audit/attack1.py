# Auditor's own code. Items are signed integer matrices, not the bit words of the files under test.
# X = is, Z = isn't, XZ = both. Any trace is the matrix product; "right angle" is trace(P T) = 0.
import itertools, numpy as np, sympy as sp, random
I2=np.eye(2,dtype=int); X=np.array([[0,1],[1,0]]); Z=np.array([[1,0],[0,-1]])
def word(a,b,n):            # X^a Z^b on n pairs, real integer matrix
    M=np.eye(1,dtype=int)
    for k in range(n):
        m=I2
        if a>>k&1: m=m@X
        if b>>k&1: m=m@Z
        M=np.kron(M,m)
    return M
def B(u,v): return (bin(u[0]&v[1]).count('1')+bin(u[1]&v[0]).count('1'))&1
def add(u,v): return (u[0]^v[0],u[1]^v[1])
def null(rows,n):
    if not rows: return n
    return n-np.linalg.matrix_rank(np.array(rows,dtype=float))
class Item:
    def __init__(s,m,sg,h,n): s.m=m; s.s=sg; s.h=h; s.M=sg*word(m[0],m[1],n)
def tr(a,b): return int(np.trace(a@b))
# ---- the lift as linear conditions on w(i,j): polarised over all wholes.
# "for all lists P,Q" <=> for all i,k in P-role, j in Q-role: w(i,j)t(k,i,j)+w(k,j)t(i,k,j)=0, w(i,j)t(i,i,j)=0 (and same for Q)
def lift_rows(items,form=tr):
    N=len(items); ix=lambda i,j:i*N+j; R=[]
    t=lambda k,i,j: form(items[k].M, items[i].M@items[j].M)
    T=np.array([[[t(k,i,j) for j in range(N)] for i in range(N)] for k in range(N)])
    for j in range(N):
        for i in range(N):
            for k in range(i,N):
                r=np.zeros(N*N,int); r[ix(i,j)]+=T[k,i,j]; r[ix(k,j)]+=T[i,k,j]*(k!=i)
                if r.any(): R.append(r)
                r=np.zeros(N*N,int); r[ix(j,i)]+=T[k,j,i]; r[ix(j,k)]+=T[i,j,k]*(k!=i)
                if r.any(): R.append(r)
    return R
def forced_zero(R,N2):      # weights are >= 0: a one-signed row forces its entries to 0; iterate
    zero=set(); ch=True
    while ch:
        ch=False
        for r in R:
            nz=[i for i in np.nonzero(r)[0] if i not in zero]
            if nz and (all(r[i]>0 for i in nz) or all(r[i]<0 for i in nz)): zero|=set(nz); ch=True
    return zero
def solve(items,form=tr,extra=()):
    R=lift_rows(items,form)+list(extra); N2=len(items)**2; z=forced_zero(R,N2)
    keep=[i for i in range(N2) if i not in z]
    A=[r[keep] for r in R if r[keep].any()]
    return z,keep,A
def basis(A,n):
    return sp.Matrix(np.array(A)).nullspace() if A else [sp.eye(n).col(i) for i in range(n)]
IS,ISNT,BOTH,NOT=(1,0),(0,1),(1,1),(0,0)
def report(name,items):
    z,keep,A=solve(items); N=len(items); f=null(A,len(keep)); other={i*N+j for i in range(N) for j in range(N) if B(items[i].m,items[j].m)}
    # are all positive pairs tied to one value?
    pos=[p for p in keep if p in other]; same=all(any(True for _ in [0]) for _ in pos)
    bs=basis(A,len(keep)); tied=all(len({v[keep.index(p)] for p in pos})<=1 for v in bs) and not (other-set(keep) and pos)
    print(f'{name}: unknowns {N*N}, forced zero {len(z)}, free weights {f}, positive pairs all one weight: {tied}, silent pairs left free: {len([p for p in keep if p not in other])}')
    return z,keep,A
print('--- C4 with my own matrices: items with signs and histories, w unknown on every ordered pair')
one=[Item(m,s,h,1) for m in (IS,ISNT,BOTH) for s in (1,-1) for h in (0,1)]
report('one pair, 3 meanings x 2 signs x 2 histories',one)
report('one pair, plus items that mean nothing',one+[Item(NOT,1,0,1),Item(NOT,-1,1,1)])
report("the project's minimal start {is, isn't} only",[Item(IS,1,0,1),Item(ISNT,1,0,1)])
report("minimal start with histories",[Item(IS,1,0,1),Item(IS,1,1,1),Item(ISNT,1,0,1)])
print('--- random wholes cross-check of the polarised system (one pair): law all-ones on positive pairs')
rnd=random.Random(1); bad=0
def tot(L): return sum((i.M for i in L),np.zeros_like(L[0].M))
def left(L,K,w): return sum((w(i,j)*(i.M@j.M) for i in L for j in K),np.zeros_like(L[0].M))
for _ in range(400):
    P=rnd.choices(one,k=rnd.randint(1,5)); Q=rnd.choices(one,k=rnd.randint(1,5)); T=left(P,Q,lambda i,j:B(i.m,j.m)); bad+= tr(tot(P),T)!=0 or tr(tot(Q),T)!=0
print('  violations of the lift by "every positive":',bad,'of 400')
print('--- sign conventions: every crossing sign with the same comparison, every diagonal size form (one pair)')
M3=[IS,ISNT,BOTH]; third=lambda a,b:next(m for m in M3 if m not in(a,b))
from collections import Counter
tab=Counter(); good=[]
for e in itertools.product((1,-1),repeat=3):
    eps={}
    for (a,b),s in zip(((IS,ISNT),(ISNT,BOTH),(BOTH,IS)),e): eps[(a,b)]=s; eps[(b,a)]=-s
    for form in itertools.product((1,-1),repeat=3):
        F=dict(zip(M3,form)); P=list(itertools.permutations(M3,2)); R=[]
        for i,j in P:
            k=third(i,j)
            r=[0]*6; r[P.index((i,j))]+=eps[(i,j)]*F[k]; r[P.index((k,j))]+=eps[(k,j)]*F[i]; R.append(r)
            r=[0]*6; r[P.index((i,j))]+=eps[(i,j)]*F[k]; r[P.index((i,k))]+=eps[(i,k)]*F[j]; R.append(r)
        z=forced_zero(np.array(R),6); alive=6-len(z)
        tab[(alive)]+=1
        if alive==6: good.append((e,form))
print('  of 64 (crossing sign, size form) choices: number where all six positive pairs survive:',tab[6],'| where the lift kills some or all positive pairs:',{k:v for k,v in tab.items() if k!=6})
print('  surviving size forms:',Counter(f for _,f in good))
print('  dihedral sign of the files (is*isnt=+both, both*is=-isnt.. ) survives with forms:',[f for e,f in good if e==(1,1,-1) or e==(1,-1,-1)] )
