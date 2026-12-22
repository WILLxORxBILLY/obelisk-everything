"""tracker #93 review probe: ceiling counts, WITH bars, (f) warning count, from the formulas only."""
from math import comb
def up(k,n,p): return sum(comb(n,i)*p**i*(1-p)**(n-i) for i in range(k,n+1))
for W in (60,61,43,17):
    v=next(v for v in range(W+1) if up(v,W,0.1)<=0.01); print('W',W,'ceiling V>=',v)
for M in (8,10,15,20,30):
    c=next(c for c in range(M+1) if c/M>=0.75 and up(c,M,0.5)<=0.05); print('M',M,'WITH C>=',c)
def p2(k,n):
    lo=sum(comb(n,i) for i in range(k+1))/2**n; hi=sum(comb(n,i) for i in range(k,n+1))/2**n; return min(1,2*min(lo,hi))
print('(f) at n=60 first k with p<0.05:', next(k for k in range(30,61) if p2(k,60)<0.05))
