import sys, pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from check import *
def hom(i,j):
    t=M[i][i]
    return [0,i,j,M[i][j],t,M[t][i],M[t][j],M[t][M[i][j]]]
maps=[h for h in (hom(i,j) for i,j in product(G,repeat=2))
      if all(h[M[x][y]]==M[h[x]][h[y]] for x,y in product(Q,repeat=2))]
assert len(maps)==112 and len({tuple(h) for h in maps})==112
print('image orders',sorted(Counter(len(set(h)) for h in maps).items()))
for n in range(8):
    f=triple(n)
    sums=[0,0,0,0]
    for h in maps:
        z=[(k,h[a],h[b],h[c]) for k,a,b,c in Z]
        assert closed(z)
        s=1-2*(evalz(f,z)//4)
        if len(set(h))<8:
            assert s==1
            sums[0]+=s
        else:sums[1]+=s
        for t in G:
            if all(M[t][g]==M[g][t] for g in h):
                w=sum(k*(-lift(n,t,a,b,c)+lift(n,a,t,b,c)-lift(n,a,b,t,c)+lift(n,a,b,c,t)) for k,a,b,c in z)%8
                sums[2]+=1-2*(w//4);sums[3]+=1
    assert sums[0]==16 and sums[3]==640
    weight=sum(evalz(f,z)//4 for z in cycles)
    assert sum(sums[:2])==16*(7-3*weight)
    assert sums[2]==16*(40-6*weight)
    print('class',n,'graph weight',weight,'wall',(sums[0]+sums[1])//16,'bulk',sums[2]//16)
