"""Exact variable-clock sector, obstructions and noisy uniform-cutoff counterexamples."""
from boxes import F, mixture, save, load, indices, transform, lcm, ops, perm
from itertools import product
import json, sys

def odd(m,high=True):
    assert isinstance(m,int) and m>=2
    p=2*m-1
    w=[]
    for i in range(m):
        h=2*i+1
        j=2*((i+(1 if high else -1))%m)
        a=''.join('+' if t==h%p or t==j!=0 else '-' for t in range(p))
        c=('+-'*m)[:p]
        b=''.join(('-' if x=='+' else '+') if t<h else x for t,x in enumerate(c))
        w.append([F(1,m),a,c,b])
    return w

def filler(b=0,c=0,all_alt=False):
    assert abs(b)+abs(c)<=1
    return [[F(1+b*i+c*j,4),a if all_alt else '++',d,'+-']
            for (i,a),(j,d) in product([(1,'+-'),(-1,'-+')],repeat=2)
            if 1+b*i+c*j>0]

def evaluate(z):
    assert sum(u for u,_ in z)==1
    y=[F(0)]*10
    for u,w in z:
        e=mixture(w)
        assert u>0 and all(t==e[0] for t in e[10:])
        y=[a+u*t for a,t in zip(y,e)]
    return y

def data(r,k,b=None,H=None):
    b=-k if b is None else b
    c=-r if H is None else 1-2*H
    return [k,b,c,2*r-1,1-4*r,2*r-1,2*r-b,-2*r-c,-2*r-b,r-2*k]

def marker(y):
    k,b,c,d,_,e,f,g,j,_=y
    r=(1+e)/2; q=(r+k)/2; alpha=-(c+g)/2-(1+d)/2+(f-j)/4
    H=(1-c)/2
    if q<0 or (not q and alpha>0):
        return dict(status='no',q=q,alpha=alpha,H=H)
    n=max(0,alpha//q) if q else 0
    L=(2*n+1)*alpha-n*(n+1)*q
    return dict(status='no' if H<L else 'passes',q=q,alpha=alpha,H=H,n=n,L=L,
                order=max(1,2*(-(-alpha//q))-1) if q else 1,
                seeds=max(1,-(-L//q)) if q else 1)

def decide(r,k,b=None,H=None,expand=False):
    # Exact on 35678. Extras 4 and 9 certified together for high default inputs.
    r=F(r); k=F(k); full=b is None and H is None
    b=-k if b is None else F(b)
    H=(1+r)/2 if H is None else F(H)
    assert 0<r<=F(1,3) and -r<=k<=0 and 3*k<=b<=-k and 0<=H<=(1+r)/2
    y=data(r,k,b,H)
    v=marker(y)
    T=list(range(10)) if full else indices('35678')
    v['input']=[a if j in T else None for j,a in enumerate(y)]
    if v['status']=='no':return v
    n=v['n']; q=v['q']; L=v['L']
    z=F(1) if k==0 else (b-3*k)/(-4*k)
    rem=1-2*L+r
    weights=[n*((n+1)*q-r),(n+1)*(r-n*q)]
    mass=[(2*i-1)*a for i,a in enumerate(weights,n)]
    assert min(*mass,rem)>=0 and sum(mass)+rem==1
    c=1-2*(H-L)/rem if rem else 0
    assert 0<=c<=1
    v.update(status='yes',oddMass=mass,high=z,fillerMass=rem,fillerCB=c,
             cutoff=2*(2*n-1)*(2*n+1))
    if expand:
        plans=[(a*w,odd(i,hi)) for i,a in enumerate(mass,n)
               for w,hi in ((z,True),(1-z,False)) if a*w]
        if rem:plans.append((rem,filler(c=c)))
        t=evaluate(plans)
        assert all(t[i]==y[i] for i in T)
        v.update(plans=plans,orderUsed=lcm(*(len(w[0][1]) for _,w in plans)))
    return v

def noisy(m):
    eps=F(1,10);r=F(1,2*m-1);q=r/m
    u=F(1,3)-eps*r;v=1-u-eps
    return [(eps,odd(m)),(u,[[1,'+','-','+']]),(v,filler(2*eps*q/v,0,True))]

def tests():
    masks=load('coverage')['masks'];base=set(indices('35678'))
    sweep={}
    for key in masks:
        for t in ops:
            if base<={perm(t)[j] for j in indices(key)}:
                sweep[key]=t;break
    assert len(sweep)==11
    print('Variable periods:',*sweep)
    rows={}
    for m in range(2,26):
        p=2*m-1;r=F(1,p);q=r/m;k=2*q-r
        out=decide(r,k,expand=True)
        assert out['order']==out['orderUsed']==p and out['seeds']==m*m
        lo=decide(r,k,3*k,expand=True)
        assert lo['orderUsed']==p
        plans=noisy(m)
        y=evaluate(plans);t=marker(y);e=F(1,10);d=F(1,3)
        assert y==[-d+2*e*q,d,-d,-d,-d+2*e*(1-3*r),-d,d,-d,d-4*e*r,-d+2*e*(r-k)]
        assert t['order']==p and t['seeds']==m*m and max(map(abs,y))==d
        assert all(abs(x)<1 for x in out['input']) or m==2
        if m<=12:
            rows[m]=dict(pure=out,floor=y,stats=t,mix=plans,low=lo)
    print('All lags, two orientations of A, noisy controls and minimum order m=2..25')
    counts={'no':0,'yes':0}
    for den in range(3,24):
        for j in range(1,den//3+1):
            for i in range(j+1):
                r,k=F(j,den),F(-i,den)
                for b,H in [(None,None),(k,(1+r)/2),(3*k,F(1,3)),(-k,F(1,4))]:
                    v=decide(r,k,b,H,True)
                    counts[v['status']]+=1
                    if v['status']=='yes':assert v['cutoff']%v['orderUsed']==0
    print('Variable sector',counts)
    cases=[decide(r,k,expand=True) for r,k in [('1/5','-1/15'),('3/20','-9/140'),('1/7','-1/21'),('1/5','-1/10'),('1/6','-1/6')]]
    assert [v['status'] for v in cases]==['yes','yes','yes','no','no']
    save('clock',dict(rows=rows,sweep=sweep,cases=cases))
if __name__=='__main__':
    if len(sys.argv)==1:tests()
    else:print(json.dumps(decide(*json.loads(sys.argv[1]),expand='--expand' in sys.argv),default=str))
