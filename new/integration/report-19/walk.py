"""Finite synthetic trilinear decision experiments. No frame argument to recover()."""
from audit import *
from peer_codes import batch,axis
from seal import short, line
from random import Random
from math import ceil,isqrt
def constants(r,T):
    t=0
    while 4**t<r:t+=1
    cap=[min(r,(4*r+(1<<i)-1)>>i) for i in range(t+1)]
    R=1+((T<<21)//(r*r))
    w=[R*r*(n+((cap[-1]**2+(1<<(t-j))-1)>>(t-j))) for j,n in enumerate(cap)]
    W=sum(w)
    assert R*r*r<=W<=100*R*r*r and w[-1]>=R*r*r and W>=T<<21
    assert all(a<=2*b and b<=2*a for a,b in zip(w,w[1:]))
    return R,t,cap,w
def verifyforms(r):
    # Exact stochastic domination check on every binary 2x2x2 coefficient array.
    from collections import Counter
    tri=[(i,j,k)for i in (0,1)for j in (0,1)for k in (0,1)]
    h=3;hist=Counter()
    masks=[sum((x>>i&y>>j&z>>k&1)<<t for t,(i,j,k) in enumerate(tri)) for x in range(4)for y in range(4)for z in range(4)]
    for x in range(1<<(h+1)):
        for y in range(1<<(h+1)):
            for z in range(1<<(h+1)):
                hist[tuple(masks[((x>>u&3)<<4)+((y>>u&3)<<2)+(z>>u&3)] for u in range(h))]+=1
    low=[1<<(3*(h+1))]*(h+1)
    for f in range(1,256):
        a=[0]*(h+1)
        for v,n in hist.items():a[sum(dot(f,k)for k in v)]+=n
        for j in range(h+1):low[j]=min(low[j],sum(a[j:]))
    target=[sum(comb(h,i)*7**(h-i)*8 for i in range(j,h+1))for j in range(h+1)]
    assert low==target
    return low
def checkprefix(sel,cells,r,h,rng,ask):
    d=len(sel)
    U,V,Z=[rng.getrandbits(h+k-1)for k in (d,r,r)]
    mask=(1<<r)-1
    # index is the bit string in chronological little endian order
    qs=[];expect=[]
    for i in range(h):
        a=U>>i&((1<<d)-1);y=V>>i&mask;z=Z>>i&mask
        qs.append((mix(sel,a),y,z))
        expect.append(add(dot(coord(E,y),coord(E,z)) for name,E in cells if dot(a,name)))
    return sum(a^b for a,b in zip(ask('check',d,qs),expect))
def split(cells,d,r,s,x,minimum,ask):
    allrows=[e for _,E in cells for e in E]
    trans=[add(E[i]for _,E in cells if i<len(E))for i in range(s)]
    lists=([allrows,trans] if x is not None else [trans,allrows,trans])
    class Questions:
        def many(self,qs):
            return ask('split' if x is not None else 'finish',d,[(x,a,b)for a,b in qs] if x is not None else qs)
    box=batch(lists,Questions(),lambda z,_:z,minimum)
    new=[];row=0
    for name,E in cells:
        m=len(E);pieces=[(0,E)]
        for h in range(1 if x is not None else m):
            def apply(y):
                co=coord(E,y)
                return mix(E, sum(dot(co,sum(box[(h*r+row+i)*s+j]<<j for j in range(m)))<<i for i in range(m)))
            nxt=[]
            for lab,H in pieces:
                terms=[apply(v) for v in H]
                for b in range(2):
                    vecs=terms if b else [v^u for v,u in zip(H,terms)]
                    A=orth(vecs)
                    if A:nxt.append((lab+(b<<h),A))
            pieces=nxt
            combined=[v for _,Q in pieces for v in Q]
            if len(combined)!=m or any(coord(combined,v)!=1<<j for j,v in enumerate(combined)):raise ValueError('basis')
            if any(mix(E,coord(E,v))!=v for v in combined):raise ValueError('outside cell')
        if x is None and any(len(A)!=1 for _,A in pieces):raise ValueError('unresolved')
        new+=[(name|(lab<<d),E2)for lab,E2 in pieces]
        row+=m
    if x is None:return sorted(E[0]for _,E in new)
    return sorted(new)
def checkcandidate(proposed,plan,rep,ask):
    qs=[];expected=[]
    for x,y in plan['pairs']:
        a,b=mix(proposed,x),mix(proposed,y)
        for z in plan['z']:
            c=mix(proposed,z)
            qs.extend([(a,b,c)]*rep);expected.extend([dot(x&y,z)]*rep)
    return sum(v^u for v,u in zip(ask('verify',-1,qs),expected))
def recover(r,T,ask,seed,quick=False,plan=None):
    # quick is a declared finite control schedule. It does not use the asymptotic padding.
    R,t,cap,w=constants(r,T);rng=Random(seed)
    rep=R
    if quick:
        assert plan and r<=12
        rep=2*T//plan['d']+1
        w=constants(r,0)[-1]
    elif plan is None:
        assert r<=42
        plan=dict(pairs=[item for row in line(r) for item in row],z=axis(r).rows)
    else:assert plan['d']*rep>2*T
    keys=[rng.getrandbits(r)for _ in range(t)]
    if quick and r==6:keys=[19,21]
    stack=[[(0,axes(r))]];cost=0;trace=[]
    while cost<4*sum(w):
        d=len(stack)-1;current=stack[-1];charge=w[min(d,t)]
        cost+=charge
        event={'at':d,'used':cost,'h':0,'bad':0}
        trace.append(event)
        if d==t+1:
            z=checkcandidate(current,plan,rep,ask)
            event.update(mismatch=z,candidate=current)
            if z<=T:
                event.update(action='accept')
                return current,trace
            event.update(action='reject')
            stack.pop();continue
        if d>0:
            h=128 if quick else 1024*charge
            bad=checkprefix(keys[:d],current,r,h,rng,ask)
            event.update(h=h,bad=bad)
            if bad*32>=h:
                event.update(action='back')
                stack.pop();continue
        try:
            C=split(current,d,r,cap[d],keys[d] if d<t else None,1 if quick else charge,ask)
            if d<t and max(len(E)for _,E in C)>cap[d+1]:raise ValueError('oversize')
            stack.append(C)
            event.update(action='split' if d<t else 'propose')
            if d<t:event['parts']=[len(E)for _,E in C]
        except ValueError:
            event.update(action='stay')
    return None,trace
def run(F,T,mode,seed=19,quick=True):
    r=len(F);events=[];flips=0;changes=0
    def ask(op,d,qs):
        nonlocal flips,changes
        true=[cubic(F,*q)for q in qs];ret=true[:]
        if mode=='replace' and op=='split' and d==0 and not changes:
            changes=1;ret=[dot(x&y,z)for x,y,z in qs]
        if mode=='late' and op=='finish' and not changes:
            # Spoof a different orthonormal frame respecting the two previous partitions, if supplied.
            changes=1
            ret=[cubic(substitute,*q)for q in qs]
        if mode=='burst' and op=='split' and d==1 and not changes:
            changes=1;ret=[a^(i<T) for i,a in enumerate(true)]
        if mode=='seal' and op=='verify':
            ret=[a^(i<T-flips) for i,a in enumerate(true)]
        damage=[i for i,(a,b)in enumerate(zip(true,ret))if a!=b]
        flips+=len(damage)
        assert flips<=T
        events.append(dict(phase=op,depth=d,q=len(qs),flips=damage))
        return ret
    if mode=='late':
        rng=Random(seed);sel=[rng.getrandbits(r)for j in range(constants(r,0)[1])]
        group=next([v for v in F if all(dot(x,v)==k>>j&1 for j,x in enumerate(sel))]for k in range(1<<len(sel)) if sum(all(dot(x,v)==k>>j&1 for j,x in enumerate(sel)) for v in F)>=4)
        u=add(group[:4]);substitute=[v^(dot(v,u)*u)for v in F]
    got,tr=recover(r,T,ask,seed,quick,short(r) if quick else None)
    assert got==sorted(F)
    if mode=='replace':assert any(s['action']=='back' for s in tr)
    if mode=='late':assert any(s['action']=='reject' for s in tr)
    return dict(r=r,F=F,T=T,flips=flips,events=events,q=sum(e['q']for e in events),trace=tr,mode=mode,seed=seed,full=not quick)
if __name__=='__main__':
    tail=verifyforms(2)
    F=[14,13,11,7,16,32]
    out=[run(F,t,m)for t,m in [(0,'clean'),(64,'replace'),(10,'burst'),(16,'seal')]]
    out.append(run(axes(8),1764,'late',2))
    out.append(run([14,13,11,7],0,'proof',19,False))
    for i,f in enumerate(frames(6)):
        trial=run(f,3,'burst',i)
    grid=[]
    for r in list(range(4,65))+[128,256,512,1024]:
        R,t,c,w=constants(r,0)
        grid.append([r,t,c,w,sum(w)])
    for a in out:print(a['mode'],a['r'],a['q'],a['flips'],[v['action']for v in a['trace']])
    save('walk',dict(tail=tail,trials=out,grid=grid))
