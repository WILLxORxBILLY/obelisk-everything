"""Wide-adversary trace and causal lift for the reachable-frame menu."""
from reachable import (Reach, Single, marker, clear_edges, batch, bill, rank, row,
    col, dot, kill, next_chart, old_tests, eye, plus, add_independent, walk)
from grid import inverse
from five import Short, Fused, name, fits, masks
from itertools import chain

def fast(m,step):
    return fits(m-2*step+int(step>0),m,step==0)

def price(k):
    out=bill(k)
    def count(m,l):
        # For delayed rounds the bit capacity decreases monotonically.
        a,c=1,l
        while a<c:
            i=(a+c)//2
            if fast(m,i):a=i+1
            else:c=i
        return a
    cuts=[count(m,l) for m,l in out['blocks']]
    out['five']=cuts
    out['observations']-=sum(cuts)
    out['small']-=2*sum(cuts)
    out['large']-=2*sum(cuts)
    return out

from interleave_game import Wide, lift_word, greedy, loop, padding

class ReachWide(Wide):
    entrance=None
    def block(self,m):
        U=self.start(m)
        self.edges(loop(U))
        A=W=V=active=clear=U
        last=None
        block=[]
        for step in range(batch(m)):
            self.check(W)
            y=self.fresh()
            short=fast(m,step)
            fork=(Fused if short else Single)(self.b,A,W,y,self.X)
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
            opening=step==0 and self.entrance is not None
            if not opening:self.X.append(y)
            if opening:
                j,test,f=self.entrance(U,y)
                p=tag=0
            elif test and short:
                j,p=test
                d=W[j]
                f=old_tests(d,V,active,self.X[:-1],y,self.b)[p]
                p=col(active,f)
                self.visit([y,self.b])
                t=col(self.I,f)
                j=next(i for r in chain([0],masks(len(V),3)) if (i:=(last or 0)^r)
                       and (last is None or not dot(last,i))
                       and dot(row(i,V),f) and not dot(row(i,V),t))
                d=row(j,V)
                for tag in range(1,16):
                    x,e=name(d,V,active,self.X[:-1],y,self.b,last,p,tag)
                    if rank(W+[e^y])==len(W) and not col([e],x) and not dot(e,t):break
                else:raise AssertionError('no marker')
                assert x==f
                self.edges([d,d^e,e])
            elif test:
                j,p=test
                self.visit([y,self.b])
                d=W[j]
                f,labels,e=marker(d,V,active,self.X[:-1],y,self.b,p,last)
                tag=next(i for i,z in enumerate(labels) if
                         rank(W+[z])==len(W) and not dot(z,col(self.I,f)))
                z=labels[tag]
                self.edges([d,d^z,z^e,e])
            else:
                self.visit([y,y^fork.a])
                def bad():
                    for j,p in fork.indices():
                        mode,d,g,f,H,L,R,edges=fork.test(j,p)
                        support=[d,g] if mode in ('cell','sum') else [d]
                        if not col(support,col(self.I,f)):return j,p,f,edges
                    raise AssertionError('all tests passed')
                j,p,f,edges=bad()
                self.edges(edges)
                tag=0
            self.retain(f)
            pivot=next(t for t in W if dot(t,f))
            clear=[t^(pivot if dot(t,f) else 0) for t in
                   add_independent([pivot],clear,m-1)]+[y^(pivot if dot(y,f) else 0)]
            V=kill(W,f)
            mask=col(V,col(self.I,self.errors[-1])) or 1
            last=mask
            active=kill(A+[y],f)
            W,A=next_chart(V,active,mask)
            self.check(W)
            block.append(dict(short=short,j=j,p=p,pre=bool(test),tag=tag,signal_mask=mask))
            if opening:block[-1]["entrance"]=True
        self.edges(clear_edges(clear,self.b))
        self.check()
        self.records.append(dict(m=m,rounds=block,rank_after=len(self.errors)))
        return block


def attack(k,policy=greedy,*,narrow_basis=None):
    w=ReachWide(k,policy)
    price_info=price(k)
    for m,_ in price_info['blocks']:w.block(m)
    for m in range(price_info['tail'],0,-1):w.tail(m,compact=True)
    D=plus(w.F,eye(w.n))
    w.visit(padding(w.X,w.b,D,2))
    rest=rank(plus(w.F,eye(w.n)))
    assert len(w.history)==price_info['observations'] and rest>=k+1
    assert w.I==inverse(w.F)
    if narrow_basis is not None:return lift_word(w,narrow_basis,Short)
    return dict(**price_info,records=w.records,retained=len(w.errors),restore_rank=rest,
                sample=2*(len(w.history)+rest))
