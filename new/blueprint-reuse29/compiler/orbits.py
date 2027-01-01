"""Maximal iterated payload-preserving XOR pairing. The dictionary is unchanged."""
from collections import defaultdict
from functools import reduce
from math import gcd
from operator import xor
from receiver import Plan,Basis

class Reduced:
    def discover(self):return self.q

def buckets(layer,xs):
    d=defaultdict(list)
    for j,(edge,x) in enumerate(zip(layer,xs)):d[edge,x].append(j)
    return d

def directions(d):
    e0,x0=next(iter(d))
    for e,x in d:
        if e!=e0 or x==x0:continue
        g=x^x0
        if all(len(d.get((a,b^g),()))==len(js) for (a,b),js in d.items()):
            yield g

def project(x,g):
    return x^g if x>>(g.bit_length()-1)&1 else x

class Orbit:
    def __init__(self,t,reverse=False,cap=None):
        self.t=t
        r=Reduced();r.layers=list(t.layers);r.target=t.target;r.q=t.discover()
        self.rep=[];self.space=Basis();self.tests=0
        while True:
            chosen=None
            for i,(layer,xs) in enumerate(zip(r.layers,r.q)):
                b=buckets(layer,xs)
                self.tests+=len(b)
                for g in directions(b):
                    chosen=(i,g,b)
                    if not reverse:break
                if chosen and not reverse:break
            if not chosen:break
            i,g,b=chosen
            assert self.space.insert(g)[0]
            pairs=[(j,k) for (a,x),js in b.items() if project(x,g)==x for j,k in zip(js,b[a,x^g])]
            assert len(pairs)*2==len(r.q[i])
            self.rep.append((i,g,pairs,r.q[i],r.target))
            r.layers[i]=[r.layers[i][j] for j,k in pairs]
            r.q[i]=[r.q[i][j] for j,k in pairs]
            r.q=[[project(x,g) for x in xs] for xs in r.q]
            r.target=project(r.target,g)
        self.multi=[];scale=1
        for i,(layer,xs) in enumerate(zip(r.layers,r.q)):
            b=buckets(layer,xs)
            m=reduce(gcd,map(len,b.values()))
            if m<=1:continue
            scale*=m
            groups=[v[k:k+m] for v in b.values() for k in range(0,len(v),m)]
            self.multi.append((i,m,groups))
            r.layers[i]=[layer[v[0]] for v in groups]
            r.q[i]=[xs[v[0]] for v in groups]
        self.scale=scale;self.plan=Plan(r,False,cap)
        self.count=scale*self.plan.count;self.mass=scale*self.plan.mass
        self.result=self.count,self.mass,self.count%2,bool(self.count)
    def choose(self,k):
        if not 0<=k<self.count:raise ValueError('invalid')
        n,ind=divmod(k,self.scale)
        js,rc,_=self.plan.choose(n);js=list(js)
        for i,m,groups in reversed(self.multi):
            ind,idx=divmod(ind,m);js[i]=groups[js[i]][idx]
        # Recover dropped pivot bits by replaying the old columns. Rebuild to minimize stored data.
        q=self.t.discover()
        old=[q]
        for i,g,pairs,_,_ in self.rep:
            q=q.copy()
            q[i]=[q[i][j] for j,k in pairs]
            q=[[project(x,g) for x in xs] for xs in q];old.append(q)
        old.pop()
        for i,g,pairs,col,goal in reversed(self.rep):
            q=old.pop()
            a,b=pairs[js[i]];js[i]=a
            rem=reduce(xor,(xs[j] for xs,j in zip(q,js)),goal)
            assert rem in (0,g)
            if rem:js[i]=b
        assert self.t.play(js)[0]==self.t.target
        return tuple(js),rc,k%self.scale
