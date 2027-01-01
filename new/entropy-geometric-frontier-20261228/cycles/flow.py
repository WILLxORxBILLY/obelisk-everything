"""Compute affine dimensions of attained inventories by an exact cycle basis."""
import json,math
from pathlib import Path
from collections import Counter,defaultdict
assert __debug__
d=json.load(open('data.json'));a=d['panels'];s=d['S'];n=len(s)
hh=[v[0]for v in a['scalar']['H']]
boundary=[min(x,x+t)for x,t in zip(hh,s)]
labels={k:a[k]['F']for k in ('scalar','six','rim','join','undo')}
labels['boundary']=boundary
def rank(rows):
    B={}
    for v in rows:
        v=list(v)
        for j in range(len(v)):
            if not v[j]:continue
            if j not in B:
                B[j]=v;break
            w=B[j]
            v=[w[j]*b-v[j]*c for b,c in zip(v,w)]
            z=math.gcd(*v)
            if z>1:v=[t//z for t in v]
    return len(B)
def certify(k,z):
    h=list(map(tuple,z['H']))
    first={};pairs=[]
    for i,x in enumerate(h):
        if x in first:pairs.append((first[x],i))
        else:first[x]=i
    assert len(pairs)==n-z['stats']['H']['n']
    results={}
    for target,F in labels.items():
        cols=sorted(set(F));ix={u:j for j,u in enumerate(cols)}
        counts=[ [0]*(2*len(cols)) ]
        for j,f in enumerate(F):
            v=counts[-1].copy();v[2*ix[f]+int(s[j]<0)]+=1;counts.append(v)
        W=[]
        for i,j in pairs:
            W.append([n*(b-a)-(j-i)*c for a,b,c in zip(counts[i],counts[j],counts[n])])
        rows=lambda x,t:[a+t*b for a,b in zip(x[::2],x[1::2])]
        # Least length among *all* clockwise intervals with equal endpoints.
        groups=defaultdict(list);candidates=[(n,0)]
        for j,v in enumerate(h):
            for i in groups[v]:
                candidates.extend([(j-i,i),(n+i-j,j)])
            groups[v].append(j)
        witness=None
        for length,i in sorted(candidates):
            right=counts[(i+length)%n];left=counts[i]
            vec=rows([b-a+int(i+length>=n)*c for a,b,c in zip(left,right,counts[n])],-1)
            if any(vec):
                assert h[i]==h[(i+length)%n]
                witness=[i,length,cols[next(j for j,v in enumerate(vec)if v)],next(v for v in vec if v)]
                break
        dims=[rank([rows(w,t)for w in W]) for t in (1,-1)]+[rank(W)]
        assert (witness is None)==(not any(rows(counts[n],-1))and not dims[1])
        results[target]=[dims,witness]
    print(k,'site dimension',len(pairs),results)
    return dict(freedom=len(pairs),basis=pairs,views=results)
D={k:certify(k,z) for k,z in a.items() if z['legal']}
assert D['scalar']['views']['boundary']==[[58,0,58],None]
assert len(set(boundary))==59 and len(set(zip(hh,boundary)))==118
assert all(Counter(s[j]for j in range(n) if boundary[j]==u)[1]==boundary.count(u)//2 for u in set(boundary))
assert all(len({a['six']['F'][j]for j in range(n) if boundary[j]==u})>1 for u in set(boundary))
assert all(len({s[j]for j in range(n) if boundary[j]==u})==2 for u in set(boundary))
assert [s[3],s[5]]==[-1,1] and [d['routes'][j]for j in [3,5]]==['ADCBEDCBA','CBADEDABC']
assert Counter((s[i],s[i+256]) for i in range(256))[(1,1)]==64
assert Counter((s[i],s[i+256]) for i in range(256))[(-1,-1)]==64
assert all(a['join']['F'][i]==13 for i in (3,5))
Path('flow.json').write_text(json.dumps(dict(cases=D,boundary=boundary),separators=(',',':'))+'\n')
