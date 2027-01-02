import random, itertools
from multiprocessing import Pool
# a world that is shared: each thing has one partner. x meets p: x goes on as [x, p], p as [p, x]. Both mean x + p.
def net(name):
    if name=='two linked pairs': return 4,[2,1,8,4]
    if name=='row of three': return 3,[2,5,2]
    if name.startswith('ring'): n=int(name.split()[1]); return n,[(1<<((i+1)%n))|(1<<((i-1)%n)) for i in range(n)]
    m=int(name.split()[1]); idx=lambda x:x[0]%m+m*(x[1]%m)+m*m*(x[2]%m); pts=list(itertools.product(range(m),repeat=3)); A=[0]*m**3
    V=[(1,0,0),(0,1,0),(0,0,1)] if name.startswith('cube') else [v for v in itertools.product((0,1),repeat=3) if any(v)]
    for x in pts:
        for v in V:
            for s in (1,-1): A[idx(x)]|=1<<idx([a+s*b for a,b in zip(x,v)])
    return m**3,A
def run(a):
    name,seed,acts=a; n,A=net(name); r=random.Random(seed); L=[1<<i for i in range(n)]
    def im(u):
        o=0
        while u: b=u&-u; o^=A[b.bit_length()-1]; u^=b
        return o
    I=[im(u) for u in L]; om=lambda i,j: bin(I[i]&L[j]).count('1')&1; out=[]; t=0; marks=[n,10*n,100*n,1000*n]
    while t<acts:
        for _ in range(200):
            i,j=r.sample(range(n),2)
            if om(i,j): break
        else:
            P=[(i,j) for i in range(n) for j in range(i) if om(i,j)]
            if not P: return name,seed,'stops after',t,out
            i,j=r.choice(P)
        L[i]=L[j]=L[i]^L[j]; I[i]=I[j]=I[i]^I[j]; t+=1
        if t in marks:
            R=[];  
            for v in L:
                for b in R: v=min(v,v^b)
                if v: R.append(v)
            out.append((t,'kinds of meaning',len(set(L)),'free',len(R),'places in a meaning %.1f'%(sum(bin(x).count('1') for x in L)/n)))
    return name,seed,'goes on',t,out
if __name__=='__main__':
    J=[('two linked pairs',s,1000) for s in (1,2)]+[('row of three',s,3000) for s in (1,2)]+[(f'ring {n}',s,1000*n) for n in (4,5,6,8,12) for s in (1,2,3)]+[(f'cube {m}',s,100*m**3) for m in (3,4) for s in (1,2)]+[(f'cut {m}',s,100*m**3) for m in (3,4) for s in (1,2)]
    with Pool(4) as p:
        for x in p.imap(run,J): print(*x[:4],*x[4][-2:])
