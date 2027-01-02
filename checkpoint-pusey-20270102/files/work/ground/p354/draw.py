"""scratch: start = points of the net of cut cubes, side 4, next to = other. Things drawn evenly: depth 3 from the full list of depth 0 to 2, then both makers of the depth just before."""
import sys, math, time; import numpy as np; from collections import defaultdict
seed=int(sys.argv[1]); rng=np.random.default_rng(seed); t0=time.time(); s=4; pts=[(x,y,z) for x in range(s) for y in range(s) for z in range(s)]; ix={p:i for i,p in enumerate(pts)}; V=64; ev=[sum(p)%2==0 for p in pts]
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
print('seed',seed,'; part of the things of depth 3 that are a link between two things that each mean one point; then the same among the parts of depth 3 of things of depth 4, 5, 6, 8, 12:',[(a,float('%.3g'%b)) for a,b in rows],round(time.time()-t0,1),flush=True)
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
    print('  depth',n,': start links held, along an edge %.3f, across a face %.3f'%(pe,pf),'; links with a ring of single twins: edge %.4f worked out %.4f, face %.4f worked out %.4f'%(np.abs(g[:,~E_]).mean(),pred[~E_].mean(),np.abs(g[:,E_]).mean(),pred[E_].mean()),'; mean sign %.3f'%(g.sum()/max(np.abs(g).sum(),1)),round(time.time()-t0,1),flush=True)
