# tracker #226 proof review scratch: independent exact closing-space solver (reviewer's own code).
from fractions import Fraction as F
import itertools, sys

def places(n): return [(i,j) for i in range(n) for j in range(i+1)]
def moves(n):
    P=set(places(n)); out=[]
    for (i,j) in places(n):
        for (a,b) in [(i+1,j),(i-1,j),(i,j+1),(i,j-1)]:
            if (a,b) in P: out.append(((i,j),(a,b)))
    return out

def rref_rank_null(rows, ncols):
    # rows: list of dict col->Fraction ; return rank and nullspace basis
    A=[ [r.get(c,F(0)) for c in range(ncols)] for r in rows]
    piv=[]; r=0
    for c in range(ncols):
        p=None
        for k in range(r,len(A)):
            if A[k][c]!=0: p=k;break
        if p is None: continue
        A[r],A[p]=A[p],A[r]
        inv=1/A[r][c]; A[r]=[x*inv for x in A[r]]
        for k in range(len(A)):
            if k!=r and A[k][c]!=0:
                f=A[k][c]; A[k]=[x-f*y for x,y in zip(A[k],A[r])]
        piv.append(c); r+=1
        if r==len(A): break
    free=[c for c in range(ncols) if c not in piv]
    basis=[]
    for fc in free:
        v=[F(0)]*ncols; v[fc]=F(1)
        for k,pc in enumerate(piv): v[pc]=-A[k][fc]
        basis.append(v)
    return len(piv), basis

def reading(name,n,w=F(1,2)):
    # returns Lambda as dict place-> vector length n
    L={}
    for (i,j) in places(n):
        v=[F(0)]*n
        if name=='T':
            v[i]+=w; v[j]+=1-w
        elif name=='S':
            for k in range(j,i+1): v[k]+=1
        elif name=='ac': v[j]+=1
        elif name=='dn': v[i]+=1
        L[(i,j)]=v
    return L

def closing_space(name,n,w=F(1,2),removal=False):
    pl=places(n); mv=moves(n)
    idx={}
    for m in mv: idx[('r',m)]=len(idx)
    if removal:
        for x in pl: idx[('k',x)]=len(idx)
    nm=len(idx)
    for a in range(n):
        for b in range(n): idx[('M',a,b)]=len(idx)
    Lam=reading(name,n,w)
    # condition: for each place x and each band a: (Lam Q)_{a,x} = sum_b M_{ab} Lam_{b,x}
    # (Q e)(y) = sum_{x'} r(x'->y)e(x') - sum r(y->.)e(y) - k(y) e(y); column x of Q: Q_{y,x}= r(x->y) for y!=x; Q_{xx}= -sum r(x->.)-k(x)
    rows=[]
    for x in pl:
        for a in range(n):
            row={}
            for (s,t) in mv:
                if s==x:
                    c=idx[('r',(s,t))]
                    row[c]=row.get(c,F(0))+Lam[t][a]-Lam[x][a]
            if removal:
                c=idx[('k',x)]; row[c]=row.get(c,F(0))-Lam[x][a]
            for b in range(n):
                if Lam[x][b]!=0:
                    c=idx[('M',a,b)]; row[c]=row.get(c,F(0))-Lam[x][b]
            rows.append(row)
    rk,basis=rref_rank_null(rows,len(idx))
    # project to medium coords
    proj=[[v[c] for c in range(nm)] for v in basis]
    r2,_=rref_rank_null([{c:v[c] for c in range(nm) if v[c]!=0} for v in proj], nm)
    return r2, proj, idx

if __name__=='__main__':
    for w in [F(1,2),F(1,3),F(2,7)]:
        print('w',w,'T removal dims', [closing_space('T',n,w,True)[0] for n in range(2,8)])
