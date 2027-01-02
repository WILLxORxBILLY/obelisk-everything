from functools import lru_cache
from fractions import Fraction as F
from math import log2
def phi(b):
    b=float(b)
    if b==1:return 1.
    p=(1+b)/2
    return 1+p*log2(p)+(1-p)*log2(1-p)
def q(x,m,e):
    y=sum(((x>>(2*i))&1)*((x>>(2*i+1))&1) for i in range(m))&1
    return y^(((x&1)^((x>>1)&1)) if e else 0)
def each(x):
    while x:
        v=x&-x;yield v.bit_length()-1;x^=v
for m in (1,2,3):
  n=2*m;N=1<<n;full=(1<<N)-1
  masks=[sum(1<<x for x in range(N) if (a&x).bit_count()&1) for a in range(1,N)]
  @lru_cache(None)
  def splits(A):
      z=set()
      for h in masks:
          X=A&h
          if X and X!=A:
              Y=A^X;z.add((min(X,Y),max(X,Y)))
      return tuple(z)
  allsets={full};front=[full]
  while front:
      A=front.pop()
      for X,Y in splits(A):
          for Z in (X,Y):
              if Z not in allsets:allsets.add(Z);front.append(Z)
  kernels=[A for A in allsets if A&1]
  for e in (0,1):
      Q=sum(1<<x for x in range(N) if q(x,m,e))
      def bias(A):return F(abs(A.bit_count()-2*(A&Q).bit_count()),A.bit_count())
      @lru_cache(None)
      def exact(A):
          if bias(A)==1:return 0,0.,1
          vals=[(1+max(exact(X)[0],exact(Y)[0]),1+(exact(X)[1]+exact(Y)[1])/2,exact(X)[2]+exact(Y)[2]) for X,Y in splits(A)]
          return tuple(min(x[i] for x in vals) for i in range(3))
      assert exact(full)==(m+1,m+1-2**-m,2**(m+1)-1),exact(full)
      @lru_cache(None)
      def budget(A,k):
          b=float(bias(A));P=phi(b)
          if k==0 or b==1:return b,P
          vals=[(b,P)]+[tuple((xx+yy)/2 for xx,yy in zip(budget(X,k-1),budget(Y,k-1))) for X,Y in splits(A)]
          return max(x[0] for x in vals),max(x[1] for x in vals)
      for k in range(m+2):
          expected=(2**-m,phi(2**-m)) if k==0 else (1.,1.) if k==m+1 else (2.**(k-m-1),2**-k*phi(2**(k-m))+(1-2**(1-k))*phi(2**(k-m-1)))
          got=budget(full,k)
          assert max(abs(a-b) for a,b in zip(expected,got))<1e-12,(m,e,k,got,expected)
      fixed={}
      for K in kernels:
          d=K.bit_count().bit_length()-1;k=n-d
          ks=list(each(K));todo=set(range(N));sumb=F(0);sumphi=0.;ct=0
          while todo:
              x=min(todo);cos={x^y for y in ks};todo-=cos
              A=sum(1<<v for v in cos);b=bias(A);sumb+=b;sumphi+=phi(b);ct+=1
          old=fixed.get(k,(F(0),0.))
          fixed[k]=(max(old[0],sumb/ct),max(old[1],sumphi/ct))
      for k,(b,p) in fixed.items():
          d=n-k;rmin=max(0,d-m);s=d-2*rmin
          assert b==F(1,1<<((d+1)//2))
          assert abs(p-2**-s*phi(2**-rmin))<1e-12
      print('rank',n,'Arf',e,'affine subspaces',len(allsets),'exact',exact(full),'all fixed/adaptive budgets PASS',flush=True)
