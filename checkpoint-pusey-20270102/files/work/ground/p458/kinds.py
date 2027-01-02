# What do rounds of acts reach? Made things with signs are words that square to -1. Brackets of two that are other are made again, so their span is closed: a Lie algebra with one dimension for each made thing.
# Which one? Count: made things, rank 2n, things silent to everything, and the kind of the words (real, with an i, or by fours).
import sys; sys.dont_write_bytecode=True; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep426')
import AskingSides as S
from collections import Counter
def look(adj):
    n=len(adj); A=[sum(1<<u for u in l) for l in adj]; im=[0]*(1<<n); Q=[0]*(1<<n)   # Q: charge, 1 when the word squares to -1
    for x in range(1,1<<n):
        b=x&-x; i=b.bit_length()-1; im[x]=im[x^b]^A[i]; Q[x]=(Q[x^b]+1+bin(A[i]&(x^b)).count('1'))&1
    om=lambda a,b: bin(im[a]&b).count('1')&1
    made={1<<i for i in range(n)}; new=set(made)
    while new:
        add={x^y for x in new for y in made if om(x,y)}-made; made|=add; new=add
    rad=[x for x in range(1<<n) if im[x]==0]; classes=len({im[x] for x in made}); k=0; q=len(set(im))
    while 2**k<q: k+=1
    hasi=any(Q[x] for x in rad); charged=len({im[x] for x in range(1<<n) if Q[x] and im[x]})
    return n,len(made),classes,k//2,hasi,charged,S.ellis(adj) if n<9 else None
T=lambda E,n:[[b if a==v else a for a,b in E if v in (a,b)] for v in range(n)]
arm=lambda p,q,r:(lambda n:T([(0,1)]+[(i,i+1) for i in range(1,p)]+[(0,p+1)]+[(i,i+1) for i in range(p+1,p+q)]+[(0,p+q+1)]+[(i,i+1) for i in range(p+q+1,p+q+r)],n))(p+q+r+1)
for nm,a in (('E6',arm(1,2,2)),('E7',arm(1,2,3)),('E8',arm(1,2,4)),('E9',arm(1,2,5)),('E10',arm(1,2,6)),('E11',arm(1,2,7))):
    n,m,c,k,i,ch,_=look(a); N=2**k
    print(nm,'made',m,'told apart',c,'; cells',k,'; an i',i,'; so(%d) %d  su(%d) %d  usp(%d) %d'%(N,N*(N-1)//2,N,N*N-1,N,N*(N+1)//2))
