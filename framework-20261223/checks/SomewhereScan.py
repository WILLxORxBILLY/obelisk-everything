"""How many made things are somewhere? (CHAIN step 414) Agent-written, Jan 2, 2027. Proofs: Somewhere.lean.
A start with one start thing for each place, 12 places, two places other if they are next to each other. A thing means a set of places. For each depth: of all things of that depth at most, each counted once, how many in 100 mean one place, how many mean two places next to each other, and how many places a thing means in the mean. Worked out from the numbers of things of each of the 4,096 meanings, not by lot.
2. One thing alone, far from all others (a lead of the Ellis session). Closed net of 6 x 6 x 6 places, each other to its 6 next ones. It starts at one place. In each act one of the places that are other to it acts on it, by lot. How many places does it mean after so many acts? 40 runs."""
import itertools, random, numpy as np
def nets():
    yield 'ring of 12',[{(i+1)%12,(i-1)%12} for i in range(12)]
    yield 'closed net of 3 x 4',[{(x+1)%3+3*y,(x-1)%3+3*y,x+3*((y+1)%4),x+3*((y-1)%4)} for y in range(4) for x in range(3)]
def alone(seed,marks):
    r=random.Random(seed); m=6; pts=list(itertools.product(range(m),repeat=3)); nb={x:[tuple((a+s*(i==j))%m for j,a in enumerate(x)) for i in range(3) for s in (1,-1)] for x in pts}; x={pts[0]}; odd=set(nb[pts[0]]); out=[]; back=0
    for t in range(1,marks[-1]+1):
        p=r.choice(sorted(odd)); x^={p}
        for q in nb[p]: odd^={q}
        back+=len(x)==1
        if t in marks: out.append(len(x))
    return out,back
if __name__=='__main__':
    n=12; N=1<<n; m=np.arange(N); par=np.array([bin(i).count('1')&1 for i in range(N)]); size=np.array([bin(i).count('1') for i in range(N)])
    for name,nb in nets():
        adj=[sum(1<<j for j in s) for s in nb]; im=np.zeros(N,int)
        for i in range(n): im^=np.where(m>>i&1,adj[i],0)
        link=np.zeros(N,bool); link[[1<<i|1<<j for i in range(n) for j in nb[i]]]=True; start=np.where(size==1,1.,0.); C=start.copy(); scale=1.; out=[]
        for d in range(11):
            p=C/C.sum(); out.append('%d: %.2g %.2g %.1f'%(d,100*p[size==1].sum(),100*p[link].sum(),(p*size).sum()))
            D=np.array([(C*C[m^k]*par[m&im[k]]).sum() for k in range(N)]); scale=scale*scale if scale>1e-150 else 0.; C=start*scale+D; t=C.sum(); C/=t; scale/=t
        print(name,'; depth : in 100 at one place, in 100 a link, places in the mean')
        print('   ',' ; '.join(out)); print('    if all meanings were alike: %.2g, %.2g, %.1f'%(100*n/N,100*link.sum()/N,n/2))
    M=(1,3,10,30,100,300,1000); R=[alone(i,M) for i in range(40)]; print('one thing alone, 216 places ; acts : places it means, in the mean of 40 runs')
    print('   ',' ; '.join('%d: %.1f'%(t,sum(o[i] for o,_ in R)/40) for i,t in enumerate(M)),'; times it was back at one place, all runs together:',sum(b for _,b in R),'in',40*M[-1],'acts')
