"""Others hold each other (CHAIN step 266). Agent-written, Dec 31, 2026.
At each place of the net of triangles one thing at most: 1 x, 2 y, 3 x + y. Two are other if both are there and are not the same. A link changes over what is at its two ends if the number of links with two others at their ends stays. The links act one after another, in an order drawn by chance.
1. Few things on a net without end, 400 rounds: with the count kept, and with every change allowed. 2. The bodies of steps 258 and 262, hit by one thing: into what do they part? 3. A lump of 127 things with the greatest count, on a ring net of 48 by 48, with a gas: 8,000 rounds. 4. The same with every change allowed. 5. Triples far apart, with some single things: do lumps come about? 6. For comparison: the number of links with two alike at their ends is kept in place of that. A round: each link once."""
import numpy as np, itertools, collections
from multiprocessing import Pool
W=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]; sq=lambda a,b:a*a-a*b+b*b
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
# the law of step 258
sg=lambda i,j:{1:1,5:1,2:-1,4:-1}.get((i-j)%6,0)            # way i along link j: +1, -1, or silent
T=[[{1:(j+2)%6,2:(j+1)%6,5:(j+4)%6,4:(j+5)%6}.get((i-j)%6,i) for i in range(6)] for j in range(3)]
for j in range(3):                                            # the turn by w=W[j]: a goes to a - (a.w) w
    for i in range(6): assert W[T[j][i]]==(W[i][0]-sg(i,j)*W[j][0],W[i][1]-sg(i,j)*W[j][1])
