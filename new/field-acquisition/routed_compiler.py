"""Compile requested rows without a prescribed-sign prime search.
The input data primes are promised distinct and inert for 2. Not an opaque ratio API.
Usage: python routed_compiler.py example.json [rational|quadratic|static|historical313]
"""
import json,sys
from synthesis import P, OLD, field2, polar, turn, plan, call_price
from bridge import repair,hamming,prod,value,dot,pack,value_xor
from uniform import dependencies

def compile_plan(p,R,T,sec,mode):
    n=len(p)
    assert n>0 and len(set(p))==n and all(x%8 in (3,5) for x in p)
    assert all(0<=x<1<<n for x in R+T)
    trace=repair(n,R,T)
    installed=[a for a,_ in trace]
    rows,checks=hamming(installed) if sec else (installed,[])
    out=dict(mode=mode,labels=p,reliable=R,targets=T,trace=trace,rows=rows,
             checks=checks,reconstruct=[dependencies(R+installed,a) for a in T])
    if not rows:return out
    if mode=='static':
        out.update(plan(p,R,T,sec))
    elif mode=='rational':
        # Full-cube design, not exploiting reduced width from reliable pins.
        out.update(partner=2,private=n-1,programs=[])
        for a in rows:
            j=(a&-a).bit_length()-1
            ops=[(i,j) for i in range(n) if i!=j and a>>i&1]
            for private,i in enumerate(k for k in range(n) if k!=j):
                ops+=[(i,n+private),(n+private,i),(i,n+private)]
            out['programs'].append(ops)
    else:
        if mode=='historical313':
            assert tuple(p)==P
            sensor=2
            out.update(partner=313)
        elif mode=='quadratic':
            sensor=(1<<n)-1
            out.update(partner=2,F=field2(p))
        else:raise ValueError(mode)
        out.update(private=0,programs=[polar(a,sensor) for a in rows])
    return out

def raw_answers(plan,s):
    p=plan['labels'];n=len(p);mode=plan['mode']
    if not plan['rows']:return []
    if mode=='static':
        d=plan['compiled']
        z=value(s,d['carrier'])
        settings=dict(zip(d['rows'],d['settings']))
        return [int(pow(z,settings[a]//2,settings[a])!=1) for a in plan['rows']]
    y=[]
    for ops in plan['programs']:
        if mode=='rational':
            u=s
            for i,j in ops:u^=((u>>i)&1)<<j
            exposed=value(u&((1<<n)-1),p)
            y.append(int(exposed!=1))
            for i,j in reversed(ops):u^=((u>>i)&1)<<j
            assert u==s
        else:
            x=0,s
            for g in ops:x=turn(g,x)
            assert x[0]==0
            z=value(x[1],p)
            y.append(int(z%8 in (3,5)) if mode=='quadratic' else int(pow(z,156,313)!=1))
            for g in reversed(ops):x=turn(g,x)
            assert x==(0,s)
    return y

def receiver(plan,reliable,answers):
    y=answers[:]
    if plan['checks']:
        syn=value_xor(c for x,c in zip(y,plan['checks']) if x)
        if syn:y[plan['checks'].index(syn)]^=1
    v=pack(reliable+y[:len(plan['trace'])])
    return [dot(a,v) for a in plan['reconstruct']]

def exercise(plan,cases):
    for s,lie in cases:
        assert 0<=s<1<<len(plan['labels'])
        r=[dot(a,s) for a in plan['reliable']]
        y=raw_answers(plan,s)
        if lie!=-1:
            assert plan['checks'] and 0<=lie<len(y)
            y[lie]^=1
        assert receiver(plan,r,y)==[dot(a,s) for a in plan['targets']]

def test():
    for mode in ['rational','quadratic','static','historical313']:
        plan1=compile_plan(P,[],list(OLD),True,mode)
        exercise(plan1,[(s,j) for s in range(64) for j in range(-1,10)])
        plan2=compile_plan(P,[3,7],[3,4,5,29],True,mode)
        exercise(plan2,[(s,j) for s in range(64) for j in range(-1,len(plan2['rows']))])
        plan3=compile_plan(P,[1,2],[3,0],True,mode)
        exercise(plan3,[(s,-1) for s in range(64)])
        print(mode,'PASS 704 protected + reliable-pins + closed')
if __name__=='__main__':
    if len(sys.argv)==1:test()
    else:
        d=json.load(open(sys.argv[1]))
        ans=compile_plan(d['primes'],d['record'],d['targets'],d['sec'],
                         sys.argv[2] if len(sys.argv)>2 else 'rational')
        exercise(ans,d['cases'])
        print(json.dumps(ans,indent=2))
