"""Rational enclosures, word products and signed checks. No empirical selection of the parameter."""
from fractions import Fraction as F
from pathlib import Path
from math import isqrt
import csv,json
I=(1,0,0,1)
def step(m,s):
    a,b,c,d=m
    return (a+c,b+d,c,d) if s=='A' else (a,b,a+c,b+d)
def mat(w):
    m=I
    for s in w:m=step(m,s)
    return m
def mechanical(p,q):return ''.join("AB"[((i+1)*p)//q-i*p//q] for i in range(q))
def pairs():
    a,b=0,1
    for n in range(1,16):
        a,b=b,a+b
        if n>=4:yield n,2*a-b,a
def dec(x,up=False,d=46):
    t=x*10**d
    k=t.__ceil__() if up else t.__floor__()
    s=str(abs(k)).zfill(d+1)
    return ('-'if k<0 else '')+s[:-d]+'.'+s[-d:]
def bounds(lo,hi,d=46):
    assert lo<=hi
    return [dec(lo,False,d),dec(hi,True,d)]
def expbox(r,n):return (r[0]**n,r[1]**n) if n>=0 else (r[1]**n,r[0]**n)
def combine(x,y,i,j):
    return [a*b for a,b in zip(expbox(x,i),expbox(y,j))]
def solve():
    rows=[];A=[F(1,4),F(1)];R=[F(21,20),F(2)]
    for n,p,q in pairs():
        w=mechanical(p,q)
        a,b,c,d=mat(w);T=a+d
        assert a*d-b*c==1 and w.count('B')==p
        # (q+1)|q gamma-p|<1, with gamma=(3-sqrt(5))/2
        k=(3*q-2*p)*(q+1)
        assert (k-2)**2 < 5*(q*(q+1))**2 < (k+2)**2
        row=dict(n=n,p=p,q=q,T=str(T),word=w)
        rows.append(row)
        # T-1 <= rho <= T. Stronger: det normalised <= 1/(T-1)^2
        delta=F(1,(T-1)**2)
        assert delta<=F(1,9)
        z=[F(T-1),T/(1-4*delta)]
        if n>4:
            det=q*P-p*Q
            assert abs(det)==1
            # log Z = q log R - p log alpha
            ar=combine(old,z,-q*det,Q*det)
            rr=combine(old,z,-p*det,P*det)
            for box,v in [(A,ar),(R,rr)]:
                box[0]=max(box[0],v[0]);box[1]=min(box[1],v[1])
                assert box[0]<box[1]
            row.update(alpha=bounds(*A),R=bounds(*R))
        P,Q,old=p,q,z
    a,r=[list(map(F,bounds(*x))) for x in (A,R)]
    assert a[0]>F(749,1000) and a[1]<F(3,4) and r[1]<F(141,100)
    assert all(u-l<=F(2,10**46) for l,u in [a,r])
    return a,r,rows
def check():
    (a,A),(r,R),rows=solve()
    print('alpha',dec(a),dec(A));print('radius',dec(r),dec(R))
    assert R**2<3*a
    summary=[];prev={'':I};nt=0
    with open('data/words.csv','w') as f:
        t=csv.writer(f,lineterminator='\n')
        t.writerow(['word','ones','11','12','21','22'])
        for k in range(15):
            if k:prev={w+s:step(m,s)for w,m in prev.items()for s in 'AB'}
            lo=[a**p/R**k for p in range(k+1)]
            hi=[A**p/r**k for p in range(k+1)]
            best={}
            for w,(x,y,z,d) in prev.items():
                p=w.count('B');T=x+d
                assert x*d-z*y==1
                assert (x+z)*lo[p]<=R and (x+y)*lo[p]<=R/a
                if k:
                    assert x*hi[p]<1 and d*hi[p]<1
                    assert hi[p]*T<1+hi[p]**2 and hi[p]<1
                t.writerow([w,p,x,y,z,d]);nt+=1
                if p not in best or T>best[p][0]:best[p]=T,w
            if not k:continue
            scores=[]
            for p,(T,w)in best.items():
                K=10**48;v=isqrt((T*T-4)*K*K)
                b=F(T*K+v,2*K)
                scores.append((lo[p]*b,hi[p]*(b+F(1,2*K)),w))
            l,h,w=max(scores)
            assert all(y<l for _,y,s in scores if s!=w)
            summary.append(dict(q=k,word=w,loss=bounds(1-h,1-l,32)))
    # Use characteristic polynomial near root 1 to bound 1-rho(M)
    # for successively longer Fibonacci words without double cancellation.
    for row in rows:
        p,q,T=row['p'],row['q'],int(row['T'])
        if q>130:continue
        lo=a**p/R**q;hi=A**p/r**q
        J=10**60
        v=isqrt((T*T-4)*J*J)
        b=F(T*J+v,2*J)
        loss=1-hi*(b+F(1,2*J)),1-lo*b
        if loss[0]>0:row['loss']=bounds(*loss,54)
    def first(w):
        return [mat(w)[0]*t**w.count("B")/s**len(w) for t,s in [(a,R),(A,r)]]
    probes={w:bounds(*(F(1,2)+z/8 for z in first(w)))for w in ('','A','B','AB','BA','AAB','ABA','BAA')}
    assert F(probes['BA'][0])>F(probes['AB'][1])
    Path('data/exact.json').write_text(json.dumps(dict(alpha=bounds(a,A),R=bounds(r,R),answer=probes,blocks=summary,fibonacci=rows),indent=2)+'\n')
    print(nt,'words, all nonempty products certified strictly stable through length 14')
    print('Fibonacci brackets',len(rows),'last length',rows[-1]['q'])
    print('BA minus AB',bounds(a/(8*R**2),A/(8*r**2),18))
if __name__=='__main__':check()
