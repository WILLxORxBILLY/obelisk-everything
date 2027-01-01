"""Exact capacity and reversible codes from the raw relation, suppressing request aliases."""
from pathlib import Path
import struct,sys,json,math
from collections import Counter
def main(path,dest):
    y=struct.unpack('<8192Q',path.read_bytes())
    edges={}
    for i,v in enumerate(y):
        start=i>>3;end=(v>>48)&1023
        assert edges.setdefault((start,end),v)==v
    keys=sorted({x for i,j in edges if i!=j for x in [i,j]})
    idx={x:i for i,x in enumerate(keys)};n=len(keys)
    adj=[[] for i in keys]
    for i,j in edges:
        assert (j,i) in edges
        if i in idx:adj[idx[i]].append(idx[j])
        else:assert i==j and edges[i,j]==i<<48
    for i,r in enumerate(adj):r.sort();assert i in r
    seen={0};q=[0]
    while q:
        for j in adj[q.pop()]:
            if j not in seen:seen.add(j);q.append(j)
    assert len(seen)==n and sum(map(len,adj))==3*n-2
    # Exact integer bracket by componentwise comparison. No eigensolver required.
    v=[1]*n
    for iteration in range(1,5001):
        w=[sum(v[j] for j in ns) for ns in adj]
        low=min(a*10**10//b for a,b in zip(w,v))
        high=max(-(-a*10**10//b) for a,b in zip(w,v))
        if high-low<=2:break
        v=w
    assert high-low<=2
    print('spectral radius',iteration,low,high, math.log2(low/1e10))
    def step(V):
        # Add entire integer rows. Python big ints with guard bands avoid
        # rounding and prevent columns carrying into one another.
        return [sum(V[j] for j in ns) for ns in adj]
    limit=96;stride=3*limit+1;unit=(1<<stride)-1
    V=[1<<(stride*i) for i in range(n)]
    record=[];counts=[]
    for t in range(1,limit+1):
        V=step(V)
        mx=0;ix=None
        for i,r in enumerate(V):
            for j in range(n):
                p=r&unit;r>>=stride
                if p>mx:mx=p;ix=(i,j)
            assert r==0
        assert mx<=max(map(len,adj))**t
        record.append(dict(t=t,maximum=mx,bits=(mx-1).bit_length(),witness=[keys[z] for z in ix]))
        if t==2:counts=Counter((r>>(stride*j))&unit for r in V for j in range(n))
    def suffix(j,h):
        c=[[int(a==j) for a in range(n)]]
        for _ in range(h):c.append(step(c[-1]))
        return c
    def encode(w,C):
        z=0
        for t,(i,j) in enumerate(zip(w,w[1:])):
            assert j in adj[i]
            z+=sum(C[len(w)-2-t][k] for k in adj[i] if k<j)
        return z
    def decode(i,h,z,C):
        assert 0<=z<C[h][i];route=[i]
        for t in reversed(range(h)):
            for j in adj[i]:
                if z<C[t][j]:route.append(j);i=j;break
                z-=C[t][j]
            else:raise AssertionError()
        return route
    tests=0
    for j in range(n):
        C=suffix(j,2)
        for i in range(n):
            for z in range(C[2][i]):
                r=decode(i,2,z,C)
                assert len(r)==3 and r[-1]==j and encode(r,C)==z
                tests+=1
    extra=0
    for rec in record:
        i,j=map(idx.get,rec['witness']);t=rec['t'];C=suffix(j,t)
        assert rec['maximum']==C[t][i]
        for z in {0,rec['maximum']//2,rec['maximum']-1}:
            r=decode(i,t,z,C);assert r[-1]==j and encode(r,C)==z
            assert len([edges[keys[a],keys[b]] for a,b in zip(r,r[1:])])==t
            extra+=1
    report=dict(vertices=n,degree=dict(Counter(len(r)-1 for r in adj)),spectral=dict(iterations=iteration,denominator=10**10,lower=low,upper=high),
                powers=record,pairHistogram=dict(counts),allPairPaths=tests,longChecks=extra)
    print(counts,tests,extra,record[:4],record[-1])
    dest.write_text(json.dumps(report,indent=1)+'\n')
if __name__=='__main__':main(*map(Path,sys.argv[1:]))
