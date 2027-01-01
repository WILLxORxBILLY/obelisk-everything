# pieces48.py -- own check of price/CLAIMS2.md. Ways by gaps, and piece by piece. No imports but itertools, math.
from itertools import product
from math import comb, log
T=list(product((0,1),repeat=4)) # ++ +- -+ --
def cnt(g,N,t):                      # ordered pairs that are other; t[i,j] for i<j
    k=len(g); p=[(n+x)//2 for n,x in zip(N,g)]; m=[n-a for n,a in zip(N,p)]
    c=sum(2*a*b for a,b in zip(p,m))
    for i in range(k):
        for j in range(i+1,k):
            u=t[i,j]; c+=2*(u[0]*p[i]*p[j]+u[1]*p[i]*m[j]+u[2]*m[i]*p[j]+u[3]*m[i]*m[j])
    return c
def gaps(N): return list(product(*[range(-n,n+1,2) for n in N]))
Q=lambda g:sum(x*x for x in g)
def fixed(N,t):
    s={}
    for g in gaps(N):
        if s.setdefault(Q(g),cnt(g,N,t))!=cnt(g,N,t): return False
    return True
def A(t): return all(u[0]+u[3]==u[1]+u[2] for u in t.values())
def B(t,N,weighted):
    k=len(N); ok=True
    for i in range(k):
        L=0
        for j in range(k):
            if i==j: continue
            u=t[min(i,j),max(i,j)]
            plus=(u[0]+u[1]) if i<j else (u[0]+u[2]); minus=(u[2]+u[3]) if i<j else (u[1]+u[3])
            L+=(N[j] if weighted else 1)*(plus-minus)
        ok&=L==0
    return ok
print('1. three links, all 4096 tables: does the count hang on the squares only? against (A) and (B), plain and weighted by the number of pieces of the other link')
for N in ((1,1,1),(2,2,2),(1,1,2),(1,2,3),(2,2,1),(3,3,1),(1,2,2)):
    yes=pl=we=0; bad=0; ex=None
    for a,b,c in product(T,repeat=3):
        t={(0,1):a,(0,2):b,(1,2):c}; f=fixed(N,t); p=A(t) and B(t,N,False); w=A(t) and B(t,N,True)
        yes+=f; pl+=p; we+=w; assert f==w
        if p!=f:
            bad+=1; ex=ex or (t,f)
    print('  pieces',N,': count fixed in',yes,'| (A),(B) weighted:',we,'(just those) | (A),(B) plain:',pl,', wrong in',bad, ex if ex else '')
print('2. four links, 2 random-free sample: one table for all pairs, and mixed from the linear ones')
lin=[u for u in T if u[0]+u[3]==u[1]+u[2]]
for N in ((1,1,1,1),(2,1,1,2)):
    n=y=0; who=0
    for ts in product(lin,repeat=6):
        t=dict(zip([(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)],ts)); n+=1; f=fixed(N,t); assert f==B(t,N,True); y+=f; who+=all(len(set(u))==1 for u in ts)
    print('  pieces',N,':',n,'tables with (A):',y,'fix the count, as (B) weighted says;',who,'of them as a whole')
print('3. one total told, all links alike to each other (same table, same both ways), same number of pieces. Are the most comparings just where the squares are least?')
def picks(N,t,law):
    by={}
    for g in gaps(N): by.setdefault(law(g),[]).append(g)
    good=True
    for s in by.values():
        m=max(cnt(g,N,t) for g in s); q=min(map(Q,s))
        good&={g for g in s if cnt(g,N,t)==m}=={g for g in s if Q(g)==q}
    return good
for u in T:
    if u[1]!=u[2]: continue
    r=[]
    for N in ((3,3),(4,4),(3,3,3),(4,4,4),(2,2,2,2)):
        t={(i,j):u for i in range(len(N)) for j in range(i+1,len(N))}; r.append(picks(N,t,sum))
    r2=[picks(N,{(i,j):u for i in range(len(N)) for j in range(i+1,len(N))},lambda g:g[0]+2*g[1]) for N in ((4,4),(6,6),(4,4,4))]
    r3=[picks(N,{(i,j):u for i in range(len(N)) for j in range(i+1,len(N))},sum) for N in ((2,4),(3,5),(2,4,4))]
    print('  (++,+-,-+,--) =',u,'k3 =',u[0]+u[3]-u[1]-u[2],'total told:',r,'| g1+2g2 told:',r2,'| total told, different numbers:',r3)
print('4. the most comparings against the most ways; the numbers of pieces differ. One total told. Links as a whole, so the most comparings = the least squares')
def ways(g,N):
    p=1
    for x,n in zip(g,N): p*=comb(n,(n+x)//2)
    return p
for N in ((20,40),(200,400),(2000,4000)):
    tot=sum(N)//5; s=[(a,tot-a) for a in range(-N[0],N[0]+1,2) if abs(tot-a)<=N[1]]
    print('  pieces',N,'total',tot,': most comparings at',min(s,key=Q),'; most ways at',max(s,key=lambda g:ways(g,N)))
print('   same numbers, g1+2g2 told:')
for n in (8,80,800):
    for tot in [-(9*n)//4]:
        s=[(tot-2*b,b) for b in range(-n,n+1,2) if abs(tot-2*b)<=n]
        print('  pieces',n,'told',tot,': most comparings at',min(s,key=Q),'; most ways at',max(s,key=lambda g:ways(g,(n,n))))
print('5. weak and strong news. same numbers of pieces, links as a whole, g1 + 2 g2 told: the way with the most other pairs (= least squares), the way with the most ways, the mean of all ways')
from fractions import Fraction
for n,tot in ((20,-4),(200,-40),(800,-160),(800,-40),(800,-1800),(3200,-7200)):
    s=[(tot-2*b,b) for b in range(-n,n+1,2) if abs(tot-2*b)<=n]; W=[ways(g,(n,n)) for g in s]; Z=sum(W)
    mean=tuple(round(float(Fraction(sum(g[i]*w for g,w in zip(s,W)),Z)),2) for i in (0,1))
    print('  pieces',n,'told',tot,': most other pairs',min(s,key=Q),'| most ways',s[W.index(max(W))],'| mean',mean,'| least squares, any numbers',(tot/5,2*tot/5))
print('   numbers 200 and 400, one total told 120: mean of all ways',end=' ')
s=[(a,120-a) for a in range(-200,201,2) if abs(120-a)<=400]; W=[ways(g,(200,400)) for g in s]; print(tuple(round(float(Fraction(sum(g[i]*w for g,w in zip(s,W)),sum(W))),3) for i in (0,1)),'; most other pairs',min(s,key=Q))
print('6. turning one link around: links as a whole, 3 and 3 pieces, gaps (3,3) and (3,-3): count',cnt((3,3),(3,3),{(0,1):(1,1,1,1)}),cnt((3,-3),(3,3),{(0,1):(1,1,1,1)}),'totals 6 and 0')
print('   other just if they go the SAME way across links: count at total 0, 4 pieces each:',{g:cnt(g,(4,4),{(0,1):(1,0,0,1)}) for g in gaps((4,4)) if sum(g)==0},'; of one pair:',{g:cnt(g,(4,4),{(0,1):(0,1,1,0)}) for g in gaps((4,4)) if sum(g)==0},'; as a whole:',{g:cnt(g,(4,4),{(0,1):(1,1,1,1)}) for g in gaps((4,4)) if sum(g)==0})
