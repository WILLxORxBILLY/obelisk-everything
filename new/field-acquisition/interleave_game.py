"""Construct the public adversary and lift the same template to a narrow placement."""
from interleave import (eye,row,col,plus,outer,solve,mul,dot,rank,total,split,basis_ker,
    add_independent,kill,walk,marker,signal,repair_edges,Fork,Small,loop,bill,basis,batch)
from penalty import schedule,padding
from dimension import inverse,peel

def greedy(F,I,a,b,events):
    d=a^row(b,F)
    return solve([b,row(d,I)],[1,0])

class Wide:
    """Controller receives F, its inverse, due label, b and public (read,batch) list.
    Returns one legal direction. Arbitrary moves reduce to this interface by peeling.
    """
    def __init__(self,k,policy):
        self.n=4*k+1
        self.b=1
        self.X=[1]
        self.F=self.I=eye(self.n)
        self.frozen=[]
        self.errors=[]
        self.history=[]
        self.policy=policy
        self.records=[]
    def visit(self,labels):
        if not labels:return
        for i,a in enumerate(labels):
            self.history.append((a,tuple(labels) if i==0 else ()))
            v=self.policy(self.F,self.I,a,self.b,self.history)
            d=a^row(self.b,self.F)
            u=row(d,self.I)
            assert d and a and dot(self.b,v) and not dot(u,v)
            self.F=plus(self.F,outer(v,d,self.n))
            self.I=plus(self.I,outer(col(self.I,v),u,self.n))
    def edges(self,edges):
        self.visit(walk(row(self.b,self.F),edges))
    def check(self,W=()):
        assert row(self.b,self.F)==self.b
        assert all(col(self.F,f)^f==e for f,e in zip(self.frozen,self.errors))
        assert rank(self.errors)==len(self.frozen)
        assert all(not col(W,f) for f in self.frozen)
        assert all(not col(W,col(self.I,e)) for e in self.errors)
    def retain(self,f):
        self.frozen.append(f)
        self.errors.append(col(self.F,f)^f)
        self.check()
    def start(self,m):
        X=self.X
        kill_list=self.frozen+[col(self.I,e) for e in self.errors]
        C=[row(v,X) for v in basis_ker([col(X,f) for f in kill_list],len(X))]
        if len(X)==1:
            U=list(eye(m+1)[1:])
            X.extend(U)
        else:U=add_independent([self.b],C,m)
        self.check(U)
        return U
    def fresh(self):
        X=self.X
        D=plus(self.F,eye(self.n))
        y=add_independent(X,basis_ker([col(D,e) for e in eye(self.n)],self.n),1)[0]
        assert row(y,D)==0
        h=solve(X+[y],[0]*len(X)+[1])
        self.frozen=[f^(h if dot(y,f) else 0) for f in self.frozen]
        self.check([y])
        return y
    def block(self,m):
        U=self.start(m)
        self.edges(loop(U))
        A=W=U
        block=[]
        for step in range(batch(m)):
            self.check(W)
            y=self.fresh()
            fork=Fork(self.b,A,W,y,self.X)
            # The right inverse coordinates are evaluated at the b boundary.
            test=None
            for j,d in enumerate(W):
                l=row(d,self.I)
                if l==d:continue
                for i in range(m):
                    f=fork.lift((1<<j)^(0 if i==j else 1<<i),0)
                    if not dot(l,f):
                        test=(j,i)
                        break
                if test:break
            self.X.append(y)
            if test:
                j,p=test
                self.visit([y,self.b])
                tests,tags=fork.pre(j)
                f,tag=tests[p],tags[p]
                self.edges([W[j]]*14+[tag]*2)
                choice=0
                T=[W[j],y]
                anchors=add_independent([W[j]],W,2)
            else:
                self.visit([y,y^fork.a])
                def bad():
                    for j in [-1]+list(range(fork.l+1)):
                        for p in ([1] if j<0 else [0,1]):
                            D,X=fork.pair(j,p)
                            P=mul(D,self.I)
                            if rank([col(P,x) for x in X])<2:
                                return j,p,D,X
                    raise AssertionError("all branches passed")
                j,p,(d,g),X=bad()
                self.edges(fork.edges(j,p))
                choice=next(i for i,x in enumerate(X)
                    if rank(self.errors+[x^col(self.F,x)])>len(self.errors))
                f=X[choice]
                tag=marker(W,X)[choice]
                anchors=fork.anchors
                T=basis([fork.a,d^(self.b if j==fork.l else 0),g])+[y]
            self.retain(f)
            edges,_,_=repair_edges(self.b,W,f,T,anchors,tag)
            self.edges(edges)
            V=kill(W,f)
            mask=col(V,col(self.I,self.errors[-1])) or 1
            label=row(signal(len(V),mask),V)
            self.edges([label,label])
            W=[row(i,V) for i in basis_ker([mask],len(V))]
            A=W+add_independent(W,kill(A+[y],f),m-len(W))
            self.check(W)
            block.append(dict(j=j,p=p,pre=bool(test),choice=choice,signal_mask=mask))
        self.edges([d for d in A+A[::-1] for _ in range(2)])
        self.check()
        self.records.append(dict(m=m,rounds=block,rank_after=len(self.errors)))
        return block

    def tail(self,m,compact=False):
        U=self.start(m)
        self.edges(loop(U) if compact else [d for d in U for _ in range(2)])
        y=self.fresh()
        self.X.append(y)
        common=schedule(self.b,U,y,'A')[2*m:2*m+2]
        self.visit(common)
        # Try A on a private history copy, then B if the test vanishes.
        start=(self.F,self.I,self.history[:])
        for case in 'AB':
            self.F,self.I,H=start
            self.history=H[:]
            self.visit(schedule(self.b,U,y,case)[2*m+2:])
            test=row(y,self.F)^y
            if test not in (0,self.b):break
        f=solve([self.b,test],[0,1])
        assert f is not None
        self.retain(f)
        self.records.append(dict(m=m,choice=case,rank_after=len(self.errors),**({"compact":True} if compact else {})))

