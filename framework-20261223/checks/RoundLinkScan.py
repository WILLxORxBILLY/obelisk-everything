"""A start with room where rings go round links (CHAIN step 354). Alone. Agent-written, Jan 1, 2027.
The start: the points of Ellis's net of cut cubes (each cube cut in five cells), closed, side 4, 64 points. Two are other if they are next to each other. A point with an even sum has 18 neighbours, one with an odd sum 6. A link along an edge has four places round it, a link across a face six.
1. Made things that mean one point, exactly, to depth 2; the number of things of each depth; and the rings at a link by depth from the law of step 330, with links of depth 3.
2. That law takes all things of one depth to be held alike. Is a link between two things that each mean one point held as often as others? Its part among all things of depth 3, and among the parts of depth 3 of things of depth 4 to 12 by lot.
3. Whole pasts by lot: 600 things for each depth from 9 to 12, links of depth 1. How often a start link is held, how often a link has a ring with one twin on every link, and the same worked out from the first: one twin alone with 2 p (1 - p). Things are drawn evenly: depth 3 from the full list of depth 0 to 2, then both makers from the depth just before. Fixed seeds."""
import sys, math, numpy as np
from multiprocessing import Pool
def start():
    s=4; pts=[(x,y,z) for x in range(s) for y in range(s) for z in range(s)]; ix={p:i for i,p in enumerate(pts)}; V=64; ev=[sum(p)%2==0 for p in pts]
    N=[]
    for p in pts:
        o=set()
        for d in [(a,b,c) for a in (-1,0,1) for b in (-1,0,1) for c in (-1,0,1)]:
            k=sum(map(abs,d))
            if k==1 or (k==2 and sum(p)%2==0): o.add(ix[tuple((u+v)%s for u,v in zip(p,d))])
        N.append(sorted(o))
    adj=np.array([sum(1<<q for q in n) for n in N],dtype=np.uint64); one=np.uint64(1)
    def around(m):
        r=np.zeros(len(m),np.uint64)
        for p in range(V): r^=np.where((m>>np.uint64(p))&one,adj[p],np.uint64(0))
        return r
    oth=lambda a,b:(np.bitwise_count(a&b)&1).astype(bool)
    # the full list to depth 2
    mean=[one<<np.uint64(p) for p in range(V)]; mk=[(-1,-1)]*V
    d1=[(p,q) for p in range(V) for q in N[p]]; mean+=[mean[p]^mean[q] for p,q in d1]; mk+=d1; n1=len(mean); m=np.array(mean,np.uint64); a=around(m)
    I,J=np.nonzero(oth(a[:,None],m[None,:])); w=(I>=V)|(J>=V); I,J=I[w],J[w]; mean=np.concatenate([m,m[I]^m[J]]); M1=np.concatenate([np.full(V,-1),[p for p,_ in d1],I]); M2=np.concatenate([np.full(V,-1),[q for _,q in d1],J]); A0=around(mean); n2=len(mean)
    return locals()
