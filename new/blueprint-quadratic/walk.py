"""Noise-resilient navigation. Public chart + one-bit ask only."""
from algebra import axes, mix, dot, Split
from random import Random
from math import ceil, log

def validate(n,cells,sp,prefix,rng):
    # Return triples and expected bits. No read sees the partition's ground truth.
    checks=[]
    def rnd(v):
        return mix(v,rng.getrandbits(len(v)))
    for _ in range(32):
        a=[]; b=[]
        for cell in cells: (a if rng.getrandbits(1) else b).extend(cell)
        checks.append((rnd(a),rnd(b),rng.getrandbits(n),0))
    if sp is None: return checks+[(0,0,0,0)]*12
    if hasattr(sp,'readers'): return checks+list(sp.checks(prefix,rng))
    u=sp.u; k=len(u)
    i,j=sp.p[len(prefix)]
    rows=[0]*k
    for (v,w),bit in zip(sp.p,prefix):
        rows[v]|=bit<<w; rows[w]|=bit<<v
    for I,J in [(range(i),range(k)),([i],range(i+1,j))]:
        for _ in range(6):
            a=rnd([1<<t for t in I]); b=rnd([1<<t for t in J])
            y,z=mix(u,a),mix(u,b)
            checks.append((sp.x,y,z,sp.ref(y,z)^dot(mix(rows,a),b)))
    return checks

def budget(n,delta):
    q=n*n+2*n*log(2/delta)
    return ceil(max(4*q,35*log(2/delta)))

def walk(n,ask,T,seed=None,events=None,fast=False):
    """A seeded tape is for replay. Use independent private draws in the theorem."""
    if seed is None:
        from random import SystemRandom
        choices=fresh=SystemRandom()
    else:
        choices=Random(seed)
        fresh=Random((seed<<8)+71)
    tape={}
    def direction(h,k):
        key=('column',h,k)
        if key not in tape: tape[key]=choices.randrange(1,1<<k)
        return tape[key]
    def setup(part,h):
        slot=next((i for i,v in enumerate(part) if len(v)>=4),None)
        if slot is None: return part,None,None,[],h
        s=len(part[slot])
        if (h,s) not in tape: tape[h,s]=choices.randrange(1,(1<<s)-1)
        if fast:
            from paired import start
            e=part[slot]
            return part,slot,start(e,mix(e,tape[h,s]),lambda k:direction(h,k)),[],h
        return part,slot,Split(part[slot],tape[h,s]),[],h
    stack=[setup([axes(n)],0)]
    for t in range(T):
        state=stack[-1]
        if state is None:
            checks=[(0,0,0,0)]*44; sp=None
        else:
            cells,idx,sp,a,h=state
            checks=validate(n,cells,sp,a,fresh)
        assert len(checks)==44
        fail=sum(ask(x,y,z)!=bit for x,y,z,bit in checks)
        if sp and fast:
            b=ask(sp.x,sp.y,sp.readers[len(a)])
        elif sp:
            i,j=sp.p[len(a)]
            b=ask(sp.x,sp.u[i],sp.u[j])
        else:
            ask(0,0,0)
        if fail or state is None:
            if len(stack)>1:
                stack.pop(); action='pop'
            else: action='hold'
        elif sp is None:
            stack.append(state); action='tail'
        else:
            action='push'
            payload=a+[b]
            if fast:
                if len(payload)<len(sp.readers):
                    stack.append((cells,idx,sp,payload,h))
                else:
                    try:
                        outcome=sp.advance(payload,lambda k:direction(h,k))
                    except ValueError:
                        stack.append(None)
                    else:
                        if isinstance(outcome,tuple):
                            l,r=outcome
                            stack.append(setup(cells[:idx]+[l,r]+cells[idx+1:],h+1))
                        else: stack.append((cells,idx,outcome,[],h))
            elif len(payload)<len(sp.p):
                stack.append((cells,idx,sp,payload,h))
            else:
                try:
                    _,l,r=sp.complete(payload)
                except ValueError:
                    stack.append(None)
                else:
                    stack.append(setup(cells[:idx]+[l,r]+cells[idx+1:],h+1))
        if events is not None:
            events.append(dict(step=t+1,action=action,depth=len(stack)-1,failed=fail))
    last=stack[-1]
    if last is None or last[2] is not None: return None
    return sorted(v for cell in last[0] for v in cell)

def example(ask):
    events=[]; stream=[]
    bad={(1,2),(3,45),(9,45),(14,4)}
    def noisy(x,y,z):
        i,j=divmod(len(stream),45)
        b=ask(x,y,z)
        a=b^int((i+1,j+1) in bad)
        stream.append([x,y,z,b,a])
        return a
    result=walk(6,noisy,24,71,events)
    for row in events:
        row['flips']=sum(i==row['step'] for i,j in bad)
    return dict(name='U6',n=6,answer=result,queries=len(stream),events=events),stream

