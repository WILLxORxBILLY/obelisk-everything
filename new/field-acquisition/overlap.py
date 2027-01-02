"""Legal extremal histories for the two-commitment chart.
A script for one path can always be extended to a deterministic public policy.
"""
from late import *
from shared import test
from five import Fused
from grid import next_chart
from check_order import verify
from copy import deepcopy
import json

class Path:
    def __init__(self,n):
        self.b=1
        self.n=n
        self.F=self.I=eye(n)
        self.ops=[]
        self.labels=[self.b]
        self.E=[]
        self.X=[]
    def move(self,v,d):
        u=row(d,self.I)
        assert d and dot(self.b,v) and not dot(u,v)
        self.ops.append([(u,v)])
        self.I=change(self.I,col(self.I,v),u)
        self.F=change(self.F,v,d)
        self.labels.append(row(self.b,self.F))
        assert self.labels[-1]==self.labels[-2]^d and self.labels[-1]
    def loop(self,D):
        M=self.F
        v=col(M,unit_solve([self.b]+D,1))
        for d in D+[total(D)]:self.move(v,d)
        assert self.F==M
    def clear(self,D):
        M=self.F
        v=col(M,unit_solve([self.b]+D,1))
        for i,d in enumerate(D):
            self.move(v,d)
            if i==0:
                t=unit_solve([self.b,row(self.b,self.I)],1)
                self.move(t,self.b)
                self.move(t,self.b)
        self.move(v,total(D))
        assert self.F==M
    def retain(self,f,t,expected,W):
        assert self.F==expected and self.I==inverse(expected)
        self.E.append(col(self.F,f)^f)
        self.X.append(f)
        assert len(self.E)==rank(self.E)==rank(plus(self.F,eye(self.n)))
        assert all(col(self.F,x)^x==e for x,e in zip(self.X,self.E))
        assert all(not col(W,e) and not col(W,x) and not col(W,col(self.I,e))
                   for x,e in zip(self.X,self.E))
        assert all(row(u,self.I)==u for u in W)
    def finish(self):
        # Exact rank-one corrections, all unsensed, only for trace verification.
        I=eye(self.n)
        pending=[]
        while self.F!=I:
            Z=plus(self.F,I)
            d=next(t for t in Z if t)
            # Pick an input where d and dF^-1 agree and both hit.
            x=unit_solve([d,row(d,self.I)],3)
            v=col(Z,x)
            u=row(d,self.I)
            assert not dot(u,v) and not dot(self.b,v)
            pending.append((u,v))
            self.F=change(self.F,v,d)
            self.I=change(self.I,col(self.I,v),u)
        assert len(pending)==len(self.E)
        self.ops[-1].extend(pending)
        z=dict(n=self.n,sensor=self.b,masks=self.labels,blocks=self.ops,
               turns=2*sum(map(len,self.ops)))
        verify(z)
        return z

def unique(c,lifts,I):
    got=[]
    for spec in c.tests(lifts):
        d,R,f,edges=c.branch(spec)
        if not col([d,R],col(I,f)):got.append(spec[:3])
    return got

def collide(p,c,lifts,W,V,mode,i=0,j=0,full=True):
    # Moves are fixed before testing for the unique collision.
    b,y,a,M=p.b,c.y,c.a,p.F
    assert row(y,M)==y
    L,J=c.L,c.J
    rows=[b,y,a]+lifts
    bits=3 if mode=='zero' else 3+(8<<i)+(8<<(L+j))
    w=unit_solve(rows,bits)
    if mode=='zero':
        t=unit_solve(rows,2+(8<<L))
    else:
        # Let t use an unexposed direction of the overlap if available.
        rest=[x for x in V+W if rank(rows+[x])>len(rows)]
        assert rest
        t=unit_solve(rows+[rest[0]],2+(1<<len(rows)))
    P,T=col(M,w),col(M,t)
    p.move(P,b^y)
    p.move(P^T,a)
    spec=next(s for s in c.tests(lifts) if s[0]==mode and s[1:3]==(i,j))
    if full:assert unique(c,lifts,p.I)==[spec[:3]]
    d,R,f,edges=c.branch(spec)
    assert not col([d,R],col(p.I,f))
    pair=unit_solve([b,row(d,p.I)],1) if mode=="zero" else P^T
    for e in edges[:2]:p.move(pair,e)
    p.move(P,edges[2])
    h=a if mode=='zero' else a^R
    assert dot(h,f) and not dot(h,t)
    W1=kill(kill(W,f),t)
    assert len(W1)==len(W)-2
    p.retain(f,t,change(M,T,h),W1)
    return spec,f,t,W1

def sample_chart(b,old,A,S,y,W,inside,internal):
    V=intersect(S,W)
    a=V[0] if inside else next(x for x in W if rank(S+[x])>len(S))
    for seed in range(400):
        c=Chart(b,old,A,S,y,a,internal,seed)
        g=c.lifts(V if internal else W)
        if g:return c,g,V
    raise AssertionError('chart')

