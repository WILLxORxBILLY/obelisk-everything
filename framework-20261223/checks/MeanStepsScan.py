"""Step 198, second road. All straight things over 1 to 7 items of a row, each once, taken apart. 1. How many have a given spread as a part, against 2^m Cat(s) Cat(m - s) (m + 1 items in the whole, s + 1 in the
part). 2. The mean number of steps from an item, and from a part of two items, to the whole, against the formula 2(2i+1)(2j+1)B(i)B(j)/((i+j+2)B(i+j)) - 1, i and j the items to the left and to the right,
B(k) = (2k choose k). 3. The formula for large wholes, against sqrt(1 - v^2), v = (j - i)/(i + j). 4. By way of a third. Python standard library only. Agent-written, Dec 30, 2026."""
from functools import lru_cache
from fractions import Fraction as F
from math import comb,sqrt,pi
B=lambda k:comb(2*k,k); Cat=lambda k:B(k)//(k+1); steps=lambda i,j:F(2*(2*i+1)*(2*j+1)*B(i)*B(j),(i+j+2)*B(i+j))-1
@lru_cache(None)
def make(a,b):      # each thing as the set of spreads of its parts, itself too; either maker first
    return [frozenset([(a,b)])] if b-a==1 else [x|y|{(a,b)} for r in range(a+1,b) for x in make(a,r) for y in make(r,b) for _ in (0,1)]
n1=n2=0
for n in range(1,8):
    W=make(0,n); m=n-1; assert len(W)==2**m*Cat(m)
    for a in range(n):
        for b in range(a+1,n+1):
            H=[w for w in W if (a,b) in w]; s=b-a-1; assert len(H)==2**m*Cat(s)*Cat(m-s); n1+=1
            if s<2: assert F(sum(sum(1 for p,q in w if p<=a and q>=b)-1 for w in H),len(H))==steps(a,n-b); n2+=1
print('spreads checked:',n1,'; means checked, from one item and from a part of two items:',n2,'| over 7 items, from an item, by its place:',[str(steps(i,6-i)) for i in range(7)])
vs=(0,.2,.6,.8,.96); print('sqrt(1 - v^2) at v = 0, .2, .6, .8, .96:',['%.4f'%sqrt(1-v*v) for v in vs])
for m in (20,100,1000,10000):
    mid=float(steps(m//2,m//2)); print('m =',m,': mean steps in the middle %.2f, that is %.4f x sqrt(m); over that, at the same v:'%(mid,mid/sqrt(m)),['%.4f'%(float(steps(round(m*(1-v)/2),round(m*(1+v)/2)))/mid) for v in vs])
print('4/sqrt(pi) = %.4f'%(4/sqrt(pi)),'| by way of a third, both halves in the middle, m = 1000: %.1f and %.1f, together more than %.1f'%(steps(250,250),steps(250,250),steps(500,500)))
# 5. is it a clock? (tests of the Ellis and Maldacena sessions) The time of step 186 is 2 sqrt(ij). A clock would show the same for the same time.
print('the same i x j = 3600, so the same time by step 186: mean steps for (60, 60), (40, 90), (30, 120), (20, 180), (12, 300):',['%.2f'%steps(i,j) for i,j in ((60,60),(40,90),(30,120),(20,180),(12,300))])
print('to (200, 200): at once %.1f; with a stop at (100, 100) %.1f; bent, by (150, 50) %.1f'%(steps(200,200),2*steps(100,100),2*steps(150,50)))
# 6. all wholes over 101 items that are at most D deep, each once
M=101; N=[0.]*(M+1); N[1]=1.; S=[[0.]*(M+1) for _ in range(M+1)]; out=[]
for D in range(1,11):
    N2=[0.]*(M+1); N2[1]=1.; S2=[[0.]*(M+1) for _ in range(M+1)]
    for n in range(2,M+1):
        N2[n]=sum(N[k]*N[n-k] for k in range(1,n))
        if N2[n]:
            for i in range((n+1)//2): S2[n][i]=S2[n][n-1-i]=N2[n]+sum(N[k]*S[n-k][i-k] for k in range(1,min(i,n-1)+1))+sum(S[k][i]*N[n-k] for k in range(i+1,n))
    N,S=N2,S2
    if D in (7,8,10): out.append((D,['%.2f'%(S[M][i]/N[M]) for i in (0,10,25,50)]))
print('wholes over 101 items, at most D deep: mean steps from the item at the end, a tenth, a quarter in, and in the middle:',out,'| of any depth:',['%.2f'%steps(i,100-i) for i in (0,10,25,50)])
