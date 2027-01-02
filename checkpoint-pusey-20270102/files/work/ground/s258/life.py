import numpy as np, collections
from link import W,sg,T,sq
rng=np.random.default_rng(3); L=24
def beatd(D):
    for j in (0,1,2):
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for z in D: g=(z[0],z[1]) if z[c]%2==par else ((z[0]-W[j][0])%L,(z[1]-W[j][1])%L); at[g].append(z)
            N={}
            for g in at.values():
                turn=sum(sg(z[2],j) for z in g)==0
                for z in g: N[(z[0],z[1],T[j][z[2]] if turn else z[2])]=D[z]
            D=N
    return {((x+W[i][0])%L,(y+W[i][1])%L,i):n for (x,y,i),n in D.items()}
near=lambda a,b: sq((a[0]-b[0]+L//2)%L-L//2,(a[1]-b[1]+L//2)%L-L//2)
for d in (0,.01,.03,.1):
    lives=[]
    for run in range(60 if d else 3):
        D={(x,y,i):0 for x in range(L) for y in range(L) for i in range(6) if rng.random()<d}; D[(5,5,0)]=1; D[(5,5,1)]=2; t=0
        while t<400:
            D=beatd(D); t+=1; p=[z for z in D if D[z]]
            if near(*p)>1: break
        lives.append(t)
    print('a pair in a crowd, seats filled by %.2f: things for each place %.2f, beats till the two are more than a link apart: median %d, longest %d (stopped at 400)'%(d,6*d,np.median(lives),max(lives)))
