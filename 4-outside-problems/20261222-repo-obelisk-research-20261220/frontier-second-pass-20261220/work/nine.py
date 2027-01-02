import json,sys,hashlib,csv
from pathlib import Path as P
from fractions import Fraction as F
d=P.home()/'Developer/obelisk-frontier/lanes/evenclifford'
sys.dont_write_bytecode=True
sys.path.insert(0,str(d))
import model_n9 as m
def walk(t,s=''):
 if 'cert' in t:yield s,t
 elif 'left' in t:
  yield from walk(t['left'],s+'L');yield from walk(t['right'],s+'R')
def residuals(node):
 bx=tuple(F(*v) for v in node['box'])
 bl,bu,_,_,_,_,lo,hi=bx[:8]
 u=max(m.D_MIN_THM2,2*lo*(1-bu*bu));v=hi*F(119,20)*(1-bl*bl)
 if bl:v=min(v,-4*m.log_bounds(bl)[0])
 v=v if v>u else u+F(1,1000)
 a,b=[m.exp_ub(F(3,4)*x) for x in (u,v)]
 s=(b-a)/(v-u)
 c=a-u*s
 e={4:2,**{13+i:j for i,j in enumerate(range(4,19,2))}}
 corrected={0:c,**{i:v*s*hi for i,v in e.items()}}
 lam,sig,gam,nu=node['cert']
 vals=[[],[],[],[]];bound=0
 for j in range(3):
  feat,eq,ge,pwr=m.block(bx,j)
  base=[F(0)]*29
  def plus(row,coeff):
   for i,x in row.items():base[i]+=coeff*x
  for coeff,row in zip(lam,feat):plus(row,coeff)
  plus(eq[0],sig[j])
  for i,w in gam:
   if i//len(ge)==j:
    plus(ge[i%len(ge)],w)
    if i%len(ge)==19:bound+=w
  for z in range(4):
   temp=base.copy()
   if z&1:plus({0:m.D_MIN_THM2},sum(w for i,w in gam if i==j*len(ge)+19))
   if z!=3:plus(pwr if z==0 else corrected,lam[23])
   vals[z].append((base[0]+32*sum(map(abs,base[1:])))/nu+F(9,10))
   base=temp
 return lam[23],bound,[max(y) for y in vals]
for p in [d/'model_n9.py',d/'cover_n9.json']: print(p,hashlib.sha256(p.read_bytes()).hexdigest())
with open('Nine.csv','w') as f:
 w=csv.writer(f);w.writerow(['leaf','branch','cubic multiplier','lower cutoff weight','old fails','both corrected fail','cubic only fails','omit cubic and weaken cutoff fails','old max normalized defect','both corrected max normalized defect'])
 out=[]
 for i,(s,t) in enumerate(walk(json.loads((d/'cover_n9.json').read_text()))):
  l,b,r=residuals(t);flags=[int(z>=0) for z in r];out.append([l>0,b>0]+flags);w.writerow([i,s,l,b,*flags,float(r[0]),float(r[1])])
print(len(out),list(map(sum,zip(*out))))
print('both differs',sum(x[3]!=x[4] for x in out),'cubic differs',sum(x[0]!=x[4] for x in out))
