# Can "a silent maker changes nothing" be left out, if the two makers have no priority (t the same for both orders)? Same tests as scan.py.
import itertools, importlib.util, sys, io, contextlib
src=open('scan.py').read().split('for k in (2,3):')[0]; exec(src)
def comm(k,ns):
    good=[]; pairs=[(i,j) for i in range(k) for j in range(i,k)]
    for n in ns:
        S=[(D,m) for m in (2,3) for D in starts(k,n,m)]
        for vals in itertools.product(range(k),repeat=len(pairs)):
            t=[[0]*k for _ in range(k)]
            for (i,j),v in zip(pairs,vals): t[i][j]=t[j][i]=v
            if all(ok(k,n,t,D,m,1) for D,m in S): good.append((n,tuple(map(tuple,t))))
    return good
g=comm(2,[(0,1)]); print('2 answers, no priority of a maker:',g)
g=comm(3,[(0,1,2)]); print('3 answers, same both ways, no priority of a maker:',len(g),g[:8])
g=comm(3,[(0,2,1)]); print('3 answers, turned the other way, no priority of a maker:',len(g),g[:8])
# which answers are met at all, in those
for n,t in comm(3,[(0,1,2)])[:12]:
    print('  t(0,.)=',t[0],' t(1,1)=',t[1][1],' t(2,2)=',t[2][2],' t(1,2)=',t[1][2])