def attack(k,policy=greedy,*,narrow_basis=None):
    w=Wide(k,policy)
    price=bill(k)
    for m,_ in price['blocks']:w.block(m)
    for m in range(price['tail'],0,-1):w.tail(m)
    D=plus(w.F,eye(w.n))
    w.visit(padding(w.X,w.b,D,2))
    rest=rank(plus(w.F,eye(w.n)))
    assert len(w.history)==price['observations'] and rest>=k+1
    assert w.I==inverse(w.F)
    if narrow_basis is not None:return lift_word(w,narrow_basis)
    return dict(**price,records=w.records,retained=len(w.errors),restore_rank=rest,
                sample=2*(len(w.history)+rest))

def lift_word(w,B,block_controller=Small):
    """An independent placement of the entire same public transcript."""
    n=len(B)
    assert n==len(w.X) and rank(B)==n
    b=B[0]
    full=w.X+add_independent(w.X,eye(w.n),w.n-n)
    J=inverse(full)
    def lift(x):
        c=row(x,J)
        assert c<1<<n
        return row(c,B)
    labels=[lift(x) for x,_ in w.history]
    off=0
    known=[b]+B[1:1+w.records[0]['m']]
    blocks=[]
    masks=[b]
    for record in w.records:
        m=record['m']
        if 'rounds' in record:
            U=[x^y for x,y in zip([b]+labels[off:off+m-1],labels[off:off+m])]
            s=block_controller(b,known,U,n)
            for decision in record['rounds']:
                y=B[len(known)]
                s.play(y,**decision)
                known.append(y)
            s.finish()
        else:
            if record.get('compact'):
                U=[x^y for x,y in zip([b]+labels[off:off+m-1],labels[off:off+m])]
                s=Small(b,known,U,n)
            else:
                U=[b^labels[off+2*i] for i in range(m)]
                s=Small(b,known,U,n)
                s.frames=[eye(n)]
                s.inverse=eye(n)
                s.ops=[]
                for u,z in zip(U,s.K):
                    v=solve([b,u],[1,0])
                    s.move(v,u)
                    s.move(v^z,u)
            Z=s.K
            y=B[len(known)]
            known.append(y)
            q=col(Z,y)
            j=(q&-q).bit_length()-1
            g=solve([b]+U+[y],[1,1]+[0]*(m-1)+[q&1])
            h=g^solve([b]+U+[y],[0]+[int(a==j) for a in range(m)]+[0])
            d=b^y
            s.move(h,d)
            s.move(g,d^total(U))
            if record['choice']=='A':
                for z,u in zip(Z,U):s.move(g^z,u)
                v=solve([b,y],[1,1])
                s.move(v,d)
                s.move(v^g^h,d)
            else:
                s.move(h^Z[0],d)
                for a,(z,u) in enumerate(zip(Z,U)):s.move(g^z,u^(b if a==0 else 0))
                s.move(g^Z[0],y)
        assert s.frames[-1]==eye(n)
        blocks+=s.ops
        off+=len(s.ops)
        masks.extend(row(b,F) for F in s.frames[1:])
        assert masks[1:]==labels[:off]
    assert off+1==len(labels)
    s.closed([b^labels[-1]]*2)
    blocks+=s.ops[-2:]
    masks.extend([labels[-1],b])
    return dict(n=n,sensor=b,masks=masks,blocks=blocks,reads=list(range(1,len(labels)+1)),
                requests=labels,turns=2*len(blocks))

if __name__=='__main__':
    import sys,json
    print(json.dumps(attack(int(sys.argv[1])),indent=2))
