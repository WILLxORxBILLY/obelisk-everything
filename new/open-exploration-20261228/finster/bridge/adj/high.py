import numpy as np
from flint import fmpq_mpoly_ctx,fmpq as Q
from math import comb,lcm
import sys, csv
if not __debug__:raise SystemExit(1)
q=lambda a:Q(a,100000)
r,u,v=fmpq_mpoly_ctx.get(['r','u','v']).gens()
P=4*q(19500)**2+Q(5,33)+20*q(18000)**2+q(1818)
R=1+9*r
p=(R+1)*u
t=(R-1)*v
M=4*(1+R**2)+2*(p*p+t*t)
U=(R+1+p)*(R-1+t)
G=((R+1)**2-p*p)*((R-1)**2-t*t)
H=8+3*M+2*R*(p*p-t*t)
D=q(1875)*U-q(838)
aa=q(22600)
floor=Q(940300,1000000)
def yp(f):
 y=floor+Q(1,20)*f+P-Q(156,100)*Q(199649,1000000)-Q(2,100)*(8+M/2)
 return -y*U**4-Q(156,100)*(q(82650)*D*U**2+q(180000)*D*D)
def poly(f):
 return Q(36,100)**2*H**2*D*U**6-yp(f)**2
def bernstein(p):
 d=tuple(int(n) for n in p.degrees())
 vals={idx:value/Q(comb(d[0],idx[0])*comb(d[1],idx[1])*comb(d[2],idx[2])) for idx,value in p.to_dict().items()}
 den=lcm(*(int(x.denominator) for x in vals.values()))
 a=np.zeros(tuple(n+1 for n in d),dtype=object)
 for idx,value in vals.items():a[idx]=int(value*den)
 for i,n in enumerate(d):
  b=np.array([[comb(j,k) for k in range(n+1)] for j in range(n+1)],dtype=object)
  a=np.moveaxis(np.tensordot(b,a,axes=([1],[i])),0,i)
 return a
def split(a,i):
 v=np.moveaxis(a,i,0)
 n=len(v)-1
 p=[];q=[]
 for j in range(n+1):
  p.append(v[0]*(2**(n-j)));q.append(v[-1]*(2**(n-j)))
  v=v[:-1]+v[1:]
 return np.moveaxis(p,0,i),np.moveaxis(q[::-1],0,i)
nodes=[]
def check(path,z):
 for j,p in enumerate(z):
  if p.min()>0:
   nodes.append((path,j))
   return
 if len(path)>32:raise ValueError(path,[p.min() for p in z])
 k=len(path)%4
 i=[0,0,1,2][k]
 a,b=zip(*(split(p,i) for p in z))
 check(path+'L',a);check(path+'R',b)
if __name__=='__main__':
 inputs=[Q(23,2)-M,M-400,Q(9,5)-U,yp(G),yp(aa*(G/5+5)-aa*aa),poly(G)]+[poly(aa*(G/w+w)-aa*aa) for w in [Q(1,2),Q(4,5),Q(2),Q(5),Q(15),Q(50)]]
 B=[bernstein(x) for x in inputs]
 check('',B)
 if '--write' in sys.argv:
    with open('high.csv','w') as out:
       out.write('path,test\n')
       for p,j in nodes:out.write(f'{p},{j}\n')
 assert [tuple(map(str,x)) for x in nodes]==[tuple(x) for x in list(csv.reader(open('high.csv')))[1:]]
 print('Three-variable high exterior marks',len(nodes),'leaves up to depth',max(len(i) for i,j in nodes))
 print('Counts by case', [sum(j==k for i,j in nodes) for k in range(len(B))])
