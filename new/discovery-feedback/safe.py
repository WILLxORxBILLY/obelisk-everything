from world import *
from turn import decide
N=[sum(1<<j for j,t in enumerate(L) if len(t&g)==7) for g in L]
assert all(n.bit_count()==15 for n in N)
for v,m in hits.items():
    assert all((m&N[i]).bit_count()==1 for i in items(allS^m))
@cache
def neighbors(s):
    n=0
    for i in items(s):n|=N[i]
    return n
@cache
def options(s,h,f):
    z=[]
    for x in f:
        p=s&hits[x]
        if not p or x in h:continue
        if not (s^p)&~neighbors(p):z.append((-p.bit_count(),x))
    return tuple(x for _,x in sorted(z))
choices={}
@cache
def solve(s,h,f,t):
    if len(h)==16:return True
    if not decide(s,h,f,t):return False
    for x in options(s,h,f):
        p=s&hits[x]
        if (s==p or solve(s^p,h,f,t)) and solve(p,grow(h,x),f,t):
            choices[s,h,f,t]=x
            return True
    if t:
        for j,g in enumerate(moves(f)):
            if g!=f and solve(s,h,g,t-1):
                choices[s,h,f,t]=-j-1
                return True
    return False
if __name__=='__main__':
    for t in range(6,13):
        flag=solve(allS,empty,start,t)
        print(t,flag,solve.cache_info(),decide.cache_info(),flush=True)
        if flag:break
