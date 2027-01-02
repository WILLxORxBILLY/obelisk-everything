import itertools, random
from base import *
# N1,N2 and "nothing"
for r in (1,2,3):
    N,b=tab(r); d=D([1]*N,b); print(r,'start D(0)=',d[0],'others all 0:',set(d[1:])=={0})
    ok=True; zero=set()
    for z in range(1,N):
        add=[0]*N
        for s in range(N):
            if b[z][s]: add[s^z]+=1
        T=sum(add)
        for y in range(1,N):
            o=sum(add[s]*b[s][y] for s in range(N)); ok&= (o==T if y==z else 2*o==T)
        zero.add((sum(add[s]*b[s][0] for s in range(N)),T))
    print('  N2 for y != nothing:',ok,'| y = nothing: (others, of) =',zero)
    # start WITHOUT nothing
    d=D([0]+[1]*(N-1),b); print('  start without "nothing": D on y!=0 =',set(d[1:]),'-> yes everywhere:',len(yes([0]+[1]*(N-1),b)),'of',N-1)
# N4: general traces of start-on-start acts, bare simulation with lists
N,b=tab(1); nm='0abc'
def run(h,R=None):
    R=list(range(N)) if R is None else list(R)
    for u,v in h:
        assert u in R and v in R and b[u][v]; R.append(u^v)
    return R
def ys(R): return ''.join(nm[y] for y in range(N) if 2*sum(b[s][y] for s in R)>len(R))
h1=[(1,2)]; h2=[(1,3)]
print('N4: h=(a turns b):',ys(run(h1)),'| h2=(a turns c):',ys(run(h2)),'| h then h2:',ys(run(h1+h2)))
# how often does union fail for random act lists
rnd=random.Random(3)
for r in (1,2):
    N,b=tab(r); P=[(u,v) for u in range(N) for v in range(N) if b[u][v]]; f=0; lost=0
    for _ in range(4000):
        a=[1]*N; c=[1]*N; e=[1]*N
        for w,k in ((a,rnd.randint(1,5)),(c,rnd.randint(1,5))):
            for _ in range(k):
                u,v=rnd.choice(P); w[u^v]+=1; e[u^v]+=1
        f+= yes(e,b)!=yes(a,b)|yes(c,b); lost+= not yes(a,b)|yes(c,b) <= yes(e,b)
    print(r,'pair(s): random act lists, union fails',f,'of 4000; something remembered is lost in',lost)
