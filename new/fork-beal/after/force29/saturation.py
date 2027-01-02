"""Exact controls for the Report 28 H2 continuation cut; no lower-bound inference from sampling."""
from itertools import product
import json
def bits(x,n):
    return [(x>>i)&1 for i in range(n)]
def fixture(a,b):
    n=a+b
    dead=0
    labels=set()
    live=0
    for u,v in product(range(1<<a), range(1<<b)):
        x,y=bits(u,a),bits(v,b)
        sat=all(not (s&t) for s in x for t in y)
        gates=[]
        def change(p,q):
            gates.append(p&q)
            return gates[-1]
        def mask(w):
            p=1^w[0]
            for z in w[1:]:
                p=change(p,1^z)
            return p
        A,B=mask(y),mask(x)
        val=sum(change(x[i]^(y[i] if i<b else 0),A^B)<<i for i in range(a))
        assert len(gates)==2*a+b-2
        label=A<<a|val
        suffix=(val,0) if A else (0,val) if val else None
        assert suffix==((u,v) if sat else None)
        if sat:
            assert label and label not in labels
            labels.add(label)
            live+=1
        else:
            assert not label
            dead+=1
    assert live==(1<<a)+(1<<b)-1 and live+dead==1<<n
    return dict(a=a,b=b,live=live,dead=dead,labels=live+1,products=len(gates))
def local(a=4,b=2):
    assert a>=3
    rows=[]
    for u,v in product(range(1<<a),range(1<<b)):
        A=int(not v)
        U=A&((u&1)^(u>>(a-1)))
        q=int(bool(u&((1<<(a-1))-1)))
        w=u>>(a-1)
        F=((w^A^U)&(q^A))^1^w^q
        assert F==(w if A else int(not u))
        K=(F^A)&(((u>>1)^v)&1)
        rows.append([u,v,A,U,F,K])
    for U,F in product([0,1],repeat=2):
        chunk=[r for r in rows if r[2:5]==[1,U,F]]
        assert len(chunk)==1<<(a-2)
        assert sum(r[5] for r in chunk)==(0 if F else 1<<(a-3))
    assert {r[5] for r in rows if not r[0] and r[1]}=={0,1}
    assert all(not any(r[2:]) for r in rows if r[0] and r[1])
    return rows
def main():
    tests=[fixture(a,b) for a in range(2,7) for b in range(2,a+1)]
    for a in range(3,7):
        for b in range(2,a+1):
            local(a,b)
    print(json.dumps(dict(family=tests,control=dict(a=4,b=2,columns=['u','v','A','U','F','K'],rows=local())),indent=1))
if __name__=='__main__':
    main()
