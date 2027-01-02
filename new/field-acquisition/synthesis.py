"""Deterministic partner construction with explicitly different field/access contracts."""
from bridge import *
from math import gcd
from pathlib import Path

def field2(p):
    # Direct on sqrt(2)-inert data. Caller supplies verified distinct odd primes.
    assert p and len(set(p))==len(p) and all(x%8 in (3,5) for x in p)
    M=prod(p)
    return 2+((-M)%8)*M

def polar(a,b):
    """Return the two actor profiles as (dual half, prepared half)."""
    assert a and b
    if a==b:return []
    low=lambda x:x&-x
    v=low(a&b) if a&b else low(a)|low(b)
    assert dot(a,v)==dot(b,v)==1
    return [(a^b,0),(a^b,v)]

def turn(actor,state):
    x,y=actor
    u,v=state
    return (u^x,v^y) if dot(x,v)^dot(y,u) else state

def route(a,b,s):
    z=0,s
    ops=polar(a,b)
    for op in ops:z=turn(op,z)
    assert not z[0] and dot(z[1],b)==dot(s,a)
    return z[1]

def local_rows(p,qs):
    outside=[signs(q,p) for q in qs]
    data=value_xor(outside)
    return outside+[1<<j for j in range(len(p)) if data>>j&1]

def leaf_frontier(p,cap):
    leaves=[];last=None;front=[]
    for q in range(17,cap+1,8):
        if not prime(q) or q in p:continue
        leaves.append(q)
        for i in range(1,len(leaves)+1):
            for group in combinations(leaves[:-1],i-1):
                f=group+(q,)
                rows=local_rows(p,f)
                r=len(basis(rows))
                if r and (last is None or r<last):
                    front.append(dict(leaf=q,rank=r,selected=f,rows=rows))
                    last=r
        if last==1:break
    return front

def call_price(h,k):
    if not k:return 0
    return 2**h-2**(h-k) if k<=h else 2**h-1+k-h

def coprime_basis(nums):
    # Each round strictly decreases the sum of logarithms. Keep only distinct factors.
    pieces=set(nums)-{1}
    steps=0
    while True:
        for a,b in combinations(sorted(pieces),2):
            d=gcd(a,b)
            if d>1:
                pieces.difference_update([a,b])
                pieces.update([d,a//d,b//d])
                pieces.discard(1)
                steps+=1
                break
        else:break
    return sorted(pieces),steps

def panel(p,rows):
    """One fixed decorated data carrier. One small outside prime per distinct mask."""
    assert p and len(set(p))==len(p) and all(x>2 and x%2 for x in p)
    assert all(0<=a<1<<len(p) for a in rows)
    A=list(dict.fromkeys(a for a in rows if a))
    assert A
    Q=[];tested=0
    for q in count(17,8):
        tested+=1
        if q not in p and prime(q):
            Q.append(q)
            if len(Q)==len(A):break
    neg=[next(z for z in count(2) if pow(z,q//2,q)==q-1) for q in Q]
    M=prod(p);U=prod(Q)
    D=[]
    for i,x in enumerate(p):
        y=1;mod=M
        for a,q,z in zip(A,Q,neg):
            t=z if a>>i&1 else 1
            y+=( (t*pow(x,-1,q)-y)*pow(mod,-1,q)%q )*mod
            mod*=q
        D.append(x*y)
    pieces,steps=coprime_basis(D)
    R=prod(pieces)
    F=R*(1+( (pow(R,-1,U)-1)*pow(R,-1,U)%U )*R)
    return dict(primes=p,rows=A,settings=Q,nonresidues=neg,carrier=D,
                basis=pieces,refinements=steps,F=F,scan=tested,
                data_bits=prod(D).bit_length(),field_bits=F.bit_length(),
                settings_bits=sum(q.bit_length() for q in Q))

def plan(p,R,T,sec=False):
    t=repair(len(p),R,T)
    base=[a for a,d in t]
    rows,cols=hamming(base) if sec else (base,[])
    return dict(trace=t,required=rows,checks=cols,
                compiled=panel(p,rows) if rows else None)

def experiment():
    rec=plan(P,[],[1<<i for i in range(6)]+list(OLD),True)
    assert tuple(rec['required'])==OLD
    out=dict(frontier=leaf_frontier(P,313),two=field2(P),panel=rec)
    out['fixed_turns']={str(b):[polar(a,b) for a in OLD] for b in (2,63)}
    out['scaling']=[]
    for n in (2,4,6,8,12,16,24,32,48,64):
        p=[]
        for i in count(3,2):
            if i%8 in (3,5) and prime(i):
                p.append(i)
                if len(p)==n:break
        h=plan(p,[],[1<<j for j in range(n)],True)
        d=h['compiled']
        out['scaling'].append(dict(n=n,original_bits=prod(p).bit_length(),
            dyadic_bits=field2(p).bit_length(),calls=len(h['required']),
            distinct=len(d['rows']),largest=d['settings'][-1],
            **{k:d[k] for k in ('field_bits','data_bits','settings_bits','scan','refinements')}))
    return out

if __name__=='__main__':
    print(json.dumps(experiment(),indent=2))
