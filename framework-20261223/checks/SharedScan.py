"""What of a made thing pulls: all acts are made, and the weight is shared out (CHAIN step 390). Agent-written, Jan 2, 2027. Proofs: Shared.lean. Whole fractions, nothing rounded in the checks.
1. 300 places by lot: 2 to 7 things with weights and ways by lot. Each thing acts on each. What one gets the other gives, by lot. The parts are told in six ways. Is the news balanced, that is, do the sum of the weights and the sum of weight times way stay?
2. A closed world of 3 x 3 x 3 places, 20 things of weight one. In each beat each thing acts on each at its place, both ways round, and all that is made goes on by its way. Of two things some of the three directions of their ways are changed over, as a table by lot says.
3. One of the 20 things: where is what is made of it?"""
import random, itertools
from fractions import Fraction as Q
def place(r,how):
    n=r.randint(2,7); p=[1 if how=='alike, and each acts as often' else r.randint(1,9) for _ in range(n)]; w=[[r.randint(-3,3) for _ in range(3)] for _ in range(n)]; P=sum(p); R=range(n); d={}
    if how=='each acts as much as it weighs': t=[[Q(x,P) for x in p] for _ in R]
    elif how in ('each acts as often, weights by lot','alike, and each acts as often'): t=[[Q(1,n)]*n for _ in R]
    elif how=='each pair alike both ways, by lot':
        t=[[0]*n for _ in R]
        for u in R:
            for v in range(u): c=Q(min(p[u],p[v])*r.randint(0,9),9*n); t[u][v]=c/p[u]; t[v][u]=c/p[v]
        for u in R: t[u][u]=1-sum(t[u])
    else: q=[[r.randint(1,9) for _ in R] for _ in R]; t=[[Q(x,sum(y)) for x in y] for y in q]
    for u in R:
        for v in range(u,n): x=[r.randint(-3,3)*(u!=v and how!='no way is changed, parts by lot') for _ in range(3)]; d[u,v]=x; d[v,u]=[-y for y in x]
    return sum(p[u]*t[u][v] for u in R for v in R)==P,all(sum(p[u]*t[u][v]*(w[u][k]+d[u,v][k]) for u in R for v in R)==sum(p[u]*w[u][k] for u in R) for k in range(3))
def world(beats=7):
    r=random.Random(7); W=list(itertools.product((-1,0,1),repeat=3)); tab={}
    for i,u in enumerate(W):
        for v in W[i:]: m=[r.random()<.5 for _ in range(3)]; tab[u,v]=tuple(b if k else a for a,b,k in zip(u,v,m)); tab[v,u]=tuple(a if k else b for a,b,k in zip(u,v,m))
    f={}; num={}; g={}
    for i in range(20):
        k=(tuple(r.randrange(3) for _ in range(3)),r.choice(W)); f[k]=f.get(k,0)+Q(1); num[k]=num.get(k,0)+1
        if i==0: g[k]=Q(1); start=f
    bad=0; rows=[]
    for t in range(beats+1):
        rows.append((t,sum(num.values()),sum(f.values()),min(f[k]/num[k] for k in f),len({x for x,_ in g}),max(sum(q for (y,_),q in g.items() if y==x) for x in {x for x,_ in g}),sum(g.values())))
        if t==beats: break
        at={}; F={}; N={}; H={}
        for (x,w),q in f.items(): at.setdefault(x,{})[w]=q
        for x,c in at.items():
            P=sum(c.values()); out={}
            for u,v in itertools.product(c,repeat=2):
                z=tab[u,v]; q=c[u]*c[v]/P; out[z]=out.get(z,0)+q; y=tuple((a+b)%3 for a,b in zip(x,z)); F[y,z]=F.get((y,z),0)+q; N[y,z]=N.get((y,z),0)+num[x,u]*num[x,v]
                if (x,u) in g: H[y,z]=H.get((y,z),0)+g[x,u]*c[v]/P
            bad+=not (sum(out.values())==P and all(sum(q*z[k] for z,q in out.items())==sum(q*u[k] for u,q in c.items()) for k in range(3)))
        f,num,g=F,N,H
    return bad,rows
if __name__=='__main__':
    print('1. places by lot: how many of 300 keep the weight, and how many keep weight times way')
    for how in ('no way is changed, parts by lot','parts by lot','each pair alike both ways, by lot','each acts as much as it weighs','each acts as often, weights by lot','alike, and each acts as often'): r=random.Random(3); o=[place(r,how) for _ in range(300)]; print('  ',how,':',sum(a for a,_ in o),',',sum(b for _,b in o))
    bad,rows=world(); print('2. and 3. a closed world: places and beats where the news is not balanced:',bad)
    for t,n,tot,least,places,most,mine in rows: print('   beat',t,': things there %s'%(n if n<10**7 else '10^%d'%(len(str(n))-1)),', weight of all',tot,', mean weight where the things are lightest %.1e'%float(least),'; what is made of the first thing: weight',mine,', at',places,'of 27 places, the most at one place %.2f'%float(most))
