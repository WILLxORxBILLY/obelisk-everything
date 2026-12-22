from math import prod
def parts(n):
 if n==0:yield ()
 for i in range(1,n+1):
  for tail in parts(n-i):yield (i,)+tail
f={}
for n in range(1,11):
 a=b=0
 for p in parts(n):
  if len(p)<2:continue
  w=prod(f[x] for x in p)
  d=sum(x*sum(p[i+2:]) for i,x in enumerate(p))
  a+=w<<d;b+=w
 f[n]=(1<<(n*(n-1)//2))-a
 print(n,f[n],f[n]+b)

