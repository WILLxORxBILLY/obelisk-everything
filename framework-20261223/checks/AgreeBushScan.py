"""How fast does a past take in places, if nobody in it disagrees? (CHAIN step 434) Agent-written, Jan 2, 2027.
The start of places of step 430, without an end: three directions, each place other to its 6 next ones. A past agrees if no thing in it has two next things in it, as in step 406. A next thing of x is [x, y].
Things are drawn depth by depth as in BushScan.py. For pasts that agree, a shift of y against x is taken only if the two pasts put together agree, and x itself was not acted on in the past of y.
1. Exact, one by one: all things up to depth 2 for each place of the net, and how many agree. 2. By lot: among things drawn without the demand, how many agree, found from their trees. Next to it the same share from the numbers of things. 3. For each depth: start things in the past, different ones, radius, power, and the share of all things that agree. Means of four runs of 300."""
import os
for v in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS'): os.environ.setdefault(v,'1')
import itertools, numpy as np
from multiprocessing import Pool
B=1<<12; enc=lambda c:(c[:,0]*B+c[:,1])*B+c[:,2]
def dec(k):
    z=((k+B//2)%B)-B//2; k=(k-z)//B; y=((k+B//2)%B)-B//2; x=(k-y)//B; return np.stack([x,y,z],1)
def odd(k): u,n=np.unique(k,return_counts=True); return u[n&1==1]
NB=enc(np.array([(s*(i==0),s*(i==1),s*(i==2)) for i in range(3) for s in (1,-1)]))
# a thing: meaning S, start things L, its name, and what was acted on in its past: name -> places, and for each what acted and from where
def run(a):
    agree,P,D,seed=a; r=np.random.default_rng(seed); names={}; keys={}; look=lambda S:odd((S[:,None]+NB).ravel())
    start=(np.array([0]),np.array([0]),0,{}); pool=[start]*P; N=0.; out=[]   # N: log to base 10 of the number of things for each place
    def shifts(x,y,Oy):
        t=odd((x[0][:,None]-Oy).ravel())
        if not agree or not len(t): return t
        bad=[]
        for k,(p,w) in x[3].items():
            if k in y[3]:
                q,v=y[3][k]; d=p[:,None]-q; bad.append(d[w[:,None]!=v])
        if x[2] in y[3]: bad.append(-y[3][x[2]][0])
        return np.setdiff1d(t,np.concatenate(bad),assume_unique=False) if bad else t
    for n in range(D+1):
        m=np.mean([len(x[1]) for x in pool]); u=np.mean([len(np.unique(x[1])) for x in pool]); g=np.sqrt(np.mean([dec(x[1]).var(0).sum() for x in pool])); out.append((m,u,g,N))
        if n==D: break
        O=[look(x[0]) for x in pool]; cs=[len(shifts(pool[i],pool[j],O[j])) for i,j in r.integers(P,size=(1500 if n<6 else 60,2))]; mean=np.mean(cs); cmax=max(max(cs),1)*1.5; N2=2*N+np.log10(mean); N2=np.log10(1+10**N2) if N2<15 else N2; ps=10**-N2 if N2<15 else 0.; new=[]
        while len(new)<P:
            if r.random()<ps: new.append(start); continue
            while True:
                i,j=r.integers(P,size=2); t=shifts(pool[i],pool[j],O[j]); cmax=max(cmax,len(t))
                if len(t) and r.random()*cmax<len(t): break
            t=int(t[r.integers(len(t))]); x,y=pool[i],pool[j]; A={k:v for k,v in x[3].items()}
            for k,(p,w) in y[3].items(): A[k]=(np.concatenate([A[k][0],p+t]),np.concatenate([A[k][1],w])) if k in A else (p+t,w)
            w=keys.setdefault((y[2],t),len(keys)); p,v=A.get(x[2],(np.zeros(0,int),np.zeros(0,int))); A[x[2]]=(np.append(p,0),np.append(v,w))
            new.append((odd(np.concatenate([x[0],y[0]+t])),np.concatenate([x[1],y[1]+t]),names.setdefault((x[2],y[2],t),len(names)+1),A if agree else {}))
        pool=new; N=N2
    return agree,out,[x[2] for x in pool],names
def from_trees(draws,names):
    inv={v:k for k,v in names.items()}; hit=0
    for z in draws:
        seen=set(); nx={}; todo=[(z,0)]
        while todo:
            i,p=todo.pop()
            if i==0 or (i,p) in seen: continue
            seen.add((i,p)); a,b,t=inv[i]; nx.setdefault((a,p),set()).add((i,p)); todo+=[(a,p),(b,p+t)]
        hit+=all(len(v)==1 for v in nx.values())
    return hit/len(draws)
def exact():
    nb=lambda p:[tuple(a+s*(i==j) for j,a in enumerate(p)) for i in range(3) for s in (1,-1)]
    mean=lambda z:frozenset([z]) if isinstance(z[0],int) else mean(z[0])^mean(z[1]); move=lambda z,t:tuple(a+b for a,b in zip(z,t)) if isinstance(z[0],int) else (move(z[0],t),move(z[1],t))
    def past(z,n,seen):
        if z in seen: return
        seen.add(z)
        if not isinstance(z[0],int): n.setdefault(z[0],set()).add(z); past(z[0],n,seen); past(z[1],n,seen)
    o=(0,0,0); T=[o]+[(o,q) for q in nb(o)]; al=ag=1
    for x in T:
        for y in T:
            for t in itertools.product(range(-3,4),repeat=3):
                z=move(y,t)
                if sum(q in mean(z) for p in mean(x) for q in nb(p))&1: n={}; past((x,z),n,set()); al+=1; ag+=all(len(v)==1 for v in n.values())
    return al,ag
if __name__=='__main__':
    print('1. exact, up to depth 2, for each place: all %d, that agree %d'%exact())
    with Pool(4) as p:
        few=p.map(run,[(k,300,D,10*D+s) for D in (3,4,5,6) for k in (False,True) for s in (1,2,3,4)],chunksize=1); R=p.map(run,[(k,300,10,s) for k in (True,False) for s in range(4)],chunksize=1)
    print('2. depth at most : share that agrees, from the trees and from the numbers')
    for i,D in enumerate((3,4,5,6)): a,b=few[8*i:8*i+4],few[8*i+4:8*i+8]; print('   %d : %.2f , %.2f'%(D,np.mean([from_trees(x[2],x[3]) for x in a]),10**(np.mean([x[1][-1][3] for x in b])-np.mean([x[1][-1][3] for x in a]))))
    o={k:np.mean([x[1] for x in R if x[0]==k],0) for k in (True,False)}
    for k in (False,True):
        print('3.','pasts that agree' if k else 'all pasts','; depth at most : start things, different ones, radius, power')
        for n,(m,u,g,N) in enumerate(o[k]): print('   %2d : %.0f , %.0f , %.1f'%(n,m,u,g),'' if n<3 else ', %.1f'%(np.log(m/o[k][n-1][0])/np.log(g/o[k][n-1][2])))
        print('   from depth 6 to 10 : power %.1f'%(np.log(o[k][10][0]/o[k][6][0])/np.log(o[k][10][2]/o[k][6][2])))
    print('   share that agrees, by the numbers, at depth 7, 8, 9 and 10 :',' , '.join('1 in 10^%.0f'%(o[False][n][3]-o[True][n][3]) for n in (7,8,9,10)))
