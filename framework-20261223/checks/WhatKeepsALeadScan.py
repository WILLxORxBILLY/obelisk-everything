"""Step 142, second road. The process of step 132 thing by thing, from few start items, each comparison done once, with seven kinds of chance. Shown: the mean, over drawn runs and over the
meanings, of |net| / number, after 30, 300, 3,000 and 20,000 acts. Fixed seed. Python standard library only. Agent-written, Dec 30, 2026."""
import random
def frame(n,edges):
    E={(i,j) for i,j in edges}|{(j,i) for i,j in edges}
    B=lambda u,v: sum(1 for i in range(n) for j in range(n) if u>>i&1 and v>>j&1 and (i,j) in E)&1
    sg=lambda u,v: sum(1 for i in range(n) for j in range(n) if i<j and u>>i&1 and v>>j&1 and (i,j) in E)&1
    V=range(1<<n); return {(u,v):sg(u,v) for u in V for v in V if B(u,v)}
random.seed(142)
def kinds(sg):
    t={q:random.choice((1,2,5,20)) for q in sg}
    # the chance of [u, v]: q = the two meanings, a and b = the signs of the makers; sg[q] = the sign of the order
    return (('all alike',lambda q,a,b:1,1,0),('one order 3 times',lambda q,a,b:1 if sg[q] else 3,3,0),('one order 20 times',lambda q,a,b:1 if sg[q] else 20,20,0),
        ('a drawn table on the two meanings, 1 to 20',lambda q,a,b:t[q],20,0),('makers of one sign 3 times',lambda q,a,b:(1 if a else 3)*(1 if b else 3),9,0),
        ('one order never',lambda q,a,b:0 if sg[q] else 1,1,1),('what is made: one sign 3 times',lambda q,a,b:1 if a^b^sg[q] else 3,3,.5))
def one(sg,start,W,top,marks):
    I=[(m,0) for m in start]; done=set(); net={}; tot={}; out=[]
    for m in start: net[m]=net.get(m,0)+1; tot[m]=tot.get(m,0)+1
    while len(I)-len(start)<marks[-1]:
        i=random.randrange(len(I)); j=random.randrange(len(I)); p,a=I[i]; r,b=I[j]
        if (p,r) not in sg or (i,j) in done or random.random()*top>=W((p,r),a,b): continue
        done.add((i,j)); e=a^b^sg[p,r]; m=p^r; I.append((m,e)); net[m]=net.get(m,0)+(-1 if e else 1); tot[m]=tot.get(m,0)+1
        if len(I)-len(start) in marks: out.append(sum(abs(net[m])/tot[m] for m in tot)/len(tot))
    return out
M=(30,300,3000,20000)
for name,n,ed,start,runs in (('one pair, x y',2,[(0,1)],(1,2),20),('three in a row',3,[(0,1),(1,2)],(1,2,4),12)):
    sg=frame(n,ed)
    for k,W,top,goes in kinds(sg):
        R=[one(sg,start,W,top,M) for _ in range(runs)]; S=[sum(r[i] for r in R)/runs for i in range(4)]
        assert abs(S[3]-goes)<.05,(name,k,S)
        print('%-15s| %-43s|'%(name,k),' '.join('%d: %.3f'%x for x in zip(M,S)),'| in the theorem it goes to',goes,flush=True)
