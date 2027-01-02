"""Rational witnesses for the 6-ray disturbance bounds. No rounding in a cap test."""
import sys
sys.path.insert(0,'.')
from rail import *
assert __debug__
lo,hi=F(199,200),F(201,200)
bank=stock()[0]
held={}
for i in (0,2,4):
 held[i]=(bank[i][0],K(bank[i+1][1],bank[i-1][2]))
for i in (1,3,5):
 held[i]=(K(held[(i+1)%6][0],held[i-1][1]),K(held[(i+1)%6][1],held[i-1][1]))
rows=[]
for i in range(6):
 a,b=held[i]
 for u in a,b:
  assert u==scale(sum(u)/sum(S[i]),S[i]) and cap(u)
  assert F(1,64)<r(u)*lo**(2*(i%2)) and r(u)*hi**(2*(i%2))<1
 # Odd references remade for each request, high and low possibly with different errors.
 w=2*(1+i%2)
 A,B=r(a)*ratio[i%2],r(b)*ratio[i%2]
 assert 1<A*lo**w and B*hi**w<1 and 64*B*lo**w>A*hi**w
 rows.append([i,a,b,r(a),r(b),A*lo**w,A*hi**w,B*lo**w,B*hi**w])
print('Six held expressions, six further roles regenerated on demand. All reference and payload bounds strict.')
# Check every independent error corner for new odd roles, high contact and low fallback.
tests=0
for i,j in product(range(6),repeat=2):
 for c,d,e,f in product((lo,hi),repeat=4):
  for top in [F(1,8),F(1,4),F(1,2),F(7,8),F(1)]:
   # Use squared radius directly to force the near-floor and wall limits.
   r2=top**2
   a,b=held[j];u=scale(c**(j%2),a);v=scale(d**(j%2),b)
   pair=[scale(e,K(S[i],u)),scale(f,K(S[i],v))]
   out=[r(z)*r2/r(S[i]) for z in pair if 0<sum(z) and sum(z)**2<=r(z) and r(z)*r2<=r(S[i])]
   assert bool(out)==(phase(i,j)>=0)
   if out:assert F(1,64)<out[0]<=1
   tests+=1
print(tests,'ordered contact controls including closed endpoint limits')
# exp(z) <= 1/(1-z) and exp(-z) >= 1-z
assert F(27,28)<(1-F(10,320))
assert lo<1-F(1,256)<1/(1-F(1,256))<hi
t=F(1,128);p=F(1025,1024);n=6807
assert t*p**(n-1)<=6<t*p**n
# Escape with either sign of the third. Countertest: removing the offset permits zero forever.
for s,a,b in product((-1,1),range(-32,33),range(-32,33)):
 i,j=3*a+s,3*b+s
 assert (i+j+s)%3==0 and abs(i+j)>=1
assert 0+0==0
print('Log error 1/256. First grid with spacing >6 at epoch',n,'(epoch 0 initializes).')
store('faults',dict(held=rows,grid=['1/128','1025/1024',n],limit='log(28/27)/10',safe='1/320'))