def links(st,order=(0,1,2)):
    for j in order:
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for (x,y,i) in st:
                k=(x,y); b=k if (k[c]-par)%2==0 else (x-W[j][0],y-W[j][1]); at[b].append((x,y,i))
            st={(x,y,T[j][i]) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
    return st
go=lambda st:{(x+W[i][0],y+W[i][1],i) for x,y,i in st}
width=lambda st:max(sq(a[0]-b[0],a[1]-b[1]) for a in st for b in st)**.5
def near(s,r2=4):
    L=sorted(s); g=list(range(len(L)))
    for a in range(len(L)):
        for b in range(a):
            if sq(L[a][0]-L[b][0],L[a][1]-L[b][1])<=r2: p,q=g[a],g[b]; g=[q if z==p else z for z in g]
    return [ {L[a] for a in range(len(L)) if g[a]==z} for z in set(g)]
WX=np.array([w[0] for w in W]); WY=np.array([w[1] for w in W]); SG=np.array([[sg(i,j) for i in range(6)] for j in range(3)]); TT=np.array(T)
L=48
def sets():
    """27 sets of links; in each no link touches a place next to an end of another, so they can act at one time"""
    R=[]
    for j in range(3):
        for a in range(3):
            for b in range(3):
                p=[(x,y) for x in range(a,L,3) for y in range(b,L,3)]; q=[((x+W[j][0])%L,(y+W[j][1])%L) for x,y in p]; n=lambda z,s:[((z[0]+W[i][0])%L)*L+(z[1]+W[i][1])%L for i in range(6) if i!=s]
                P=np.array([x*L+y for x,y in p]); Q=np.array([x*L+y for x,y in q]); A=np.array([n(z,j) for z in p]); B=np.array([n(z,j+3) for z in q]); ends=set(P)|set(Q); assert len(ends)==2*len(P) and not (set(A.ravel())|set(B.ravel()))&ends; R.append((P,Q,A,B))
    return R
def total(m): g=m.reshape(L,L); return int(sum(((g>0)&(h>0)&(g!=h)).sum() for h in (np.roll(g,(-W[i][0],-W[i][1]),(0,1)) for i in range(3))))
def sizes(m):
    g=m.reshape(L,L); left={(int(x),int(y)) for x,y in np.argwhere(g>0)}; R=[]
    while left:
        z=[left.pop()]; k=0
        while k<len(z):
            for w in W:
                r=((z[k][0]+w[0])%L,(z[k][1]+w[1])%L)
                if r in left: left.remove(r); z.append(r)
            k+=1
        R.append(len(z))
    return sorted(R,reverse=True)
def ring(a):
    kind,gas,free,seed=a; rng=np.random.default_rng([266,seed]); m=np.zeros((L,L),np.int8)
    if kind=='lump':
        for x in range(-7,8):
            for y in range(-7,8):
                if sq(x,y)<=36: m[24+x,24+y]=1+(x+y)%3
    else:
        for x in range(0,L,4):
            for y in range(0,L,4): m[x,y],m[x+1,y],m[x+1,y+1]=1,2,3
    e=(m==0)&(rng.random((L,L))<gas); m[e]=rng.integers(1,4,e.sum()); m=m.ravel(); SETS=sets(); c=total(m); out=[]; n=int((m>0).sum())
    for t in range(8001):
        if t in (0,100,1000,4000,8000): s=sizes(m); out.append('%d of %d'%(s[0],len(s)))
        for k in rng.permutation(27):
            P,Q,A,B=SETS[k]; u,v=m[P],m[Q]; go_=u!=v
            if not free:
                a_,b_=m[A],m[B]; U,V=u[:,None],v[:,None]; f=lambda s,z:((s>0)&(z>0)&(s!=z)).sum(1).astype(int); go_&=f(V,a_)+f(U,b_)==f(U,a_)+f(V,b_)
            m[P]=np.where(go_,v,u); m[Q]=np.where(go_,u,v)
    return kind,gas,free,n,c,total(m),out
if __name__=='__main__':
    rng=np.random.default_rng(1)
    for nm,D in (('two that are other',{(0,0):1,(1,0):2}),('two alike',{(0,0):1,(1,0):1}),('three, all other',{(0,0):1,(1,0):2,(1,1):3}),('four with five pairs',{(0,0):1,(1,0):2,(1,1):3,(2,1):1})):
        for free in (False,True):
            E=dict(D); c=count(E); n=0; mx=0
            for t in range(400): n+=sweep(E,rng,free); mx=max(mx,max(sq(a[0]-b[0],a[1]-b[1]) for a in E for b in E))
            print('1. %s, %s: count %d, then %d; changes %d; greatest width %.1f; groups at the end %d; the first now at %s'%(nm,'every change allowed' if free else 'count kept',c,count(E),n,mx**.5,len(groups(E)),min(E)))
    B={'pair':{(0,0,0),(0,0,1)},'three':{(0,0,0),(0,0,1),(0,1,1)},'five':{(0,0,0),(0,1,0),(0,1,1),(0,-1,0),(0,-1,1)},'six at rest':{(0,0,3),(0,0,4),(0,1,2),(1,0,5),(1,1,0),(1,1,1)}}
    for nm,s0 in B.items():
        c=collections.Counter(); ex={}
        for i in range(6):
            for x in range(-12,13):
                for y in range(-12,13):
                    if not 64<=sq(x,y)<=100 or (x,y,i) in s0: continue
                    s=set(s0)|{(x,y,i)}
                    for n in range(50): s=go(links(s))
                    G=near(s,9); k=tuple(sorted((len(g) if len({z[2] for z in g})>1 else 1 for g in G for _ in ([0] if len({z[2] for z in g})>1 else g)),reverse=True)); c[k]+=1; ex.setdefault(k,(x,y,i))
        print('2. %s, hit by one thing from %d sides: ends in groups of, how often: %s; one that parts it most: from %s'%(nm,sum(c.values()),dict(c.most_common()),ex[min(ex)]))
    J=[('lump',.01,False,1),('lump',.03,False,1),('lump',.03,False,2),('lump',.06,False,1),('lump',.1,False,1),('lump',.03,True,1),('triples',0,False,1),('triples',.02,False,1),('triples',.02,False,2),('triples',.05,False,1)]
    with Pool() as pool:
        for k,g,f,n,c,d,out in pool.imap(ring,J): print('%s %s, gas on %.2f of the free places, %s: %d things, count %d, then %d; largest group of how many, after 0, 100, 1000, 4000, 8000 rounds: %s'%('5.' if k=='triples' else '4.' if f else '3.',k,g,'every change allowed' if f else 'count kept',n,c,d,', '.join(out)))
    oth=lambda a,b:a!=0 and a==b
    for nm,D in (('two that are other',{(0,0):1,(1,0):2}),('two alike',{(0,0):1,(1,0):1}),('three alike',{(0,0):1,(1,0):1,(1,1):1}),('a lump of 37 alike',{(x,y):1 for x in range(-3,4) for y in range(-3,4) if sq(x,y)<=9})):
        E=dict(D); c=count(E); mx=0
        for t in range(400): sweep(E,rng); mx=max(mx,max(sq(a[0]-b[0],a[1]-b[1]) for a in E for b in E))
        print('6. the count of alike kept, %s: count %d, then %d; greatest width %.1f; groups at the end %d'%(nm,c,count(E),mx**.5,len(groups(E))))
