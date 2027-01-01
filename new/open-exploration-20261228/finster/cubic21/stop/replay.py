from fractions import Fraction as Q
import csv
assert __debug__
k=Q(40,49)
def read(f):
 with open(f+'.csv') as a:
    r=csv.reader(a);next(r)
    for row in r:yield list(map(Q,row))
r=read('false')
for j in range(5,41):
 e=Q(1,2**j);u=Q(1,16)+15*e
 n=15
 while (n-14)*u*u<=1:n+=1
 assert next(r)==[j,e,-k*e,k*16*e/u,k*240*e**2,u**2,n]
 assert n<271
assert next(r,None)==None
print('36 scalar levels, threshold tested by inequalities')
r=read('levels')
for j in (1,4,8,12,16):
 g=Q(1,16)+Q(j,3840)
 for m in range(1,14):
    t=16-m;l=g/(1-m*g);L=k*(t*g)**2*(1-l)
    d=k*t*g*g*(t*l-1)
    assert l<=Q(1,t-1)
    for n in range(1,t):
        # A retained pair of unequal labels occurs with probability n(n-1)/t(t-1).
        v=k*(t*g)**2*(Q(1,n)-l)
        assert next(r)==[j,m,t,n,Q(t-n,n*(t-1)),L,d,v]
        assert (v==0)==(j==16 and n==t-1)
assert next(r,None)==None
print('All exchangeable subset controls agree')
for t in range(3,201):
 for n in range(1,t):
    eta=Q(t-n,n*(t-1))
    assert eta<=Q(1,n) and eta*(t-1)**2>=1
    assert (eta*(t-1)**2==1)==(n==t-1)
print('All tail budgets through size 200')
