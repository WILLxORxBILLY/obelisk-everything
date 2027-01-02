"""One shared commitment at a full block entrance. See SHARED.md."""
from five import Short, target, unit_solve, plus, eye, row, col, dot, total, kill, walk
from reach_game import ReachWide, price as previous, greedy
from interleave_game import lift_word, padding
from grid import next_chart, rank, inverse, add_independent

def price(k):
    p=previous(k)
    savings=len(p['blocks'])
    p['observations']-=savings
    p['small']-=2*savings
    p['large']-=2*savings
    p['entrances']=savings
    p['five']=[n-1 for n in p['five']]
    return p

def test(b,U,X,y,j,prior):
    """The checksum reuses the first coordinate. j=m denotes checksum."""
    i=j%len(U)
    d=U[j] if j<len(U) else b^total(U)
    f=unit_solve([b]+U+[y]+add_independent([b]+U,X,len(X)-len(U)-1),
                 (2<<i) | (0 if prior else 2<<len(U)))
    R=U[(i+1)%len(U)]
    H=b^y
    assert dot(d,f) and not dot(R,f)
    return d,f,R,[H,d,d] if prior else [d,R,H^d^R]

class Shared(Short):
    def play(self,y,j,p,signal_mask,pre=False,tag=0,short=True,entrance=False):
        if not entrance:return super().play(y,j,p,signal_mask,pre,tag,short)
        b,U=self.b,self.A
        F=self.frames[-1]
        Q=row(y,plus(self.inverse,eye(self.n)))
        i=next(i for i,z in enumerate(self.K) if dot(y,z))
        w=unit_solve([b,y]+U,3|(4<<i))
        P=col(F,w)
        H=b^y
        self.move(P,H)
        # No branch or test index used above.
        d,f,R,edges=test(b,U,self.old,y,j,pre)
        if pre:
            N=target(F,b,self.old,y,d,f,H,0)
            z=col(F,f)^f
            v=col(plus(N,F),unit_solve([H,d],1))
            self.move(P^v,H)
            t=unit_solve([b,d],1)
            self.move(t,d)
            self.move(t^z,d)
        else:
            assert not dot(d,w) or dot(Q,f)
            N=target(F,b,self.old,y,d,f,H^d^R,R if dot(R,w) else 0)
            self.direct(edges,N)
        assert self.frames[-1]==N
        assert [row(b,M) for M in self.frames[-3:]]==walk(y,edges)
        self.last=signal_mask
        self.V=kill(U,f)
        self.active=kill(U+[y],f)
        self.W,self.A=next_chart(self.V,self.active,signal_mask)
        pivot=next(t for t in U if dot(t,f))
        self.clear=[t^(pivot if dot(t,f) else 0) for t in
                    add_independent([pivot],U,len(U)-1)]+[y^(pivot if dot(y,f) else 0)]
        self.old.append(y)
        return 'prior' if pre else 'direct'

class SharedWide(ReachWide):
    def entrance(self,U,y):
        self.visit([y])
        # For each index choose the lift whose inverse d-evaluation vanishes.
        for j in range(len(U)+1):
            for prior in (False,True):
                d,f,R,edges=test(self.b,U,self.X,y,j,prior)
                if not dot(d,col(self.I,f)):
                    # On the prior branch H fixes the inverse preimage.
                    self.X.append(y)
                    self.edges(edges)
                    return j,prior,f
        raise AssertionError('no collision')

def attack(k,policy=greedy,*,narrow_basis=None):
    w=SharedWide(k,policy)
    info=price(k)
    for m,_ in info['blocks']:w.block(m)
    for m in range(info['tail'],0,-1):w.tail(m,compact=True)
    w.visit(padding(w.X,w.b,plus(w.F,eye(w.n)),2))
    rest=rank(plus(w.F,eye(w.n)))
    assert len(w.history)==info['observations'] and rest>=k+1 and w.I==inverse(w.F)
    if narrow_basis is not None:return lift_word(w,narrow_basis,Shared)
    return dict(**info,records=w.records,retained=len(w.errors),restore_rank=rest)
