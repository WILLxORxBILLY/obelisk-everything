"""Measure conditional live range on one simultaneous set of actually attained inputs."""
from audit import *
from physical import P
from parallel import *
def states(k,rev):
    z=[1,2]*(1<<k)
    for i,c in enumerate(T[k][::-1] if rev else T[k]):
        def step(a,x):return x^a if (((x&5)<<1|(x&10)>>1)&a).bit_count()%2 else x
        z=[step(int(c) if c.isdigit() else 1+(j>>(1+int(c=='y'))&1),x) for j,x in enumerate(z)]
        yield list(z)
def peak(w,X,n):
    R=columns(X,n)
    hi=2; seen=set()
    for off,op in enumerate(w):
        t=target(op[0]);v=R[t]
        if len(op)==3:
            a,b=R[op[1]],R[op[2]]
            sig=tuple(sorted({((v>>j&1)+2*(a>>j&1)+4*(b>>j&1)) for j in range(len(X))}))
            key=op[0]<0,sig
            if key not in seen:
                seen.add(key)
                for i,z in enumerate(states(2,key[0])):
                    h=len({z[s] for s in sig})
                    hi=max(h,hi)
                    if h==4:return h,off,i,sig
            R[t]^=a&b
        elif len(op)==2:R[t]^=R[op[1]]
        else:R[t]^=(1<<len(X))-1
    return hi
if __name__=='__main__':
    X=[q+(a<<56) for q in [0,1,10,69353063684157,3448637544685005,M-1] for a in [0,1,2,3,4,5,63]]
    e=peak(schedule('edge'),X,build('edge')[0])
    p=peak(P,[s+(a<<57) for s in (74,2059,2318,65807,73743) for a in [0,1,2,3,4,5,63]],79)
    assert e[:3]==(4,2,2) and p[:3]==(4,1,2)
    print('edge peak',e)
    print('physical peak',p)
