"""Reconstruct using actual diagonal products and the pair-of-packets identity."""
from fractions import Fraction as Q
from csv import reader
assert __debug__
def price(i,j):
 m=[4*int(i==j==k) for k in range(4)]
 return (215*sum(x*x for x in m)-45*sum(m)**2)/Q(1000)-Q(47,50)/16
A=[[price(i,j) for i in range(4)] for j in range(4)]
r=-A[0][1]/(2*(A[0][0]-A[0][1]))
def mixed(i,j):return r*r*A[0][0]+2*r*(1-r)*A[i][0]+(1-r)**2*A[i][j]
v=sum(mixed(i,i)-mixed(i,j) for i in range(1,4)for j in range(1,4))/Q(9)
assert (A[0][0]+A[0][1])*r+A[0][1]*(1-2*r)<0
with open('bounds.csv') as f: rows=list(reader(f))[1:]
assert len(rows)==273
for k,row in enumerate(rows):
 j,n,t,x,g,d,w=map(Q,row)
 assert j==k//21 and n==10**int(j) and 20*t==k%21
 assert 25*n*x==68*t*t and g*200*7*10000==2 and d*591==200*g and w*n==v
# upper rational isolate sqrt(5/2), check threshold from squared separation
assert 5*36*2<19**2 and (Q(1,10)*5/2-5)**2>9*Q(5,2)
assert 1010000*(1-Q(4,5))**4==16*101
print('PASS all residual budget rows and compact diagonal products. No global optimization.')
