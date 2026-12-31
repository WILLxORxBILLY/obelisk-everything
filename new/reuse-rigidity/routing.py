"""Full two-bank validation. The closed formula and literal signal propagation are separate."""
from audit import *
def modes(n):
    I=axes(n);G=list(map(H,I));swap=I.copy();swap[:2]=[2,1]
    return dict(axes=(I,I,I),rival=(G,G,I),split=(I,G,I),swap=(I,I,swap),
                mixed=(I,G,G),extra=(I,I,[1,2,5]+I[3:]),absent=(I,I,[0]+I[1:]))
def run(F,G,D,x,y):
    a=sum(dot(x,f)*dot(y,f)<<i for i,f in enumerate(F))
    return sum2(g for g,w in zip(G,D) if dot(g,x) and dot(w,a))
def check(R):
    A=table(R);n=len(R);N=1<<n;E=axes(n);one=N-1
    def move(v,t):
        r,s=t
        return (r^v,s^v) if polar(A,v,r^s) else t
    # Separation and one-omission signatures on the actual twin banks.
    for F in E,list(map(H,E)):
        assert rank(F)==n and close(A,F)==close(A,E)
        for j in range(-1,n):
            for u in A:
                p=(u,0)
                for i,v in enumerate(F):
                    if i!=j:p=move(v,p)
                expected=A[u]^(F[j] if j>=0 and polar(A,u,F[j]) else 0)
                assert p==(u^expected,expected)
    res=[]
    for name,(F,G,D) in modes(n).items():
        W=[run(F,G,D,one,y) for y in E]
        tally=[0,0,0,0];witness=None
        for v in A:
            x=A[v]
            stage=[run(F,G,D,x,y) for y in E]
            bad=[bool(a^b^run(F,G,D,x^one,y)) for a,b,y in zip(stage,W,E)]
            tally[0]+=run(F,G,D,x,x)!=x
            tally[1]+=not all(apply(stage,w)==w for w in stage)
            tally[2]+=any(bad)
            tally[3]+=any(run(F,G,D,x,y)!=run(F,G,D,y,x) for y in E)
            for i,u in enumerate(E):
                t=(A.index(u),0)
                pairs=[move(f,t) for f in F]
                forwarded=[turn(A,v,r^t[0]) for r,s in pairs]
                final=[move(g,(apply(forwarded,w),apply([s for r,s in pairs],w))) for g,w in zip(G,D)]
                received=sum2(q^apply([s for r,s in pairs],w) for (p,q),w in zip(final,D))
                assert received==stage[i]
                if bad[i] and witness==None:witness=[x,u]
        res.append(dict(mode=name,W=W,errors=tally,witness=witness))
        if name=='mixed':
            assert W==E and tally[:2]==[0,0] and tally[2]>0
            assert all(run(F,G,D,x,y)==(x&y) for x in E for y in A)
            assert run(F,G,D,3,1)^run(F,G,D,one^3,1)^1==12
        if name in ('axes','rival'):assert W==E and not any(tally)
        print(n,name,'unit columns',W,'diagonal/reuse/complement/swap failures',tally)
    return dict(rows=R,modes=res)
if __name__=='__main__':put('routing',dict(six=check(small),eight=check(big)))

def omissions():
    A=table(big); E=axes(8); U=list(map(H,E))
    expected={}
    for name,V,W in [('cube',E,E),('dense',U,U),('split',[62,61]+E[2:],[2,1,7,11,19,35,64,128])]:
        wrong=[]
        for skip in range(9):
            first=[];second=[]
            for x in E:
                p,q=x,0
                for i,(v,w) in enumerate(zip(V,W)):
                    if i!=skip and polar(A,v,p)^polar(A,w,q):p^=v;q^=w
                first.append(p);second.append(q)
            if skip==8:assert second==list(big)
            if any(polar(A,E[j],second[i])!=polar(A,E[i],second[j]) for i,j in combinations(range(8),2)):
                wrong.append(skip)
            for tag,xs in [('a',first),('d',second)]:
                for i in range(8):expected[f'{name}skip{skip}{tag}{i}']=[x>>i&1 for x in xs]
        print('Nonreciprocal omissions',name,wrong)
        assert bool(wrong)==(name=='split')
    return expected
