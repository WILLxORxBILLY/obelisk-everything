"""How many next things of one thing are in one past? (CHAIN step 402) Agent-written, Jan 2, 2027. Proofs: OnePast.lean, and past_is_a_pick in closure/twins/Past.lean (Ellis).
Two linked pairs as the start, four start things. [x, y] can be made if x and y are other. Of all things of a given depth one is drawn, each as likely as any other, and its whole past is made. A next thing of x is [x, y] for any y.
For each depth of x: how many different things x are in the past, how many of them have a next thing there, and how many have two or more.
Then two who meet: the past of [A, B] is that of A and that of B. How many things x with a next thing stand in both, and for how many of these do both hold the same next things?"""
import random, sys, itertools
from multiprocessing import Pool
sys.setrecursionlimit(10000)
om=lambda a,b:((a&1)*(b>>1&1)^(a>>1&1)*(b&1)^(a>>2&1)*(b>>3&1)^(a>>3&1)*(b>>2&1))
P=[[(u,u^m) for u in range(1,16) if u!=m and om(u,u^m)] for m in range(16)]
def counts(D):
    C=[[1 if m in (1,2,4,8) else 0 for m in range(16)]]; new=[C[0][:]]
    for d in range(1,D+1):
        a=C[-1]; b=C[-2] if d>1 else [0]*16; n=[sum(a[u]*a[v]-b[u]*b[v] for u,v in P[m]) for m in range(16)]; new.append(n); C.append([x+y for x,y in zip(a,n)])
    return C,new
def run(a):
    D,seed,draws=a; C,new=counts(D); r=random.Random(seed); rows={}; meet={}
    def pick(w):
        t=r.randrange(sum(w))
        for i,x in enumerate(itertools.accumulate(w)):
            if t<x: return i
    for _ in range(draws):
        store={}; dep={}; top=[]
        def make(d,m,log):
            if d==0: k=store.setdefault((m,),len(store)); dep[k]=0; return k
            A=C[d-1]; N=new[d-1]; B=C[d-2] if d>1 else [0]*16; i=pick([w for u,v in P[m] for w in (N[u]*A[v],B[u]*N[v])]); u,v=P[m][i//2]
            less=lambda top,m,log: make(pick([new[j][m] for j in range(top+1)]),m,log)
            la,lb=(log,log) if d<D else ({},{})
            if i%2==0: x=make(d-1,u,la); y=less(d-1,v,lb)
            else: x=less(d-2,u,la); y=make(d-1,v,lb)
            if d==D: top.append((la,lb))
            k=store.setdefault((x,y),len(store)); dep[k]=d
            if d<D: log.setdefault(x,set()).add(k)
            return k
        make(D,pick(new[D]),None); la,lb=top[0]
        for k,d in dep.items():
            if d<D-1: t=rows.setdefault(d,[0,0,0]); n=len(la.get(k,set())|lb.get(k,set())); t[0]+=1; t[1]+=n>=1; t[2]+=n>=2
        for k in set(la)&set(lb): t=meet.setdefault(dep[k],[0,0]); t[0]+=1; t[1]+=la[k]==lb[k]
    return D,draws,rows,meet
if __name__=='__main__':
    with Pool(4) as p: o=p.map(run,[(8,1,400),(11,2,120),(14,3,30),(17,4,6)],chunksize=1)
    print('depth of x : different things x in one past, with a next thing there, with two or more')
    for D,n,rows,_ in o: print('  one thing of depth',D,',',n,'drawn;',' ; '.join('%d: %d %d %d'%(d,*t) for d,t in sorted(rows.items()) if d<8),'; deeper: with two or more',sum(t[2] for d,t in rows.items() if d>=8),'of',sum(t[1] for d,t in rows.items() if d>=8))
    print('two who meet, depth of x : things with a next thing in both pasts, and both hold the same next things')
    for D,n,_,meet in o: print('  depth',D,';',' ; '.join('%d: %d %d'%(d,*t) for d,t in sorted(meet.items())))
