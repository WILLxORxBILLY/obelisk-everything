# R3's records, run with bare F18 turns in F2^(2n) (items e_i, things y = any vector), all y, n = 1..7
import itertools
def B(n,u,v): m=(1<<n)-1; return bin(((u>>n)&(v&m))^((v>>n)&(u&m))).count('1')&1
def turn(n,a,x): return x^a if B(n,a,x) else x
def Q(n,h,y):
    x=y
    for c in h: x=turn(n,y,turn(n,1<<c,x))
    return B(n,y,x)
def ruler(k): return [] if k==0 else ruler(k-1)+[k-1]+ruler(k-1)
for n in range(1,8):
    g=ruler(n-1)+[n-1]; h=g+g; ys=range(1<<2*n) if n<=4 else range(0,1<<2*n,97)
    print(n,len(h),all(Q(n,h,y)==int(all(B(n,1<<i,y) for i in range(n))) for y in ys))
