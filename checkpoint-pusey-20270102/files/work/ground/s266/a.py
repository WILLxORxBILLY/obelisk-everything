import numpy as np, itertools, collections, time
W=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]; sq=lambda a,b:a*a-a*b+b*b
# one thing at most at a place: 1 x, 2 y, 3 x+y; 0 nobody. Two are other if both are there and not the same
oth=lambda a,b:a!=0 and b!=0 and a!=b
def count(D): return sum(oth(m,D.get((p[0]+W[i][0],p[1]+W[i][1]),0)) for p,m in D.items() for i in range(3))
def around(D,p,skip): return [D.get((p[0]+w[0],p[1]+w[1]),0) for w in W if (p[0]+w[0],p[1]+w[1])!=skip]
def link(D,p,j,free=False):
    q=(p[0]+W[j][0],p[1]+W[j][1]); a,b=D.get(p,0),D.get(q,0)
    if a==b: return False
    A,B=around(D,p,q),around(D,q,p); d=sum(oth(b,z)-oth(a,z) for z in A)+sum(oth(a,z)-oth(b,z) for z in B)
    if d and not free: return False
    for r,v in ((p,b),(q,a)):
        if v: D[r]=v
        else: D.pop(r,None)
    return True
def groups(D):
    left=set(D); G=[]
    while left:
        g=[left.pop()]; k=0
        while k<len(g):
            for w in W:
                r=(g[k][0]+w[0],g[k][1]+w[1])
                if r in left: left.remove(r); g.append(r)
            k+=1
        G.append(g)
    return G
def sweep(D,rng,free=False):
    L=list({((p[0]-W[j][0]*e,p[1]-W[j][1]*e),j) for p in D for j in range(3) for e in (0,1)}); n=0
    for k in rng.permutation(len(L)): n+=link(D,*L[k],free)
    return n
if __name__=='__main__':
    rng=np.random.default_rng(1)
    for nm,D in (('two others',{(0,0):1,(1,0):2}),('two alike',{(0,0):1,(1,0):1}),('three others',{(0,0):1,(1,0):2,(1,1):3}),('four',{(0,0):1,(1,0):2,(1,1):3,(2,1):1})):
        for free in (False,True):
            E=dict(D); c=count(E); m=0; mx=0
            for t in range(400): m+=sweep(E,rng,free); mx=max(mx,max(sq(a[0]-b[0],a[1]-b[1]) for a in E for b in E))
            print(nm,'every swap' if free else 'count kept','count',c,'->',count(E),'swaps',m,'greatest width %.1f'%mx**.5,'groups',len(groups(E)),'now at',min(E))
    # a lump
    for frac in (0,.1,.3,.6):
        for free in (False,True):
            D={(x,y):1+(x+y)%3 for x in range(-7,8) for y in range(-7,8) if sq(x,y)<=36}; rn=np.random.default_rng(5); P=list(D)
            for p in P:
                if rn.random()<frac: D[p]=int(rn.integers(1,4))
            n=len(D); c=count(D); g=[]
            for t in range(301):
                if t%100==0: G=groups(D); g.append((max(map(len,G)),len(G)))
                sweep(D,rng,free)
            print('lump of',n,'mixed by',frac,'every swap' if free else 'count kept','count',c,'->',count(D),'largest group, groups at 0,100,200,300:',g)
