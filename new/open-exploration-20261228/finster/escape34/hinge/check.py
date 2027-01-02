"""Full integer polar checker, all Bernstein coefficients, no optimizer."""
import json
from itertools import combinations_with_replacement as pairs,product
from fractions import Fraction as F
assert __debug__
D=3**3 * 2**40 * 5**20
def divided(x,y):
 z,r=divmod(x,y)
 assert not r
 return z
def mul(x,y):
 return divided(x*y,D)
cols=[[0,42,300,192,128],[0,0,-516,-192,0],[84,0,0,-108,-172],[0,0,300,192,0]]
def dot(a,b):return sum(x*y for x,y in zip(a,b,strict=True))
def read(inp):
 hist=[]
 def go(node,lo,hi,path):
  if not node:
   assert hi[0]**2+48*(hi[1]-hi[2]-16)<0
   return
  k,p,W=node
  if k in range(3):
   a=hi.copy();b=lo.copy();a[k]=b[k]=(hi[k]+lo[k])//2
   assert lo[k]<a[k]<hi[k]
   go(p,lo,a,path+'0')
   go(W,b,hi,path+'1')
   return
  assert len(p)==18 and p[17]>=0
  assert len(W)==17 and all(len(z)==5 and min(z)>=0 and sum(z)==10**8 for z in W)
  assert all(isinstance(b,int) for z in W+[p,[k]] for b in z)
  # k/100000 >= .3*(sqrt(Bhi^2/3+Shi-dlo/2)-1)/Blo
  assert k>=0 and 3*(16*30000+k*lo[0])**2>=30000**2*(hi[0]**2+48*hi[1]-24*lo[2])
  t=divided(D*k,100000)
  coef=[[dot(w,r) for r in cols] for w in W]
  low=10**50;err=0
  bounds=[tuple(divided(i*D,16) for i in z) for z in zip(lo,hi)]
  for x,y in pairs(bounds[0],2):
   V=divided(mul(x,y),3);r=divided(x+y,2)
   for S,d in product(*bounds[1:]):
    A=V+S-D;g=A-d
    c=[dot(p[i:15:3],[D,r,V,S,d]) for i in range(3)]
    err=max(err,sum(map(abs,c))+S*(8*abs(p[16])+32*p[17]))
    for z in (0,divided(S*4733,1000)):
     f0=p[15]*D+p[16]*(z-divided(9*S,5))+p[17]*mul(t,d)
     f1=c[0]+p[17]*z
     for u,v in pairs([divided(D*i,250) for i in (249,251)],2):
      uv=mul(u,v)
      R=divided(3*uv-D,2)
      bc=mul(uv,z)-divided(1733*mul(S,abs(divided(u+v,2)-uv)),1000)
      shift=[dot([mul(R,A),mul(R,g),bc],w[1:]) for w in coef]
      lin=divided(mul(x+y,u+v),4)
      sq=mul(3*V,uv)
      def evalrow(i,m,n):
       h=D+mul(lin,m+n)+mul(sq,mul(m,n))
       return shift[i]+coef[i][0]*h
      for i in range(16):
       l=(i-8)*(D//8);h=l+D//8
       for j in range(3):
        a,b,e=[l]*(3-j)+[h]*j
        value=evalrow(i,b,e)+evalrow(i,a,e)+evalrow(i+(j>=1),a,b)
        if j==2:value=evalrow(i,b,e)+2*evalrow(i+1,a,b)
        rhs=3*f0+mul(f1,a+b+e)+mul(c[1],mul(a,b)+mul(a,e)+mul(b,e)-3*D//5)+3*mul(c[2],mul(mul(a,b),e))
        low=min(low,value-300*rhs)
      rhs=3*(f0+f1+divided(4*c[1],5)+c[2])
      low=min(low,3*evalrow(16,D,D)-300*rhs)
  # replace the trial constant by its printed value less 1/100000
  margin=F(low,900*D*10**8)+F(1,100000)
  assert margin>0,(path,margin)
  eps=F((p[15]-94001000)*D,err)
  hist.append((path,margin,p[15],eps))
 go(inp,[32,0,0],[88,128,288],'')
 return hist
if __name__=='__main__':
 tree=json.load(open('turn.json'))
 data=read(tree)
 print(len(data), 'leaves',len(data)*72*49,'distinct tests')
 for i in range(1,4):print('minimum',i,min(data,key=lambda x:x[i]))
 malformed=json.loads(json.dumps(tree));bad=malformed
 while bad[0]<3:bad=bad[1]
 bad[1][15]+=10**9
 try:read(malformed)
 except AssertionError:pass
 else:raise ValueError('bad leaf accepted')
 print('Corrupted dual rejected')
