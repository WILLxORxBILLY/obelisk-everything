"""Exact counts of constant-margin parity records. Standard library Python 3.9+."""
from math import comb, exp, log
from functools import lru_cache

def profile(N,cap=None):
    """Returns list indexed by q. Items count (even,even), (odd,even), (odd,odd) in equality coordinates."""
    assert N>=1
    if cap is None: cap=N+1
    powers=[i**N for i in range(cap+2)]
    @lru_cache(None)
    def words(h,odd,deriv=False):
        # h named nonempty boxes, each even or each odd.
        # deriv replaces one C by S or one S by cosh. It also divides by h.
        if not h or (N+deriv)%2 != (h%2 if odd else 0): return 0
        if N+deriv < (h if odd else 2*h): return 0
        stride=2 if odd else 1
        s=0
        choose=1
        M=h if odd else 2*h
        for j in range(0,(h-1)//stride+1):
            a=h-stride*j
            term=choose*powers[a]
            if deriv: term*=a
            s+= -term if j%2 else term
            choose=choose*(M-j)//(j+1)
        divisor=(1<<(h-1))*(h if deriv else 1)
        val,rem=divmod(s,divisor)
        assert not rem and val>=0
        return val
    A=lambda k:words(k,False)
    B=lambda k:words(k,True)
    D=lambda k:words(k,False,True)
    H=lambda k:words(k,True,True)
    vals=[[0,0,0] for _ in range(cap+1)]
    def add(cost,j,w):
        if cost<=cap and w:
            val,rem=divmod(w,f)
            assert rem==0
            vals[cost][j]+=val
    f=1
    for k in range(cap+1):
        if k: f*=k
        add(k,2,B(k)**2)
        if N%2:
            add(k+2,0,D(k+1)**2)
        else:
            add(k,0,A(k)**2)
            add(k+1,0,2*A(k)*A(k+1))
            add(k+2,0,A(k+1)**2)
            add(k,1,A(k)*B(k))
            add(k+1,1,A(k)*(H(k+1)-B(k) if k%2==0 else B(k+1)))
    for q in range(1,cap+1):
        vals[q]=[a+b for a,b in zip(vals[q-1],vals[q])]
    return vals

def letter(triple):
    chars='EMO'
    return ''.join(c for c,w in zip(chars,triple) if w==max(triple))

def bisect(f,lo,hi):
    assert f(lo)<0<f(hi)
    for _ in range(80):
        x=(lo+hi)/2
        if f(x)>0: hi=x
        else: lo=x
    return (lo+hi)/2

XI=bisect(lambda x:x+log(x)-2*log(1+x),1,2)

def thresholds(N):
    x=lambda q:2*q*exp(-N/q)
    if N%2:
        v=bisect(lambda q:2*x(q)-log(q),2,2*N)
        w=x(v)
        L=N/v
        shift=((4+3*L)*w+(1-L)*w*w-1)/(2*w*(1+L)-1)
        window=None
    else:
        v=bisect(lambda q:x(q)-N/q+log(2),2,2*N)
        w=x(v)
        L=N/v
        shift=(L/2+(1+1.5*L)*w+(1-L/2)*w*w)/(L+w*(1+L))
        t=bisect(lambda q:x(q)-XI,1,2*N)
        L=N/t
        B=-L/2*(XI**2-XI)-(1-XI)/(1+XI)*((1+L)*XI-L/2)-XI**2/(1+XI)**2
        z=B/((1+L)*(1+XI**2)/(1+XI))
        window=(t,t+z)
    return window,(v,v+shift)

def summarize(N,cap=None):
    vals=profile(N,cap)
    mismatches=[(q,letter(vals[q])) for q in range(3,len(vals)) if (N-q)%2]
    main=[(q,letter(vals[q])) for q in range(3,len(vals)) if (N-q)%2==0]
    assert all(r=='O' for q,r in main),(N,main)
    if N%2: assert all(t in ('O','E','EO') for _,t in mismatches)
    labels=[t for q,t in mismatches]
    assert labels==sorted(labels,key=lambda a:['E','EM','M','EO','MO','O'].index(a)),(N,labels)
    last=lambda pred:max([q for q,t in mismatches if pred(t)],default=None)
    w,v=thresholds(N)
    fmt=lambda pair:[round(z,6) for z in pair] if pair else None
    return dict(side=N,through=len(vals)-1,last_E=last(lambda t:t=='E'),
        last_non_O=last(lambda t:t!='O'),ties=[q for q,t in mismatches if len(t)>1],
        early=fmt(w),terminal=fmt(v))

if __name__=='__main__':
    import sys
    for a in sys.argv[1:]:
        print(summarize(int(a)),flush=True)