def lot(seed):
    globals().update(start()); rng=np.random.default_rng(seed); globals().update(rng=rng)
    S=1<<19; pool=[]; 
    def draw(ma,ar,need):
        L=len(ma); u=[];v=[];k=0
        while k<S:
            x=rng.integers(L,size=S); y=rng.integers(L,size=S); g=oth(ar[x],ma[y])
            if need is not None: g&=(x>=need)|(y>=need)
            u.append(x[g]); v.append(y[g]); k+=int(g.sum())
        u=np.concatenate(u)[:S]; v=np.concatenate(v)[:S]; m=ma[u]^ma[v]; return u,v,m,around(m)
    cur=draw(mean,A0,n1); pool.append(cur); part=[]
    link={int((one<<np.uint64(p))^(one<<np.uint64(q))):(ev[p]==ev[q]) for p in range(V) for q in N[p]}; keys=np.array(sorted(link),np.uint64); isl=lambda m:np.isin(m,keys)
    base3=isl(cur[2]); single=np.array([1<<p for p in range(V)],np.uint64)
    # links [C, D] of depth 3 where C and D each mean one point
    def pl(u,v): return np.isin(mean[u],single)&np.isin(mean[v],single)
    g3=pl(cur[0],cur[1]); low=np.arange(S); rows=[('3',g3.mean())]
    for d in range(4,13): cur=draw(cur[2],cur[3],None); pool.append(cur)
    # how often is a part of depth 3, in a thing of depth 4, 5, .. 12, such a link? follow lines of makers down
    for top in (4,5,6,8,12):
        x=rng.integers(S,size=S*4); 
        for d in range(top,3,-1): u,v=pool[d-3][0],pool[d-3][1]; c=rng.random(len(x))<.5; x=np.where(c,u[x],v[x])
        rows.append((str(top),g3[x].mean()))
    res=[[b for _,b in rows]]
    # rings of start links in whole pasts of depth n
    ring=lambda p,q:[c for c in N[p] if c in N[q]]
    def cyc(r):
        o=[r[0]]; 
        while len(o)<len(r): o.append(next(c for c in r if c not in o and c in N[o[-1]] and (len(o)<2 or True)))
        return o
    L=[(p,q) for p in range(V) for q in N[p] if p<q]; C=[cyc(ring(p,q)) for p,q in L]; E=[ev[p]==ev[q] for p,q in L]; assert all(o[-1] in N[o[0]] for o in C)
    for n in (9,10,11,12):
        hold=[];g=[];k=[];R=150
        for t in rng.integers(S,size=R):
            x=np.array([t])
            for d in range(n,3,-1): u,v=pool[d-3][0],pool[d-3][1]; x=np.concatenate([u[x],v[x]])
            x=np.concatenate([pool[0][0][x],pool[0][1][x]]); x=np.concatenate([x,M1[x[x>=n1]],M2[x[x>=n1]]]); x=x[(x>=V)&(x<n1)]; Z=np.zeros((V,V),int); Z[M1[x],M2[x]]=1; W=Z-Z.T; hold.append([Z[p,q] for p,q in d1]); r=[int(np.prod([W[c[i],c[(i+1)%len(c)]] for i in range(len(c))])) for c in C]; g.append(r)
        hold=np.array(hold,float).mean(0); ed=np.array([ev[p]==ev[q] for p,q in d1]); g=np.array(g); E_=np.array(E); pe,pf=hold[~ed].mean(),hold[ed].mean(); q=lambda p:2*p*(1-p)
        full=np.array([all(ev[c[i]]==ev[c[(i+1)%len(c)]] for i in range(len(c))) for c in C]); nf=np.array([sum(ev[c[i]]==ev[c[(i+1)%len(c)]] for i in range(len(c))) for c in C]); ln=np.array([len(c) for c in C]); pred=q(pf)**nf*q(pe)**(ln-nf)
        res.append([n,pe,pf,np.abs(g[:,~E_]).mean(),pred[~E_].mean(),np.abs(g[:,E_]).mean(),pred[E_].mean(),g.sum()/max(np.abs(g).sum(),1)])
    return res
def exact():
    g=start(); m,M1,M2,A0,n1,V,one,oth,ev=[g[k] for k in ('mean','M1','M2','A0','n1','V','one','oth','ev')]; single=[int((m[V:]==one<<np.uint64(p)).sum()) for p in range(V)]; u,cu=np.unique(m,return_counts=True); new=np.zeros(len(u)); w=np.searchsorted(u,m[n1:]); np.add.at(new,w,1.); al=cu.astype(float); ar=g['around'](u); tot=0.
    for i in range(0,len(u),1000): o=oth(ar[i:i+1000,None],u[None,:]); tot+=float(al[i:i+1000]@o@al-(al-new)[i:i+1000]@o@(al-new))
    e=next(p for p in range(V) if ev[p]); d=next(p for p in range(V) if not ev[p]); T=(1+single[e],1+single[d]); N3=tot; out=[]
    for n in range(28,37): x=2.**(n-3)/N3; q=2*(1-math.exp(-x))*math.exp(-x); out.append((n,float('%.2g'%(T[0]**4*q**4)),float('%.2g'%(T[0]**4*T[1]**2*q**6))))
    return (n1-V)/V,(len(m)-n1)/V,single[e],single[d],N3/V,out
if __name__=='__main__':
    with Pool(4) as P:
        x=P.apply_async(exact); o=P.map(lot,[354,355,356,357]); a=x.get()
    print('1. things for each point of depth 1:',a[0],', depth 2:',a[1],', depth 3: %.3g'%a[4],'; of depth 2 that mean one point: even',a[2],', odd',a[3]); print('   (depth of the past, rings at an edge link, rings at a face link)',a[5])
    m=np.mean([x[0] for x in o],0); print('2. links between two things that each mean one point, in 10,000 things of depth 3: in the full list, by lot',round(float(m[0])*1e4,2),'; among the parts of things of depth 4, 5, 6, 8, 12:',[round(float(v)*1e4,2) for v in m[1:]])
    print('3. (depth, start link held: edge, face; ring of single twins: edge, worked out, face, worked out; mean sign)')
    for k in range(1,5): print('  ',[round(float(v),4) for v in np.mean([x[k] for x in o],0)])
