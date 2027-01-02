from functools import cache
N=[1,2,6,30,270]
@cache
def cap(r,n,k):
    if not n or k<0:return 0
    if not r:return n
    return max(cap(r-1,t,k)+cap(r,n-t,k-1) for t in range(1,min(n,N[r-1])+1))
@cache
def target(r,k):
    if k<0:return 0
    if not r:return 1
    return sum(target(r-1,k-i) for i in range(N[r]//N[r-1]))
for r,n in enumerate(N):
    print(r,[(k,cap(r,n,k),target(r,k)) for k in range(2**r) if cap(r,n,k)!=target(r,k)])
