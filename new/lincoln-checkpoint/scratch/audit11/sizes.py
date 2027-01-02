# exact whole-number counts by size: the minimal start alternates; silent parts lose the smaller part; cumulative counts
from fractions import Fraction
from math import comb
from lib import *
def counts(F,x0,N):
    a=[None,[int(t) for t in x0]]; P=[[(F.ix[F.S[w]^F.S[u]],u) for u in range(F.n) if F.adj[w,u]] for w in range(F.n)]
    for n in range(2,N+1): a.append([sum(a[i][u]*a[n-i][v] for u,v in P[w] for i in range(1,n)) for w in range(F.n)])
    return a
F=FAMS['full3']; a=counts(F,[1,1,0],61)
print('start x,y: sizes 1..8',a[1:9]); print('closed form 4^k C(3k,k)/(2k+1) at size 2k+1:',all(a[2*k+1][0]==4**k*comb(3*k,k)//(2*k+1) and a[2*k+1][2]==0 and a[2*k][0]==0 for k in range(1,31)))
cum=[[sum(a[m][w] for m in range(1,n+1)) for w in range(3)] for n in (58,59,60,61)]; print('share of x+y among all items of size at most 58,59,60,61:',[round(c[2]/sum(c),4) for c in cum],' v gives',round(F.solve([1,1,0])[2][2],4))
# which starts alternate: those whose meanings all read 1 by one probe. independent starts always do
F=FAMS['full15']
for st in ([1,2,4,8],[1,2,4],[1,2,4,8,3],[1,2,4,8,7]):
    x0=[1 if s in st else 0 for s in F.S]; S,B=closure(st,F.B),F.B; G=Fam(S,B); x=[1 if s in st else 0 for s in S]; b=counts(G,x,13)
    probe=[p for p in range(1,16) if all(F.B(p,s) for s in st)]; print('start',st,'reach',len(S),'probe that reads every start item 1:',probe,'| meanings present at sizes 12, 13:',sum(t>0 for t in b[12]),sum(t>0 for t in b[13]))
# silent parts
S=[1,2,3,4,8,12]; G=Fam(S,F.B); H=FAMS['full3']
for x in ([1,1,1],[1,1,0],[1,2,0],[2,1,0],[2,2,0]): print('one pair',x,'z_c',round(H.solve(x)[0],6))
for x0 in ([1,1,1,1,1,0],[1,1,1,1,2,0],[2,2,0,1,1,0],[2,2,0,2,1,0]):
    b=counts(G,x0,60); s=[sum(b[59][w]+b[60][w] for w in range(3)),sum(b[59][w]+b[60][w] for w in (3,4,5))]; print('two silent pairs, start',x0,'| share of the second pair among sizes 59,60:',float(Fraction(s[1],sum(s))),'| shares in the first pair at 59,60:',[round(float(Fraction(b[59][w]+b[60][w],s[0])),4) for w in range(3)])