def opening(k,l):
    # Follow the old Shared block with a narrow realization of full rank.
    U=list(eye(k+1)[1:])
    old=[1]+U
    p=Path(4*k+1)
    p.loop(U)
    s=Late(1,old,U,2*k+1)
    W=A=U
    for step in range(l):
        y=1<<len(old)
        if step==0:
            d,f,R,edges=test(1,U,old,y,0,False)
            w=unit_solve([1,y]+U,7)
            t=unit_solve([1,y]+U,2+(4<<2))
            for v,e in zip([w,w^t,w,w],[1^y]+edges):p.move(v,e)
            W1=kill(kill(W,f),t)
            p.retain(f,t,change(eye(p.n),t,d),W1)
            target=U[2]
            args=dict(j=0,p=0,entrance=True)
        else:
            c=Fused(1,A,W,y,old)
            t=unit_solve([1,y]+W,2+(4<<(c.l+1)))
            w=unit_solve([1,y]+W,3)
            M=p.F
            P,T=col(M,w),col(M,t)
            p.move(P,1^y);p.move(P^T,c.a)
            hits=[]
            for i,j in c.indices():
                mode,d,g,f,H,L,R,edges=c.test(i,j)
                if not col([d,R],col(p.I,f)):hits.append((i,j,mode))
            assert hits==[(c.l,1,'zero')]
            _,d,_,f,_,_,_,edges=c.test(c.l,1)
            pair=unit_solve([1,row(d,p.I)],1)
            for v,e in zip([pair,pair,P],edges):p.move(v,e)
            W1=kill(kill(W,f),t)
            p.retain(f,t,change(M,T,c.a),W1)
            target=c.a^c.gs[0]
            args=dict(j=c.l,p=1)
        V=kill(W,f)
        mask=col(V,t)
        W,A=next_chart(V,kill(A+[y],f),mask)
        assert rank(W+W1)==len(W)==len(W1)
        # Transport the desired abstract Q to the narrow placement.
        Q=row(coords(old,target),s.old)
        Z=plus(s.inverse,eye(s.n))
        Y=unit_solve([col(Z,x) for x in eye(s.n) if x!=1],Q>>1)
        assert rank(s.old+[Y])==len(s.old)+1
        s.play(Y,signal_mask=mask,**args)
        old.append(y)
        assert rank(plus(s.frames[-1],eye(s.n))+(1,))==k+1
    D=[row(coords(s.old,x),old) for x in s.clear]
    p.clear(D)
    s.reload(s.clear,k-l)
    assert p.labels==[row(coords(s.old,row(1,M)),old) for M in s.frames]
    W=kill_all(D,p.E)
    assert len(intersect(D[:k-l],W))==k-2*l
    return p,s,D,W,old

def kill_all(U,E):
    for e in E:U=kill(U,e)
    return U

def paired(k,l,steps):
    p,s,A,W,old=opening(k,l)
    def wide(x):return row(coords(s.old,x),old)
    def lift(x):return row(coords(old,x),s.old)
    log=[]
    for step in range(steps):
        S=[wide(x) for x in s.S]
        A=[wide(x) for x in s.A]
        y=1<<len(old)
        c,g,V=sample_chart(1,old,A,S,y,W,True,False)
        spec,f,t,W1=collide(p,c,g,W,V,'cell',0,0)
        log.append([len(S),len(W),len(V)])
        old.append(y)
        Y=next(x for x in eye(s.n) if rank(s.old+[x])>len(s.old))
        cn=Chart(1,s.old,s.A,s.S,Y,lift(c.a),False,0)
        cn.D=[lift(x) for x in c.D]
        mode,i,j,d,r=spec
        s.test_late(cn,(mode,i,j,lift(d),lift(r)))
        W=W1
        assert len(intersect([wide(x) for x in s.S],W))==len(V)
        assert len(s.S)==len(S)+1
    p.clear([wide(x) for x in s.S])
    z=s.end()
    verify(z)
    assert p.labels==[wide(x) for x in z['masks']]
    zz=p.finish()
    return dict(k=k,first=l,history=log,observations=len(p.labels)-1,
                retained=len(p.E),narrow=z['turns'],wide=zz['turns'])


def defect(L,J,d,x,beta):
    """Find a cell whose correction has no affine extension.
    x and beta return matrices in row-major bit order on nonzero q.
    """
    assert d>max(L,J)
    tested={}
    def probe(q):
        if q not in tested:tested[q]=beta(q)
        return tested[q]
    constant=probe(1)^probe(2)^probe(3)
    cols=[probe(i)^constant for i in eye(d)]
    def predicted(q):return constant^row(q,cols)
    equations=[]
    zero=next((i for i in range(L)
               if not (constant>>(i*J))&((1<<J)-1)),None)
    if zero is not None:
        sites=[zero*J+j for j in range(J)]
        linear=cols
    else:
        sites=[i*J+next(j for j in range(J) if constant>>(J*i+j)&1)
               for i in range(L)]
        linear=[v^x(q) for q,v in zip(eye(d),cols)]
    for site in sites:
        equations.append(sum(((v>>site)&1)<<i for i,v in enumerate(linear)))
    q=basis_ker(equations,d)[0]
    mask=probe(q)^predicted(q)
    assert mask and len(tested)<=d+2
    # XOR with the interpolation points to get an even zero-sum dependence.
    points={q}
    for i in eye(d):
        if q&i:points^={i}
    if len(points)%2:points^={1,2,3}
    assert not total(list(points)) and not len(points)%2
    assert total([probe(i) for i in points])==mask
    pos=(mask&-mask).bit_length()-1
    return dict(cell=divmod(pos,J),tested=len(tested),witness=sorted(points))

if __name__=='__main__':
    print(json.dumps(paired(80,29,6),indent=2))
