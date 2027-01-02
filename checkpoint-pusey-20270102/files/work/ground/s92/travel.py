import random
random.seed(170)
# only the register's rule: a meaning is a set of places, + is symmetric difference, other = share an odd number, turn of m by a = m + a if other
other=lambda m,a: len(m&a)%2==1
turn=lambda m,a: m^a if other(m,a) else m
N=80
even=[frozenset((i,i+1)) for i in range(0,N-1,2)]; odd=[frozenset((i,i+1)) for i in range(1,N-1,2)]
for m in (frozenset((40,41)),frozenset((40,46)),frozenset((40,45)),frozenset((41,46)),frozenset((41,45)),frozenset((40,43,45,50))):
    x=m; path=[sorted(x)]
    for t in range(8):
        for a in (even if t%2==0 else odd): x=turn(x,a)
        path.append(sorted(x))
    print(path)
# marks on places: wave law
f=[random.random() for _ in range(N)]; F=[f[:]]
for t in range(20):
    g=F[-1][:]
    for i in range(t%2,N-1,2): g[i],g[i+1]=g[i+1],g[i]
    F.append(g)
print('largest error of F(t+1,x)+F(t-1,x)=F(t,x-1)+F(t,x+1):',max(abs(F[t+1][x]+F[t-1][x]-F[t][x-1]-F[t][x+1]) for t in range(1,19) for x in range(25,55)))
