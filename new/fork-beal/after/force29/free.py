"""Upper and lower endpoint emitter checks on actual prefix rows."""
from itertools import product
import json
def fixture(a,b,c):
    n=a+b+c
    ans={}
    for u,v,z in product(range(1<<a),range(1<<b),range(1<<c)):
        x,y,w=[[j>>i&1 for i in range(d)] for j,d in ((u,a),(v,b),(z,c))]
        live=all(not (p&q) for p in x for q in y)
        gates=[]
        def mul(p,q):
            gates.append(p&q)
            return gates[-1]
        def allbits(s):
            h,*r=s
            for j in r:h=mul(h,j)
            return h
        T=allbits([1^j for j in y])
        if (a,b,c)==(2,2,1):
            F=allbits([1^j for j in x])
            X=mul(T^F,z)
            Y=mul(T^F,x[0]^y[0]^T)
            Z=mul(Y^T,x[1]^y[1]^z)
            out=(T,F,X,Y,Z)
            if T==F:decoded=(0,0,Z) if T else None
            else:
                active=Y^T
                high=Z^X if active else 1
                side=active+2*high
                decoded=(side,0,X) if T else (0,side,X)
            assert decoded==((u,v,z) if live else None)
            assert len(gates)==5 and (out not in ans or not live and ans[out] is None)
            ans[out]=decoded
            continue
        if a>b:
            U=mul(T,x[0])
            H=allbits([1^x[0]^U^T]+[1^j for j in x[1:]])
            assert H==int(not u and bool(v))
            L=T^H
            assert L==live
            offset=1
        else:
            U=0
            H=allbits([1^j for j in x])
            L=T^H^mul(T,H) if c else T^H
            offset=0
        p=sum(mul(L,q^(y[i] if i<b else 0))<<i for i,q in enumerate(x[offset:]))
        r=sum(mul(L,j)<<i for i,j in enumerate(w))
        out=(T,U,p,r)
        decoded=(((p<<offset)+U,0,r) if T else (0,p,r) if p else None)
        assert decoded==((u,v,z) if live else None)
        assert len(gates)==2*a+b+c-2+int(a==b and c>0)
        assert out not in ans or not live and ans[out] is None
        ans[out]=decoded
    assert len(ans)==((1<<a)+(1<<b)-1)*(1<<c)+1
    if (a,b,c)==(2,2,1):
        words={sum(j<<i for i,j in enumerate(row)) for row in ans}
        assert {x^y for x in words for y in words}==set(range(32))
    return dict(a=a,b=b,c=c,labels=len(ans),products=len(gates),
                exact=True,minimumWidthProducts=len(gates)+int((a,b,c)==(2,2,1)))
def main():
    print(json.dumps([fixture(a,b,c) for a in range(2,6) for b in range(2,a+1)
                      for c in range(5)],indent=1))
if __name__=='__main__':
    main()
