"""Exact local path certification on the pinned witnesses and the installed family."""
from itertools import combinations
from fractions import Fraction as Q
from math import lcm
from pathlib import Path
import json
if not __debug__:raise RuntimeError
d=json.loads(Path('../marked/data.json').read_text())
def dot(x,y):return (x&y).bit_count()%2
def lin(A,x):
    r=0
    for i,a in enumerate(A):
        if x>>i&1:r^=a
    return r
def B(x,y):return dot(lin(d['B'],x),y)
def certify(S,rel,examples):
    g={x:{y for y in S if rel(x,y)} for x in S}
    N=len(g[S[0]])//2
    assert all(len(s)==2*N for s in g.values())
    arcs=[(i,j)for i in S for j in sorted(g[i])]
    pairs={i:[(j,i^j)for j in g[i]if j<i^j]for i in S}
    def walk(x):
        return {i:sum(x[j]*x[k]for j,k in pairs[i])for i in S}
    def k(x):
        return max(Q(x[i],x[j])for i,j in arcs)
    e=[]
    for vec in examples:
        x=dict(zip(S,vec,strict=True));y=walk(x);z=walk(y)
        assert k(y)<=k(x)
        assert k(z)-1<=(1-Q(N-1,N*N)*Q(min(vec),max(vec))**4)*(k(x)-1)
        e.append((x,y,z))
    for w,t in arcs:
        a=w^t;H=g[a]
        J=g[w]&H
        P=[(v,u)for v in J for u in H&g[v]]
        ends={u for v,u in P}
        assert len(P)==N*N and all(u in ends and u^a in ends for u in J-{t})
        for x,y,z in e:
            assert z[w]==sum(y[w^v]*x[v^u]*x[u]for v,u in P)
            assert z[t]==sum(y[w^v]*x[v^u]*x[u^a]for v,u in P)
    print(len(S),'meanings, N',N,'arcs',len(arcs),'paths checked per start',len(arcs)*N*N,'starts',len(e))
    return walk,k,arcs
def ints(row):
    f=list(map(Q,row));m=lcm(*(a.denominator for a in f))
    return [int(v*m)for v in f]
W=json.loads(Path('convergence_witnesses.json').read_text())
for n in range(5,10):
    S=[2**a+2**b for a,b in combinations(range(n),2)]
    certify(S,dot,[ints(W[str(n)+' '+nm])for nm in ('sum of logs','entropy','sum of squares','largest/smallest')]if n<=6 else [[i*i+1 for i in S]])
S=list(range(1,64))
walk,k,arcs=certify(S,B,[d['counts'][1:]])
base=dict(zip(S,d['counts'][1:]))
def counts(x,mask=0):
    return [sum(x[i]for i in S if dot(i,51)==b and (not mask or B(mask,i)))for b in (0,1)]
def trajectory(mode):
    x=base;out=[]
    for t in range(11):
        assert all(x[i]>0 for i in S)
        m=sum(x.values())
        row=counts(x);hit=counts(x,63)
        out.append(dict(p=[x[i]/m for i in S],k=float(k(x)),bits=m.bit_length(),mass=str(m),ab=list(map(str,row)),hit=list(map(str,hit))))
        if t==10:break
        y=walk(x)
        if not t:
            assert counts(y)==[30450,31766] and counts(y,63)==[16792,15966]
        old=dict(map=0,once=1,repeat=2)[mode]
        x={i:y[i]+[0,base[i],x[i]][old]for i in S}
    print(mode,'round 10 mass bits',out[-1]['bits'],'K',round(out[-1]['k'],10))
    return out
data={mode:trajectory(mode) for mode in ['map','once','repeat']}
Path('rounds.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
for mode in ['once','repeat']:
    b=x=[100,200,400]
    for t in range(9):
        assert bool(x[0]<x[1])==(t%2==0)
        x=[(b if mode=='once' else x)[i]+x[i-2]*x[i-1] for i in range(3)]
print('Triangle order reversal both integer dynamics, 9 observations each')
