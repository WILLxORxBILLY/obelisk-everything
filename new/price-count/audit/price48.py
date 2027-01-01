# Own code for AUDIT-price. Whole numbers and fractions only.
from itertools import product, combinations
from math import comb
# A. claim 7: most ways against least squares, under other laws than one total
def test(n,k,laws,name):
    G=range(-n,n+1,2); by={}
    for g in product(G,repeat=k):
        w=1
        for x in g: w*=comb(n,(n+x)//2)
        by.setdefault(tuple(sum(c*x for c,x in zip(L,g)) for L in laws),[]).append((w,sum(x*x for x in g),g))
    ok=bad=0; ex=None
    for t,L in by.items():
        W=max(w for w,_,_ in L); q=min(s for _,s,_ in L); A={g for w,_,g in L if w==W}; B={g for _,s,g in L if s==q}
        if A==B: ok+=1
        else:
            bad+=1
            if not A&B and ex is None: ex=(t,sorted(A)[0],sorted(B)[0])
    print(name,'| steps',n,'| told values where they agree:',ok,'| where not:',bad,'| an example with nothing in common (told, most ways, least squares):',ex)
for n in (4,8,12): test(n,2,[(1,2)],'g1 + 2 g2 told')
for n in (4,8): test(n,3,[(1,1,2)],'g1 + g2 + 2 g3 told')
for n in (6,10): test(n,3,[(1,2,3)],'g1 + 2 g2 + 3 g3 told')
for n in (4,8,12): test(n,3,[(1,1,1)],'one total told')
# and with gaps of other numbers of steps each
def uneven(ns):
    by={}
    for g in product(*[range(-n,n+1,2) for n in ns]):
        w=1
        for x,n in zip(g,ns): w*=comb(n,(n+x)//2)
        by.setdefault(sum(g),[]).append((w,sum(x*x for x in g)))
    return sum(all((w==max(a for a,_ in L))==(s==min(b for _,b in L)) for w,s in L) for L in by.values()),len(by)
print('one total told, 4 steps for one gap and 8 for the other: agree in %d of %d'%uneven((4,8)))
# B. the count with a minus, one total told: has it a floor? All nets of 3 to 5 readings; floor just when silence is shared (silent to each other = in one class)
def floor(A,n):                         # -g A g >= 0 for all g with sum 0 ? exact: integer test of the form on a basis by fraction elimination
    from fractions import Fraction as F
    B=[[F(-(A[i][j]-A[i][n-1]-A[n-1][j]+A[n-1][n-1])) for j in range(n-1)] for i in range(n-1)]; m=n-1; idx=list(range(m))
    while idx:
        p=next((i for i in idx if B[i][i]!=0),None)
        if p is None: return all(B[i][j]==0 for i in idx for j in idx)
        if B[p][p]<0: return False
        idx.remove(p)
        for i in idx:
            f=B[i][p]/B[p][p]
            for j in idx: B[i][j]-=f*B[p][j]
    return True
tot=yes=0
for n in (3,4,5):
    E=list(combinations(range(n),2))
    for bits in product((0,1),repeat=len(E)):
        A=[[0]*n for _ in range(n)]
        for (i,j),b in zip(E,bits): A[i][j]=A[j][i]=b
        shared=all(A[i][k] or A[j][k] or not A[i][j] for i in range(n) for j in range(n) for k in range(n) if len({i,j,k})==3)
        f=floor(A,n); assert f==shared; tot+=1; yes+=f
print('count with a minus, one total told: nets of 3 to 5 readings:',tot,'| with a floor:',yes,'| just those where silence is shared')
