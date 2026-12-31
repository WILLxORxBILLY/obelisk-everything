import sys, pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from check import *
def move(f,w,j,u,v):
    assert M[w[j]][w[j+1]]==M[u][v]
    W=w[:j]+(u,v)+w[j+2:]
    return W,((f[W]-f[w])%8 if j else 0)
def route(f,w,path):
    s=0
    for j,u,v in path:
        w,k=move(f,w,j,u,v);s+=k
    return w,s
for n in range(8):
    f=change(triple(n),{(i,j):(i*j+3*j*j*i)%8 for i,j in product(G,repeat=2)})
    for a,b,c in f:
        w=(a,b,c);p=M[a][b];q=M[b][c];d=M[p][c]
        l,x=route(f,w,[(0,p,0),(1,c,0),(0,d,0)])
        r,y=route(f,w,[(1,q,0),(0,d,0)])
        assert l==r==(d,0,0) and (x-y)%8==f[w]
print('route phases checked',8*16**3)
words=[[evalz(triple(n),z)//4 for z in cycles] for n in range(8)]
for D in range(1,12):
    n=min(sum(w) for w in product(range(D+1),repeat=4) if sum(sorted(w)[:2])>=D)
    assert n==D+2*((D+1)//2)
    W=[D//2]+[(D+1)//2]*3
    assert min(sum(w*(a^b) for a,b,w in zip(x,y,W)) for x,y in product(words,repeat=2) if x!=y)==D
print('optimal fixed schedules for distances 1 through 11')
for n in range(1,5):
    for js in __import__('itertools').combinations(range(4),n):
        assert len({tuple(w[i] for i in js) for w in words})==2**min(n,3)
print('all 15 nonempty record subsets')
