from fractions import Fraction as F
from math import isqrt
from pathlib import Path as P
from hashlib import sha256
import zipfile,csv
def sha(b):return sha256(b).hexdigest()
def cv(x):return x if isinstance(x,I) else I(x)
class I:
 def __init__(self,a,b=None):self.a=F(a);self.b=F(a if b==None else b);assert self.a<=self.b
 def __add__(x,y):y=cv(y);return I(x.a+y.a,x.b+y.b)
 __radd__=__add__
 def __neg__(x):return I(-x.b,-x.a)
 def __sub__(x,y):return x+-cv(y)
 def __rsub__(x,y):return cv(y)+-x
 def __mul__(x,y):
  y=cv(y);vals=[a*b for a in (x.a,x.b) for b in (y.a,y.b)];return I(min(vals),max(vals))
 __rmul__=__mul__
 def __truediv__(x,y):y=cv(y);assert y.a>0;return x*I(1/y.b,1/y.a)
 def sqrt(x):
  q=10**16
  return I(F(isqrt(int(q*q*x.a)),q),F(isqrt(int(q*q*x.b))+1,q))
def partitions(l,r,n):
 s=(F(r)-F(l))/n
 for i in range(n):yield I(F(l)+i*s,F(l)+(i+1)*s)
with open('FisherIntervals.csv','w') as f:
 w=csv.writer(f);w.writerow(['i','j','lambda lower','mu upper','height lower','major upper','minor lower','minor upper','offdiagonal modulus upper'])
 for i,b in enumerate(partitions('.002','.014',13)):
  for j,y in enumerate(partitions('1.48','1.50',11)):
   t=I('.0050233','.0050235');Q=I(10,'10.01');g=I('.95319','.95320')
   h=1-b;z=(2-b)*y;u=1+Q*t*t/4;v=Q*t/2;H=h+z*z
   a=(1+b)*(1+b)*(u-(g+v)*h);d=(1-2*b)*(1-2*b)*(u+g+v);r=g*(1+b)*(1-2*b)*z
   gap=((a-d)*(a-d)+4*r*r).sqrt();rho=2*r/(d-a+gap);den=1+rho*rho
   assert (a+d+gap).a>7 and (a+d-gap).b<F('-3.4') and H.a>9 and (u+v*b).b<F('1.001')
   U=I(1,'1.01025');S=h-I(0,'.01025')
   w11=-h*U*U/H;w12=z*U*S/H;w22=S*S/H
   major=(w11*rho*rho+2*rho*w12+w22)/den;minor=(w11-2*rho*w12+w22*rho*rho)/den;off=(rho*(w11-w22)+w12-rho*rho*w12)/den
   assert major.b<F('.36') and F('-.37')<minor.a<=minor.b<0 and max(abs(off.a),abs(off.b))<F('.045')
   w.writerow([i,j,*[float(x) for x in [(a+d+gap).a/2,(a+d-gap).b/2,H.a,major.b,minor.a,minor.b,max(abs(off.a),abs(off.b))]]])
s=F(106,11)
assert 2*F('10.01')+F('8.8')*s+F('1.001')*F('1.03')**4*s*s/9<117
assert 117*F('.01025')/F('1.7')<F('.85')**2 and s<F('3.11')**2
assert F('.36')*F('1.55')**2+F('.09')*F('1.55')*F('.85')<1
assert (F('.09')*F('3.11')*F('.85')+F('.37')*117*F('.014')/F('6.8'))**2+F('.94')**2<1
assert 117*F('.007')**2/F('3.5')<F('.05')**2
lo=(F('1.55')*F('.94'))**2;up=117*F('.0065')*(F('2.25')/F('3.5')+F('1.55')**2/F('1.7'))
assert up<lo
print('143 boxes pass. W squared <=',up,'vs >',lo,'decimals',float(up),float(lo),flush=True)
with open('Certificates.csv','w') as f:
 w=csv.writer(f);w.writerow(['manifest','path','expected','actual','same'])
 folder=P.home()/'Developer/obelisk-v7/research/v7/eight-mode-proof'
 for m in folder.rglob('SHA256SUMS'):
  for line in m.read_text().splitlines():
   if not line.strip() or line.startswith('#'):continue
   k,sub=line.split(None,1);p=m.parent/sub;z=sha(p.read_bytes()) if p.is_file() else ''
   w.writerow([m,p,k,z,k==z])
 base=folder.parent/'codex-sources/worktrees/dynamism-readout/obelisk-v3/engine/coherent_bridge/certificates/eta3_four_mode_equality'
 print('bundle',base.is_dir())
 for p in sorted((P.home()/'Downloads').glob('obelisk-eta3*.zip')):
  z=zipfile.ZipFile(p);assert z.testzip() is None
  key=sha(p.read_bytes());exp='bfd6baa5d25beb5cdfbc6cd4be904dc733cd522b053eec040edd2fb5d191ff8a' if 'full-pair-F4' in p.name else ''
  w.writerow(['archive CRC pass',p,exp,key,exp==key if exp else ''])
  if exp:
   assert exp==key
   for n in z.namelist():
    if n.endswith('/'):continue
    raw=sha(z.read(n));loc=base/n;got=sha(loc.read_bytes()) if loc.is_file() else ''
    w.writerow([p,n,raw,got,raw==got])
