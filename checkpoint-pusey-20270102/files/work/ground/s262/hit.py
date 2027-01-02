import sys, itertools, collections, numpy as np; sys.path.insert(0,'/home/user/obelisk-everything/framework-20261223/checks'); sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/s258')
from link import W,links,go,width,sq,sg,T
s0={(0,0,0),(0,0,1),(0,-1,5),(-1,-1,3),(-1,-1,4),(-1,0,2)}
def groups(s,r2=4):
    L=sorted(s); g=list(range(len(L)))
    for a in range(len(L)):
        for b in range(a):
            if sq(L[a][0]-L[b][0],L[a][1]-L[b][1])<=r2: p,q=g[a],g[b]; g=[q if z==p else z for z in g]
    return [ {L[a] for a in range(len(L)) if g[a]==z} for z in set(g)]
c=collections.Counter(); miss=0
for i in range(6):
    for x in range(-14,15):
        for y in range(-14,15):
            if not (100<=sq(x,y)<=121): continue
            # does it come near?
            near=min(sq(x+n*W[i][0]-p[0],y+n*W[i][1]-p[1]) for n in range(25) for p in s0)
            if near>1: continue
            s=set(s0)|{(x,y,i)}; free=go
            for n in range(60): s=go(links(s))
            G=groups(s); body=[g for g in G if len(g)==6 and sum(W[z[2]][0] for z in g)==0 and sum(W[z[2]][1] for z in g)==0]
            k=tuple(sorted((len(g),round(sq(sum(W[z[2]][0] for z in g),sum(W[z[2]][1] for z in g))**.5/len(g),2)) for g in G))
            kind='body stays at its place' if body and s0<=s else 'body stays, moved' if body else 'breaks into '+str(k); c[kind]+=1
print(sum(c.values())); 
for k,v in c.most_common(): print(v,k)
# groups made of 7 things that end as body + one : go back
rng=np.random.default_rng(3); L=24
def beatd(D):
    for j in (0,1,2):
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for z in D: g=(z[0],z[1]) if z[c]%2==par else ((z[0]-W[j][0])%L,(z[1]-W[j][1])%L); at[g].append(z)
            N=set()
            for g in at.values():
                turn=sum(sg(z[2],j) for z in g)==0
                N|={(z[0],z[1],T[j][z[2]]) if turn else z for z in g}
            D=N
    return {((x+W[i][0])%L,(y+W[i][1])%L,i) for (x,y,i) in D}
b={(x+8,y+8,i) for x,y,i in s0}
for d in (.003,.01,.03):
    lives=[]
    for run in range(60):
        D={(x,y,i) for x in range(L) for y in range(L) for i in range(6) if rng.random()<d and sq(x-8,y-8)>9}|b; t=0; gone=0
        while t<600:
            D=beatd(D); t+=1
            gone=0 if b<=D else gone+1
            if gone>=12: break
        lives.append(t-gone if gone>=12 else 600)
    print('things for each place %.3f: body gone after beats, median %d longest %d'%(6*d,np.median(lives),max(lives)))
