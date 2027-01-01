"""Exact integer numerators in the independent four-parent charge algebra."""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from contact import *
from itertools import product
def algebra(P,n):
    b=lambda x,y:dot(apply(B[n],x),y)
    gram=[sum(b(p,q)<<j for j,q in enumerate(P))for p in P]
    def sign(i,j):return (-1)**sum(dot(gram[k]&((1<<k)-1),j)for k in range(4)if i>>k&1)
    def mul(X,Y):
        t=Counter()
        for i,a in X.items():
            for j,d in Y.items():t[i^j]+=a*d*sign(i,j)
        return {k:v for k,v in t.items()if v}
    return mul
def check(n):
    g=geometry(n)
    out=[]
    for mask,P in enumerate(g['charts']+[g['rows'][0][k]for k in ['parents','silent']]):
        M=mask if mask<16 else 15 if mask==16 else 0
        op=algebra(P,n)
        effects=set();lifts=set();ambient=set()
        for a,b,c,d in product([-1,1],repeat=4):
            u,v={1:a,2:b},{4:c,8:d}
            assert op(u,u)==op(v,v)=={0:2}
            F,R=op(u,v),op(v,u)
            assert len(F)==4 and all(F[i]==R[i]*(-1)**(M>>k&1)for k,i in enumerate((5,9,6,10)))
            for D,K in [(F,R),(R,F)]:
                lifts.add(tuple(sorted(D.items())))
                assert op(D,K)=={0:4}
                def conjugate(X,Y,j):
                    z=op(op(X,{1<<j:1}),Y)
                    assert len(z)==1 and abs(next(iter(z.values())))==4
                    return next(iter(z.items()))
                effects.add(tuple(conjugate(D,K,j)for j in range(4)))
            # Check against every ambient base axis. Work with right-factored test
            # gamma, so D gamma K = D * (gamma K gamma) * gamma.
            diffs=[]; forward=[];reverse=[]
            for j in range(n):
                def effect(X,Y):
                    twist={k:v*(-1)**dot(B[n][j],apply(P,k))for k,v in Y.items()}
                    r=op(X,twist)
                    assert len(r)==1
                    h,z=next(iter(r.items()))
                    assert abs(z)==4
                    return (apply(P,h)^(1<<j),z)
                forward.append(effect(F,R));reverse.append(effect(R,F))
                diffs.append(forward[-1]!=reverse[-1])
            ambient.update([tuple(forward),tuple(reverse)])
            assert any(diffs)==(M not in [0,15])
        assert len(ambient)*2==len(lifts)==8*(1+M.bit_count()%2)
        out.append([M,len(lifts),len(effects),len(ambient)])
    assert out[16]==[15,8,4,4] and out[17]==[0,8,4,4]
    return out
def log_check():
    # Arbitrary ordered word, initialized target x. Store inversion parity only.
    for n in (6,8):
        G=geometry(n);p,q,r,s=G['rows'][0]['parents'];a=p^q;c=r^s
        b=lambda x,y:dot(apply(B[n],x),y)
        op=algebra([p,q,r,s],n)
        U,V={1:1,2:1},{4:1,8:1}
        for length in range(11):
            for W in product([a,c],repeat=length):
                z=7;h=0;D={0:1}
                for t in W:
                    h^=(t==a)*b(r,z^7)
                    z^=b(t,z)*t
                    D=op(D,U if t==a else V)
                i=b(p,z^7);j=b(r,z^7)
                E={0:(-1)**h*2**((length-i-j)//2)}
                if i:E=op(E,U)
                if j:E=op(E,V)
                assert E==D
                for t in W[::-1]:
                    z^=b(t,z)*t
                    h^=(t==a)*b(r,z^7)
                assert (z,h)==(7,0)
    return 4094
if __name__=='__main__':
    print(json.dumps({'6':check(6),'8':check(8),'words':log_check()}))
