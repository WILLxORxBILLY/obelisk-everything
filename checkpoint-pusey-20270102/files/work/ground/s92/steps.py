from functools import lru_cache
from fractions import Fraction as F
from math import comb,sqrt,pi
# all straight things over n items; steps of the item at each place
@lru_cache(None)
def make(n):
    if n==1: return [(0,)]
    return [tuple(d+1 for d in a)+tuple(d+1 for d in b) for k in range(1,n) for a in make(k) for b in make(n-k) for _ in (0,1)]
B=lambda k:comb(2*k,k)
exact=lambda i,j:F(2*(2*i+1)*(2*j+1)*B(i)*B(j),(i+j+2)*B(i+j))-1
for n in range(1,8):
    W=make(n)
    for i in range(n): assert F(sum(w[i] for w in W),len(W))==exact(i,n-1-i),(n,i)
print('mean steps from an item to the whole, all things over 1 to 7 items: = 2(2i+1)(2j+1)B(i)B(j)/((i+j+2)B(i+j)) - 1. For 7 items, by place:',[str(exact(i,6-i)) for i in range(7)])
for m in (20,100,1000,10000):
    mid=float(exact(m//2,m//2)); print('m =',m,'middle %.3f, over sqrt(m) %.4f'%(mid,mid/sqrt(m)),'| over the middle, at v = 0, .2, .6, .8, .96:',['%.4f'%(float(exact(int(m*(1+v)/2),m-int(m*(1+v)/2)))/mid) for v in (0,.2,.6,.8,.96)],'| sqrt(1-v^2):',['%.4f'%sqrt(1-v*v) for v in (0,.2,.6,.8,.96)])
print('4/sqrt(pi) =',4/sqrt(pi))
