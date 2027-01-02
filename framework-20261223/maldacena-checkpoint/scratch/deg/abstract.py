# abstract act programs: x with answers l_1..l_m to fixed things f_1..f_m (Gram constants c); things = alpha(l) x + sum_i sigma_i(l) f_i, as truth tables over m variables
import itertools, random
from mcsat import mc
class W:
    def __init__(s,m,c): s.m=m; s.c=c; s.R=1<<m; s.l=[[ (r>>i)&1 for r in range(s.R)] for i in range(m)]
    def x(s): return ([1]*s.R,[[0]*s.R for _ in range(s.m)])
    def f(s,i): return ([0]*s.R,[[1 if j==i else 0]*s.R for j in range(s.m)])
    def G(s,u,v):
        au,su=u; av,sv=v; out=[0]*s.R
        for r in range(s.R):
            t=0
            for i in range(s.m):
                t^=(au[r]&sv[i][r]&s.l[i][r])^(av[r]&su[i][r]&s.l[i][r])
                for j in range(s.m):
                    if s.c[i][j]: t^=su[i][r]&sv[j][r]
            out[r]=t
        return out
    def turn(s,a,t):
        b=s.G(a,t); (aa,sa),(at,st)=a,t
        return ([at[r]^(b[r]&aa[r]) for r in range(s.R)],[[st[i][r]^(b[r]&sa[i][r]) for r in range(s.R)] for i in range(s.m)])
def randgram(m,rng):
    c=[[0]*m for _ in range(m)]
    for i,j in itertools.combinations(range(m),2): c[i][j]=c[j][i]=rng.randint(0,1)
    return c
def deg(tt,m):
    a=tt[:]
    for i in range(m):
        for r in range(1<<m):
            if r>>i&1: a[r]^=a[r^(1<<i)]
    return max((bin(r).count('1') for r in range(1<<m) if a[r]),default=-1)
if __name__=="__main__":
    import sys; rng=random.Random(int(sys.argv[1])); worst={}
    # 1. chains: u_i = T_{u_{i-1}}(f_i), read against f_{k+1}
    for k in (2,3,4):
        m=k+1; best=0
        for trial in range(6):
            w=W(m,randgram(m,rng)); u=w.x()
            for i in range(k): u=w.turn(u,w.f(i))
            tt=w.G(u,w.f(k)); M=mc(tt,m,8); best=max(best,M)
        print(f"chain of {k} turns, read once (acts {k+1}, {m} answers): largest exact register count over 6 random tables: {best}",flush=True)
