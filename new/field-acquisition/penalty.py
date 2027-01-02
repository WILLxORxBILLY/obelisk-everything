"""A menu with accumulating dimension cost. Row labels and columns are bit masks."""
from dimension import eye,rank,dot,row,col,split,solve,plus,outer,plan,inverse,mul,peel

def total(U):return row((1<<len(U))-1,U)

def schedule(b,U,y,branch):
    """Observation masks for a round. Only the final k+2 depend on the branch."""
    d=b^y
    u=total(U)
    edges=[v for v in U for _ in range(2)]+[d,d^u]
    if branch=='A':edges+=list(U)+[d,d]
    elif branch=='B':edges+=[d,U[0]^b]+list(U[1:])+[y]
    else:raise ValueError('A or B required')
    a=b
    out=[]
    for z in edges:
        assert z
        a^=z
        out.append(a)
    assert a==b and all(out)
    return out

def basis_ker(X,n):
    return split([col(X,e) for e in eye(n)])[1]

def witness(n,b,rounds,last,finish=None):
    """Pay one extra unit only in rounds in which storage does not cover the kernel."""
    if not rounds:raise ValueError("need at least one round")
    known=[b]
    frames=[eye(n)]
    reads=[]
    notes=[]
    def move(v,d,observe=True):
        assert dot(b,v)==observe
        F=plus(frames[-1],outer(v,d,n))
        assert rank(F)==n
        frames.append(F)
        if observe:reads.append(len(frames)-1)
    for i,(U,y,branch) in enumerate(rounds):
        k=len(U)
        X=[b]+list(U)
        if k!=len(rounds[0][0]) or k==0 or rank(X)!=k+1 or any(not 0<x<1<<n for x in X+[y]):
            raise ValueError("bad placement")
        if not i:known=X[:]
        if rank(known+X)!=len(known) or rank(known+[y])!=len(known)+1:
            raise ValueError("incorrect public span")
        start=len(reads)
        ker=basis_ker(known,n)
        Z=(ker+[0]*k)[:k]
        for u,z in zip(U,Z):
            v=solve([b,u],[1,0])
            move(v,u)
            move(v^z,u)
        # First use of the new question in a decision.
        known.append(y)
        repair=not any(dot(y,z) for z in Z)
        if repair:
            z=solve(known,[0]*(len(known)-1)+[1])
            move(z,U[0],False)
            Z[0]^=z
        q=col(Z,y)
        j=(q&-q).bit_length()-1
        g=solve(X+[y],[1,1]+[0]*(k-1)+[q&1])
        h=g^solve(X+[y],[0]+[int(a==j) for a in range(k)]+[0])
        d=b^y
        move(h,d)
        move(g,d^total(U))
        # First use of A/B.
        if branch=='A':
            for z,u in zip(Z,U):move(g^z,u)
            v=solve([b,y],[1,1])
            move(v,d)
            move(v^g^h,d)
        elif branch=='B':
            move(h^Z[0],d)
            for a,(z,u) in enumerate(zip(Z,U)):move(g^z,u^(b if a==0 else 0))
            move(g^Z[0],y)
        else:raise ValueError('bad branch')
        assert frames[-1]==eye(n)
        assert [row(b,frames[s]) for s in reads[start:]]==schedule(b,U,y,branch)
        notes.append(dict(U=U,y=y,choice=branch,storage=Z,q=q,repair=repair,h=h,g=g))
    if last==b or last==0 or rank(known+[last])!=len(known):raise ValueError('invalid final label')
    if finish is None:finish=[last]
    dirs=[b]+list(finish)+[b]
    if any(d<1 or rank(known+[d])>len(known) for d in dirs):raise ValueError('bad padding')
    v=solve(dirs,[1]*len(dirs))
    assert v is not None
    for x,y in zip(dirs,dirs[1:]):
        assert x!=y
        move(v,x^y)
    reads_before_return=reads[:-1]
    out=plan(n,b,frames,list(range(len(frames))),reads_before_return)
    out.update(rounds=notes)
    return out

def add_independent(rows,candidates,count):
    base=list(rows)
    out=[]
    for a in candidates:
        if len(out)==count:break
        if rank(base+[a])>len(base):out.append(a);base.append(a)
    assert len(out)==count
    return out

def price(k,t,n):
    if not (1<=t<=k and n>=k+1+t):raise ValueError("require 1<=t<=k and n>=rank")
    return 2*(t*(3*k+4)+2+min(t,max(0,n-2*k-1)))

