"""Reconstruct an exact witness. Only integer and rational arithmetic."""
from pathlib import Path
from bloch import s, Q, k, sig, term, add, neg

def partial(H):
    return sum((H[i:i+4,i:i+4] for i in range(0,H.rows,4)),s.zeros(4))

def extend(x):
    return k(s.eye(3),x)

def symmetric(params):
    it=iter(params)
    u=s.zeros(12)
    for i in range(12):
        for j in range(i,12):
            u[i,j]=u[j,i]=next(it)
    return u

def witness(path):
    params=[Q(int(x),10**14) for x in Path(path).read_text().split()]
    assert len(params)==300
    a=s.Matrix(12,12,params[:144])
    v=s.eye(12).col_join(a)
    w=(-a.T).col_join(s.eye(12))
    assert v.T*w==s.zeros(12)
    mat=3*s.eye(16)
    for i in range(0,12,4):
        for j in range(0,12,4):
            block=a[i:i+4,j:j+4]
            mat+=k(block,block)
    Z=mat.inv()
    def solve(t,Y,C,P):
        R=(C*(P/2-partial(t*Y*t.T)).reshape(16,1)).reshape(4,4)
        H=t*(Y+extend(R))*t.T
        assert H==H.T and 2*partial(H)==P
        return H
    H=solve(v,symmetric(params[144:222]),Z,sig[(1,1),0])
    G=solve(w,symmetric(params[222:]),Z.T,sig[(1,1),1])
    # v^T w = 0 makes ranges orthogonal. Positivity follows from M below.
    M=H+G
    assert H.trace()==G.trace()==Q(1,2)
    avg=s.zeros(24)
    X=s.Matrix([[0,1],[1,0]])
    for a,b in [(0,0),(0,1),(1,0),(1,1)]:
        perm=list(range(6))
        for i,bit in enumerate([a,b]):
            if bit: perm[i],perm[i+3]=perm[i+3],perm[i]
        T=k(s.eye(6)[perm,:],k(X**a,X**b))
        assert 2*partial(T*H*T.T)==sig[((-1)**a,(-1)**b),0]
        assert 2*partial(T*G*T.T)==sig[((-1)**a,(-1)**b),1]
        avg+=T*M*T.T/4
    return M,avg

def count(A,x):
    # Inertia via signs of the leading principal determinants.
    a=[r[:] for r in A]
    n=len(a)
    for i in range(n): a[i][i]-=x
    prev=1
    hits=0
    for j in range(n):
        p=a[j][j]
        if not p: return None
        hits+=int(prev*p<0)
        for i in range(j+1,n):
            for l in range(i,n):
                val,rem=divmod(p*a[i][l]-a[j][l]*a[j][i],prev)
                assert not rem
                a[i][l]=val
        prev=p
    return hits

def bounds(M):
    n=M.rows
    scale=10**18
    A=[[int(s.floor(x*scale)) for x in r] for r in M.tolist()]
    # The symmetric rounding error in operator norm is at most n/scale.
    assert count(A,n+1)==0 and count(A,scale-n)==n
    out=[]
    def isolate(l,r,lo,hi):
        if lo==hi:return
        if r-l<=4:
            out.extend([(Q(l-n,scale),Q(r+n,scale))]*(hi-lo))
            return
        m=(l+r)//2
        c=count(A,m)
        if c is None:
            m+=1
            c=count(A,m)
        assert c is not None and lo<=c<=hi
        isolate(l,m,lo,c)
        isolate(m,r,c,hi)
    isolate(n+1,scale-n,0,n)
    assert len(out)==n and out[0][0]>0
    print('positive spectrum',len(out),'minimum at least',int(out[0][0]*scale),'/ 10^18')
    return add(*(term(l,h) for l,h in out))

if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    M,A=witness(Path(__file__).with_name('graph-vector.txt'))
    print('orthogonal graph subspaces, exact decoded states, all signs')
    cost=add((1,1),neg(bounds(M)),bounds(A))
    print('witness bits in',s.floor(cost[0]*10**12),s.ceiling(cost[1]*10**12),'/ 10^12')
    assert cost[1]<Q(127062,100000)
