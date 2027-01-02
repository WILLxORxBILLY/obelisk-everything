"""The real spaces of size 24.  Same rule: root systems of full rank with one common Coxeter number h, plus the empty one."""
from fractions import Fraction as F; from math import factorial as f, prod
import numpy as np
I=[('A%d'%n,n,n+1,f(n+1)) for n in range(1,25)]+[('D%d'%n,n,2*n-2,2**(n-1)*f(n)) for n in range(4,25)]+[('E6',6,12,51840),('E7',7,18,2903040),('E8',8,30,696729600)]
cand=[]
def go(h,L,left,cur):
    if left==0: cand.append((h,tuple(cur))); return
    for i,c in enumerate(L):
        if c[1]<=left: go(h,L[i:],left-c[1],cur+[c])
for h in sorted({c[2] for c in I}): go(h,[c for c in I if c[2]==h],24,[])
nm=lambda t:' '.join('%s%s'%(x,'^%d'%k if (k:=[c[0] for c in t].count(x))>1 else '') for x in dict.fromkeys(c[0] for c in t))
print('root systems of rank 24 with one common h:',len(cand),' (23 are known to occur, plus Leech with none)')
G={'D24':1,'D16 E8':1,'E8^3':6,'A24':2,'D12^2':2,'A17 E7':2,'D10 E7^2':2,'A15 D9':2,'D8^3':6,'A12^2':4,'A11 D7 E6':2,'E6^4':48,'A9^2 D6':4,'D6^4':24,'A8^3':12,'A7^2 D5^2':8,'A6^4':24,'A5^4 D4':48,'D4^6':2160,'A4^6':240,'A3^8':2688,'A2^12':2*95040,'A1^24':244823040}
T=[(h,nm(t),prod(c[3] for c in t)) for h,t in cand]; print('names match the known list:',sorted(x[1] for x in T)==sorted(G)); print(sorted(set(G)^set(x[1] for x in T)))
m={n:F(1,w*G[n]) for h,n,w in T if n in G}; m['Leech']=F(1,8315553613086720000); s=sum(m.values()); print('total weight equals the mass formula:',s==F(1027637932586061520960267,129477933340026851560636148613120000000))
for k in sorted(m,key=m.get,reverse=True)[:4]+['Leech','D24']: print('   %-12s share of copies %.3g'%(k,float(m[k]/s)))
# counts: theta = E4^3 + (N-720) Delta,  N = 24h
K=60; sig=lambda n:sum(d**3 for d in range(1,n+1) if n%d==0); E4=np.array([1]+[240*sig(n) for n in range(1,K)],object)
def mul(a,b): return np.array([sum(a[j]*b[i-j] for j in range(i+1)) for i in range(K)],object)
D=np.array([0]*K,object); e=np.array([1]+[0]*(K-1),object)
for n in range(1,K):
    for _ in range(24): e=np.array([e[i]-(e[i-n] if i>=n else 0) for i in range(K)],object)
D[1:]=e[:-1]; th=lambda N:mul(mul(E4,E4),E4)+(N-720)*D
print('Leech count:',[int(x) for x in th(0)[:4]],'; Delta = q*prod(1-q^n)^24 is positive for every q in (0,1), so a space with more shortest vectors has a larger count at every q')
hs=[h for h,_,_ in T]+[0]; print('different counts among the 24 spaces:',len(set(hs)))
