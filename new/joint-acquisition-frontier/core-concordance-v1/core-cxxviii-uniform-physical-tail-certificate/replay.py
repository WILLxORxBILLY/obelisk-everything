from fractions import Fraction as F
# Classical two-memory-state exact instrument, returned symbol b and new memory z.
# Conditional non-reset emits input bit and leaves memory; reset emits the input bit but always refreshes tau.
# For refreshed tau, non-reset must produce product, so use a toy non-reset with output input-independent
# and memory bit retained; second example output depends on input and reset occurs while output remains recorded.
def instrument(c,mode):
 E={}
 for x in range(2):
  for y in range(2):
   for z in range(2):
    reset=((1-c)*F(1,2) if y==x else 0)
    residual=(c if y==0 and z==x else 0)
    E[x,y,z]=reset+residual
  assert sum(E[x,y,z] for y in range(2) for z in range(2))==1
 return E
def step(d,E):
 r={}
 for (hist,x),a in d.items():
  for y in range(2):
   for z in range(2):r[hist+(y,),z]=r.get((hist+(y,),z),0)+a*E[x,y,z]
 return r
def marginal(d):
 out={}
 for (hist,x),a in d.items():out[hist]=out.get(hist,0)+a
 return out
def norm(d):return sum(abs(x) for x in d.values())
def dist(d):
 # l1 distance to {Y tensor tau}, per history minimizer any Y between 2d0,2d1
 P=marginal(d);return sum(abs(d.get((h,0),0)-d.get((h,1),0)) for h in P)
for c in [F(0),F(1,4),F(1,2),F(3,4),F(9,10)]:
 E=instrument(c,0);d={((),0):F(1),((),1):F(-1)};hist=[]
 for n in range(7):
  hist.append((norm(marginal(d))/2,dist(d)))
  assert dist(d)<=2*c**n
  d=step(d,E)
 for i,(leak,ds) in enumerate(hist):
  for later,_ in hist[i:]:assert later<=leak+ds
print('exact classical complete-output instrument controls',5*7)
