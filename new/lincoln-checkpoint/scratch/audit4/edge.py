"""R1 to R3: exact edges, counterexamples, incomplete rounds, distance in the run itself (audit 4)."""
import random, itertools
from collections import Counter, deque
from ind import par,other,prod,base,norm,dist,run,total,comm,add,start,FAR
R='real'
def chain(L):  # X1, Z1, X1X2, Z2, X2X3, ...
    st=[]
    for i in range(L):
        st.append(base(1,0,0,R) if i==0 else base(0,1<<(i//2),0,R) if i%2 else base((1<<(i//2-1))|(1<<(i//2)),0,0,R))
    assert all(other(st[i],st[j])==(abs(i-j)==1) for i in range(L) for j in range(L)); return st
def T(st,part,n,rule=R):
    S=add(*[{p[:2]:norm(p,rule)} for p in st]); t=add(*[{st[i][:2]:norm(st[i],rule)} for i in part]); o=t
    for _ in range(n): t=comm(S,t,rule); o=add(o,t)
    return o
def main():
    print('1. chain, item 0: farthest item the signed total depends on, by round (nested commutators, exact)')
    c=chain(12); print('  ',{n:max([i for i in range(1,12) if T([s for j,s in enumerate(c) if j!=i],[0],n)!=T(c,[0],n)],default=0) for n in range(0,9)})
    print('2. a trace of depth n that uses item 2^n - 1, built by hand; its word and its two makers are checked')
    for n in range(1,8):
        L=2**n; c=chain(L); seg={(a,a+1):c[a] for a in range(L)}; w=1
        while w<L:
            for a in range(0,L,2*w):
                p,q=seg[(a+w,a+2*w)],seg[(a,a+w)]; assert other(p,q); seg[(a,a+2*w)]=prod(p,q,R)
            w*=2
        print('   depth',n,'uses item',L-1,'and descends from item 0',end=';')
    print()
    print('3. {A, B, -B, D}: D is two links from A, but B and -B cancel. Does D ever matter to A?')
    A,Bq,D_=base(1,0,0,R),base(0,1,0,R),base(1,2,0,R)
    A,Bq=base(1,0,0,R),base(0,1,0,R); D_=base(1|2,0,0,R)
    st=[A,Bq,(Bq[0],Bq[1],2),D_]; print('   distances',dist(st,[0]),'| total of A with and without D, rounds 1 to 4 equal:',[T(st,[0],n)==T(st[:3],[0],n) for n in range(1,5)])
    print('4. no opposites, no repeats: an item three links away that does nothing in round 3')
    def find(limit=200000):
        rnd=random.Random(3)
        for t in range(limit):
            r=3; st=start(rnd,r,6,R,False)
            if len({p[:2] for p in st})<6: continue
            D=dist(st,[0])
            far=[i for i in D if D[i]==3]
            for i in far:
                if T([s for j,s in enumerate(st) if j!=i],[0],3)==T(st,[0],3): return st,i,D
    print('  ',find())
    print('5. one pair with a repeated meaning: {is, isn\'t, is}'); st=[A,Bq,A]
    print('   distances from the first item',dist(st,[0]),'| last item matters at round',next(n for n in range(5) if T(st,[0],n)!=T(st[:2],[0],n)))
    print('6. one item for every nonzero meaning, r pairs: largest distance',{r:max(max(dist(s,[i]).values()) for i in ((0,) if r>3 else range(len(s)))) for r in (1,2,3,4,5) for s in [[base(x,z,0,R) for x in range(2**r) for z in range(2**r) if x or z]]})
    print('7. distance measured among the items PRESENT, chain of 9, ends 0 and 8')
    c=chain(9); cur={p[:2] for p in c}
    for n in range(5):
        L=[m+(0,) for m in cur]; Q=deque([c[0][:2]]); d={c[0][:2]:0}
        while Q:
            u=Q.popleft()
            for m in cur:
                if m not in d and other(u,m): d[m]=d[u]+1; Q.append(m)
        print('   round',n,'meanings present',len(cur),'links from 0 to 8:',d[c[8][:2]],end=';'); cur=cur|{(a[0]^b[0],a[1]^b[1]) for a in cur for b in cur if other(a,b)}
    print()
    print('8. unfinished rounds. Chain of 8, all of round 1 done, then round-2 pairs one at a time (both orders), item 0\'s part')
    c=chain(8); R1=run(c,1,{},R)[1]; items=[(p,b) for (p,b,f,l),k in R1.items() for _ in range(k)]
    old=set(range(8))
    def base_items(cc):
        X=run(cc,1,{},R)[1]; return [(p,b,l) for (p,b,f,l),k in X.items() for _ in range(k)]
    def partial(cc,wants):
        """perform only the round-2 pairs whose two meanings are in wants"""
        X=base_items(cc); t=Counter()
        for p,b,l in X:
            if b==0: t[p[:2]]+=norm(p,R)
        for p,a,l in X:
            for q,b,m in X:
                if other(p,q) and (l>1 or m>1) and frozenset((p[:2],q[:2])) in wants and b==0:
                    w=prod(p,q,R); t[w[:2]]+=norm(w,R)
        return {m:v for m,v in t.items() if v}
    m=lambda i,j:(c[i][0]^c[j][0],c[i][1]^c[j][1]); one={frozenset((m(0,1),m(2,3)))}
    print('   only the pair (01, 23) done: changes when item 3 is removed:',partial(c,one)!=partial([s for i,s in enumerate(c) if i!=3],one),'(item 3 is three links away, round 2 unfinished)')
    al={frozenset(x) for x in itertools.product({p[:2] for p,b,l in base_items(c)},repeat=2)}
    print('   all of round 2 done:  changes when item 3 is removed:',partial(c,al)!=partial([s for i,s in enumerate(c) if i!=3],al))
    print('9. plain counts: chain of 9, farthest item the counts depend on by round', end=' ')
    c=chain(9); f=lambda st,n: Counter({m:sum(k for (p,b,ff,l),k in run(st,n,{},R)[n].items() if b==0 and p[:2]==m) for m in {p[:2] for (p,b,ff,l) in run(st,n,{},R)[n] if b==0}})
    print({n:max([i for i in range(1,9) if f([s for j,s in enumerate(c) if j!=i],n)!=f(c,n)],default=0) for n in (0,1,2,3)})
if __name__=='__main__': main()