def target(n,X,D,b):
    """Choose y with yD zero if possible, else yD=b. X is the public basis."""
    columns=[col(D,e) for e in eye(n)]
    for v in [0,b]:
        mask=solve(columns,[dot(v,e) for e in eye(n)])
        if mask is None:continue
        for w in [0]+basis_ker(columns,n):
            y=mask^w
            if rank(X+[y])>len(X):return y,v
    raise AssertionError("no legal challenge")

def padding(X,b,M,length):
    # Prefer directions independent even modulo b and the displacement.
    dim=1+length%2
    dirs=[]
    base=list(M)+[b]
    for x in X:
        if rank(base+dirs+[x])>rank(base)+len(dirs):
            dirs.append(x)
            if len(dirs)==dim:break
    dirs+=add_independent([b]+dirs,X,dim-len(dirs))
    e=dirs[0]
    labels=[] if dim==1 else [b^e,b^dirs[1],b]
    return (labels+[b^e,b]*((length-len(labels))//2))[:-1]

def adversary(n,b,first,t,controller):
    """Black-box endpoint oracle. query(history) returns a deterministic clean frame.
    History lists actual observations plus labels disclosed for the current move.
    """
    k=len(first)
    r=k+1+t
    assert 1<=t<=k and n>=r and rank([b]+list(first))==k+1
    count=min(t,max(0,n-2*k-1))
    if not count:raise ValueError("compulsory changes alone meet the bound")
    X=[b]+list(first)
    T=[]
    F=old=eye(n)
    paid=0
    history=[]
    records=[]
    def play(M,E,cost,H,labels,news):
        H=list(H)
        for i,a in enumerate(labels):
            H.append((a,tuple(news) if not i else ()))
            J=tuple(controller(tuple(H)))
            assert rank(J)==n and row(b,J)==a
            cost+=rank(plus(E,J))
            M,_=peel(M,mul(mul(M,inverse(E)),J),b)
            E=J
            assert len(H)+rank(plus(E,M))<=cost
        return M,E,cost,H
    for i in range(count):
        # Restrict future differences to annihilate every retained input.
        compatible=[row(j,X) for j in basis_ker([col(X,v) for v in T],len(X))]
        U=add_independent([b],compatible,k) if i else list(first)
        F,old,paid,history=play(F,old,paid,history,[a for u in U for a in (b^u,b)],U)
        D=plus(F,eye(n))
        y,bias=target(n,X,D,b)
        assert not bias or i==count-1
        # A frozen input may be replaced by any lift of its public values.
        f=solve(X+[y],[0]*len(X)+[1])
        T=[v^(f if dot(v,y) else 0) for v in T]
        X.append(y)
        F,old,paid,history=play(F,old,paid,history,[y,b^total(U)],[y])
        outcomes={}
        for branch in ('A','B'):
            suffix=schedule(b,U,y,branch)[2*k+2:]
            G,J,c,H=play(F,old,paid,history,suffix,suffix)
            Z=plus(G,eye(n))
            # With zero bias one branch must separate some vector in ker b.
            test=row(y,Z)
            outcomes[branch]=[test,G,J,c,H]
        choice='A' if bias else next(a for a in ('A','B') if outcomes[a][0] not in (0,b))
        test,F,old,paid,history=outcomes[choice]
        assert test and row(y,D)==bias
        T.append(solve([test],[1]) if bias else solve([b,test],[0,1]))
        assert rank([col(plus(F,eye(n)),v) for v in T])==len(T)
        records.append(dict(U=U,y=y,bias=bias,choice=choice,tests=[outcomes[a][0] for a in 'AB'],
                            frozen=T[:],images=[col(plus(F,eye(n)),v) for v in T]))
    finish=padding(X,b,plus(F,eye(n)),(t-count)*(3*k+4)+2)
    F,old,paid,history=play(F,old,paid,history,finish,finish[:2])
    final=rank(plus(F,eye(n)))
    raw=paid+rank(plus(old,eye(n)))
    assert final>=1+count and raw>=len(history)+final
    return dict(rounds=records,finish=finish,normalized=2*(len(history)+final),original=2*raw,
                observations=len(history),rank=r,n=n)

def paired(k=1):
    """Minimal explicit one-round menu in residual.solve_menu convention."""
    U=[2<<i for i in range(k)]
    W=[[1]+schedule(1,U,2<<k,choice)+[last] for choice in "AB" for last in range(2,4<<k)]
    releases=[0]*(2*k)+[2*k]*2+[2*k+2]*(k+2)+[3*k+4]
    return W,releases


if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('k',type=int)
    parser.add_argument('rounds',type=int)
    parser.add_argument('width',type=int,nargs='?')
    args=parser.parse_args()
    k,t=args.k,args.rounds
    widths=[args.width] if args.width is not None else range(k+t+1,2*k+t+3)
    for n in widths:
        print(n,price(k,t,n))
