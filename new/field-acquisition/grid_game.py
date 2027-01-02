"""Adaptive witnesses for the compressed menu."""
from grid import (Grid, Compact, batch, bill, routes, rank, row, col, mul, dot, kill,
    next_chart, old_tests, old_route, basis, inverse, eye, plus, add_independent, total)
from interleave_game import Wide, lift_word, greedy, loop, padding

class GridWide(Wide):
    def block(self,m):
        U=self.start(m)
        self.edges(loop(U))
        A=W=V=active=U
        last=None
        block=[]
        for step in range(batch(m)):
            self.check(W)
            y=self.fresh()
            fork=Grid(self.b,A,W,y,self.X)
            # The right inverse coordinates are evaluated at the b boundary.
            test=None
            for j,d in enumerate(W):
                l=row(d,self.I)
                if l==d:continue
                for i,f in enumerate(old_tests(d,V,active,self.X,y,self.b)):
                    if not dot(l,f):
                        test=(j,i)
                        break
                if test:break
            self.X.append(y)
            if test:
                j,p=test
                self.visit([y,self.b])
                f,tag=old_route(W[j],V,active,self.X[:-1],y,self.b,p,last)
                self.edges([W[j]]*2+[tag[0]])
                choice=0
                T=[W[j],y]
                anchors=add_independent([W[j]],W,2)
            else:
                self.visit([y,y^fork.a])
                def bad():
                    for j,p in fork.indices():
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
                tag=None
                anchors=fork.anchors
                T=basis([fork.a,d^(self.b if j==fork.l else 0),g])+[y]
            self.frozen.append(f)
            self.errors.append(col(self.F,f)^f)
            edges,_,_=routes(self.b,W,T,f,row(self.b,self.F),anchors,tag)
            self.edges(edges)
            V=kill(W,f)
            mask=col(V,col(self.I,self.errors[-1])) or 1
            last=mask
            active=kill(A+[y],f)
            W,A=next_chart(V,active,mask)
            self.check(W)
            block.append(dict(j=j,p=p,pre=bool(test),choice=choice,signal_mask=mask))
        self.edges(active+[total(active[-2:])]+active[:-2][::-1])
        self.check()
        self.records.append(dict(m=m,rounds=block,rank_after=len(self.errors)))
        return block


def attack(k,policy=greedy,*,narrow_basis=None):
    w=GridWide(k,policy)
    price=bill(k)
    for m,_ in price['blocks']:w.block(m)
    for m in range(price['tail'],0,-1):w.tail(m)
    D=plus(w.F,eye(w.n))
    w.visit(padding(w.X,w.b,D,2))
    rest=rank(plus(w.F,eye(w.n)))
    assert len(w.history)==price['observations'] and rest>=k+1
    assert w.I==inverse(w.F)
    if narrow_basis is not None:return lift_word(w,narrow_basis,Compact)
    return dict(**price,records=w.records,retained=len(w.errors),restore_rank=rest,
                sample=2*(len(w.history)+rest))
