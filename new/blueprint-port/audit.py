"""Validate exported bounds without the optimizer. All arithmetic is integral."""
from math import gcd
from copy import deepcopy
from pathlib import Path
from collections import defaultdict
from itertools import accumulate
import json

def ceil(x,d):
    return -(-x//d)

def lp(n,rows,p):
    x=list(map(int,p['numerators']))
    y=list(map(int,p['prices']))
    d=int(p['den'])
    assert len(x)==n and min(x)>=d>0
    a=[0]*n
    v=0
    for (i,s,f),u in zip(rows,y,strict=True):
        assert u>=0 and 2*x[i]>=sum(x[j] for j in s)+d*f
        a[i]+=2*u
        for j in s:
            a[j]-=u
        v+=f*u
    assert max(a)<=d and sum(x)-n*d==v-sum(a)
    return x,d

def solve(n,rows,p,limit):
    def fails(c):
        return [h for h,(i,s,f) in enumerate(rows) if 2*c[i]<f+sum(c[j] for j in s)]
    x,d=lp(n,rows,p['lp'])
    l=[ceil(z,d) for z in x]
    assert 0<=p['rounds']<=limit
    for _ in range(p['rounds']):
        a=l[:]
        for i,s,f in rows:
            a[i]=max(a[i],ceil(f+sum(l[j] for j in s),2))
        assert a!=l
        l=a
    if not fails(l):
        assert not p['trail']
        return l,l
    assert p['rounds']==limit
    u=[z//d for z in x]
    m=rows[:]
    for step in p['trail']:
        bad=fails(u)
        assert bad and bad==step['add']
        for h in bad:
            assert rows[h]==m[h]
            i,s,f=m[h]
            m[h]=(i,s,f+1)
        x,d=lp(n,m,step['lp'])
        u=[z//d for z in x]
    assert not fails(u) and all(x<=y for x,y in zip(l,u))
    return l,u

def audit(g,r):
    w=g['widths']
    n=len(w)
    pred=defaultdict(list)
    adj={i:{i} for i in range(n)}
    calls={}
    for a,s,t in g['edges']:
        assert a in (0,1) and w[s]>=w[t] and (a,s) not in calls
        calls[a,s]=t
        adj[s].add(t)
        pred[a,t].append(s)
    for t in adj:
        for s in adj:
            if t in adj[s]:
                adj[s]|=adj[t]
    def block(i):
        return sorted(j for j in adj[i] if i in adj[j])
    if 'error' in r:
        s=block(0)
        assert r['error']==f'saturated leak into type 0 in {s}'
        assert set(s)=={0,1} and pred[0,0]==[0,1,2] and pred[1,1]==[0,1]
        return 'impossible by positive leak'
    L=[0]*n
    U=L[:]
    paid=0
    for z in r['components']:
        s=z['ids']
        assert s==block(s[0]) and all(not U[i] for i in s)
        p=z['proof']
        def loads(c):
            rows=[]
            for a,i in sorted(pred):
                if i in s:
                    rr=sorted(pred[a,i])
                    assert all(j in s or c[j]>0 for j in rr)
                    rows.append((s.index(i),[s.index(j) for j in rr if j in s],
                        sum(c[j]<<(w[j]-w[i]) for j in rr if j not in s)))
            return rows
        lo,hi=loads(L),loads(U)
        if 'primitive' in p:
            v=list(map(int,p['primitive']))
            assert len(v)==len(s) and min(v)>0 and gcd(*v)==1
            occupied=[(i,q) for i,q,f in hi if q]
            assert len(occupied)==len(s) and sum(len(q) for i,q in occupied)==2*len(s)
            assert all(not f and 2*v[i]==sum(v[j] for j in q) for i,q,f in hi if q)
            def lift(rows):
                t=max([1]+[ceil(f,2*v[i]) for i,q,f in rows if not q])
                return [a*t for a in v]
            x,y=lift(lo),lift(hi)
        else:
            x,y=solve(len(s),lo,p['low'],g['budget'])
            if lo!=hi:
                _,y=solve(len(s),hi,p['high'],g['budget'])
            paid+=sum(b['rounds'] for b in p.values())
        for i,l,u in zip(s,x,y,strict=True):
            L[i],U[i]=l,u
    assert min(L)>0 and L==list(map(int,r['lo'])) and U==list(map(int,r['hi']))
    for (a,t),src in pred.items():
        assert sum(U[s]<<(w[s]-w[t]) for s in src)<=2*U[t]
    bits=[]
    for c,key,bb in [(L,'lower','lower_bits'),(U,'upper','bits')]:
        total=sum(x<<b for x,b in zip(c,w))
        bits.append((total-1).bit_length())
        assert total==int(r[key]) and bits[-1]==r[bb]
    assert r['gap']==bits[1]-bits[0] and r['equal']==(L==U)
    return f"bits {bits[0]}..{bits[1]} copies {r['lower']}..{r['upper']} paid sweeps {paid}"

if __name__=='__main__':
    d=Path(__file__).resolve().parent
    for g,r in zip(map(json.loads,(d/'cases.jsonl').read_text().splitlines()),
                   map(json.loads,(d/'evidence/allocations.jsonl').read_text().splitlines()),strict=True):
        print(g['name'],audit(g,r))
        if g['name']=='guard-7-35':
            for kind in range(4):
                m=deepcopy(r)
                target=next(a['proof']['low'] for a in m['components'] if a['proof'].get('low',{}).get('trail'))
                if kind==0:
                    m['hi'][0]='1'
                elif kind==1:
                    target['lp']['prices'][0]='-1'
                elif kind==2:
                    target['trail'][0]['add']=[]
                else:
                    m['gap']=0
                try:
                    audit(g,m)
                except AssertionError:
                    pass
                else:
                    raise ValueError("accepted mutation")
            print("rejected four altered certificates")
