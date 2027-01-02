"""Full clause and full bank at both record widths of the exceptional cut."""
import sys,os
sys.path.insert(0,os.getcwd())
from cuts import parse
from program import *
X,Q,meta=parse(2,2,1)
cases=[]
for wide in (False,True):
    m=Model('Extra' if wide else 'Minimum',X)
    x,y,p,q,z=m.raw
    def inv(a):return m.add(a,m.const)
    T=m.mul(inv(p),inv(q));F=m.mul(inv(x),inv(y));r=m.add(T,F)
    if wide:
        Y=m.mul(r,m.add(m.add(x,p),T))
        words=[T,F,m.mul(r,z),Y,m.mul(m.add(Y,T),m.add(m.add(y,q),z))]
    else:
        L=m.add(r,m.mul(T,F))
        words=[T]+[m.mul(L,v)for v in (m.add(x,p),m.add(y,q),z)]
    labels=m.labels(words);nc=m.cost()
    assert len(set(labels))==15 and nc==6-int(wide)
    fail=[]
    for mask in range(1,1<<len(words)):
        witness=next(([i,j] for i,t in enumerate(labels)for j,h in enumerate(labels[:i])if t^h==mask),None)
        assert witness and Q[witness[0]]!=Q[witness[1]]
        fail.append(witness)
    # Forget every intermediate. Compute the full fresh receiver.
    s=Span()
    for w in words:assert s.put(m.V[w])
    src=words[:]
    for w in src:
        for v in words:
            if s.put(m.V[v]&m.V[w]):src.append(m.mul(v,w))
    assert len(src)==14 and m.cost()==16-2*int(wide)
    out=[m.linear(src,s.get(pack(c)))for c in zip(*Q)]
    live=m.table('live',list(map(sum,Q)))
    msg=array(words)
    for j,v in enumerate(zip(*Q)):
        a=m.table('truth'+str(j),v)
        m.src.extend([f'prove derive({msg},{a})',f'prove force(unit,1,other({a},{out[j]}),0)'])
    m.src+=['prove force(live,1,truth0,"free")','refute covers(live,truth0)',
            f'prove force({msg},0,truth0,1)',f'prove force({msg},15,truth0,"infeasible")']
    for i in range(len(words)):
        w=words[:i]+words[i+1:]
        a,b=fail[(1<<i)-1]
        q0=next(j for j in range(len(Q))if Q[a][j]!=Q[b][j])
        m.src.append(f'refute derive({array(w)},truth{q0})')
    cases.append(dict(width=len(words),cost=nc,decoder=m.cost()-nc,labels=labels,
                      code=words,collisions=fail,**m.check()))
# A shortcut with z in the padded payload before multiplication loses the origin.
assert (0^1)*0==(1^1)*1==0
save('exception.json',dict(cases=cases,X=X,Q=Q,dimacs=meta))
