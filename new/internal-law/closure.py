"""Support conservation and exact joint count. No random sampling."""
from factor import *
from native import schedule
from math import factorial
def spread():
    checks=0
    seen={}
    for c in PREP:
        pairs=set()
        for s in (1,-1):
            X=prepare(c)
            states=[]
            for t in range(6):
                M=gram(X)
                assert rank(M)==4
                groups=[]
                schedule(X,s,None,groups)
                p,q,r=groups
                L,R=policy(M,s)[1]
                assert (L,R)==(B(q,p),B(q,r))
                x=X[1]
                pairs.add(((x,0,0),edges(M)))
                A,D=L*x,R*x
                assert (A,D)==(B(q,p)*x,B(q,r)*x)
                Y=turn(X,*step(M,s))
                assert ((A^D,A)if s==1 else (D,A^D))==tuple(t*x for t in policy(gram(Y),s)[1])
                states.append(emit(X,s));X=Y
            for u in states:
                for v in states:
                    assert [a==b for a,b in zip(u,v)]==[local(*a)==local(*b)for a,b in zip(u,v)]
                    checks+=1
        assert len(pairs)==3 and len({x for x,_ in pairs})==1
        seen[c]=sorted(pairs)
    # Independent check of the stabilizer count using the actual bank.
    # Isometries fixing six independent grades are determined by images of two complements.
    for c in PREP:
        X=prepare(c)
        a=next(x for x in E if rank(X+(x,))==7)
        b=next(x for x in E if rank(X+(a,x))==8)
        def candidates(z):return [v for v in range(256)if all(B(x,v)==B(x,z)for x in X)]
        stab=sum(B(i,j)==B(a,b)for i in candidates(a)for j in candidates(b))
        assert stab==8
    Sp=1
    for d in [8,6,4,2]:Sp*=((1<<d)-1)*(1<<(d-1))
    per=255*128*63*32*15*6
    assert per*stab==Sp
    total=3*factorial(6)//2*per
    fixed=total*2//3//255
    active=total//6//32640
    assert fixed*255+active*32640*2==total
    counts=[total,fixed,active]
    bits=[(t-1).bit_length()for t in counts]
    assert bits==[43,34,25]
    print('Joint, given constant code, given active code',counts,'bits',bits,'support checks',checks)
    save('closure',dict(counts=counts,bits=bits,stab=stab,checks=checks,collision=seen))
if __name__=='__main__':spread()
