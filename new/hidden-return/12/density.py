"""Orbit inequality, reciprocal criterion and explicit realizations."""
from sector import F,save,read,mixture
from math import lcm
import sys,json

def local(x):
    k,b,c,d,a,e,f,g,j,i=map(F,x)
    s=1+(a-d+f-j)/2
    gap=s-k
    z=gap/2+(c-g)/4
    return s,gap,z

def target(t):
    t=F(t)
    u=2*t*(1-t)
    return [t-2*t*t,0,u,(1-2*t)**2,2*t-1,1-4*t,-u,-u,u,2*t*(1-3*t)]
def decide(t):
    t=F(t);assert 0<t<F(1,4)
    p=1//t;x=target(t)
    assert local(x)==(t,2*t*t,t)
    obstruction=(p*t-1)*((p+1)*t-1)
    if obstruction<0:
        return dict(status='no',rate=t,window=p,product=obstruction,x=x)
    assert t==F(1,p)
    return dict(status='yes',rate=t,minimum=p if p%2 else 2*p,
                seedLower=p*p,window=p,product=0,x=x)

def law(p):
    period=p if p%2 else 2*p
    result=[]
    for initial in [1,-1]:
        X=[initial]
        for i in range(period):
            X.append(X[-1] if i%p==0 else -X[-1])
        assert X.pop()==initial
        for j in range(p):
            A=[1]*period
            seen=set()
            for i,v in enumerate(X):
                if i%p!=0 and v<0:
                    h=(i+1)%period
                    assert not {i,h}&seen
                    seen.update((i,h))
                    A[i]=1 if j<i%p else -1
                    A[h]=-A[i]
            B=[s*a for s,a in zip(X,A)]
            C=[-1 if i%p==0 else 1 for i in range(period)]
            for i in range(period):
                assert A[i-1]+A[i]+B[i]-B[i-1]==1-C[i-1]
                assert A[i-1]+A[i]>=0
            letters=lambda v:''.join('+' if a==1 else '-' for a in v)
            result.append([F(1,2*p),*map(letters,(A,C,B))])
    return result
def tests():
    demo=[]
    filler=[[F(1,4),'-+-++-+-',c,'++++----'] for c in ('++++++++','--------','+-+-+-+-','-+-+-+-+')]
    f=mixture(filler)
    assert local(f[:10])==(0,0,0) and all(q==0 for q in f[10:])
    save('filler',dict(rows=filler,x=f[:10]))
    for p in range(5,31):
        w=law(p)
        v=decide(F(1,p))
        y=mixture(w)
        assert len(w[0][1])==v['minimum']
        assert list(y[:10])==v['x'] and all(t==y[0] for t in y[10:])
        assert all(abs(t)<1 for t in y)
        n=v['minimum']
        for d in range(n):
            assert sum(prob*F(sum((a[i]==a[i-1]) and c[(i+d)%n]=='-' for i in range(n)),n)
                       for prob,a,c,b in w)==F(1,p*p)
        dilute=[(a+9*b)/10 for a,b in zip(y[:10],f[:10])]
        _,delta,z=local(dilute)
        assert 2*z==p*delta and max(map(abs,dilute))<=F(11,20)
        if p<=10:demo.append(dict(v,plans=w,points=2*n*len(w)))
    for i in range(5,10):demo.append(decide(F(2,2*i+1)))
    for i in range(5,101):
        for j in range(1,(i-1)//4+1):
            assert (decide(F(j,i))['status']=='yes')==(i%j==0)
    save('density',demo)
    print('Density criterion through denominator 100. Every lag and collision checked on p=5..30')
if __name__=='__main__':
    if len(sys.argv)==1:tests()
    else:
        r=decide(sys.argv[1])
        if '--expand' in sys.argv and r['status']=='yes':r['plans']=law(r['window'])
        print(json.dumps(r,default=str))
