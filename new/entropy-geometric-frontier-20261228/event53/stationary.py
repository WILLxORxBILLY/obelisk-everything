"""Direct ordered K on every job, without log rounding or normalizing the payload."""
from fractions import Fraction as F
from collections import defaultdict
from pathlib import Path
import json
assert __debug__
seal=json.load(open('../attach52/seal.json'))
rules=json.load(open('../present50/boot.json'))['rules']
boxes=json.load(open('../present50/boxes.json'))
base=tuple(boxes[141][-1][0][1:])
def K(x,y):
 a,b=([sum(z)-i for i in z]for z in (x,y))
 return tuple(2*(a[i]*b[j]-a[j]*b[i])for i,j in [(1,2),(2,0),(0,1)])
def r(x):
 s=sum(i*(i-x[j-1])for j,i in enumerate(x))
 return sum(x)*(1 if s==sum(x)**2 else 2)
def valid(x):
 s=sum(i*(i-x[j-1])for j,i in enumerate(x))
 return 0<sum(x) and sum(x)**2<=s<=1 and s==r(x)**2>F(1,64)
def mul(c,x):return tuple(c*t for t in x)
def run(words,H,L):
 S={a:tuple(h*(j==i)for j in range(3))for a,h,i in zip('ABCabc',H+L,[0,1,2]*2)}
 jobs=[];args=[]
 for i in range(3):
  for w in words:
   st=[]
   for t in w:
    if t!='*':
     ch=chr(ord(t)+(i+ord(t.upper())-65)%3-(ord(t.upper())-65))
     st.append((t.upper(),ch));continue
    b,y=st.pop();a,x=st.pop()
    c,rev=rules[a+b]
    if rev:x,y=y,x
    g=len(jobs);S[g]=K(S[x],S[y]);args.append([x,y]);jobs.append((S[x],S[y],S[g]))
    st.append((c,g))
   assert st==[('A',g)]
 return jobs,args
H0=[F(1,2)]*3;L0=[F(1,4)]*3
J,A=run(base,H0,L0)
csv=lambda x:','.join(map(str,x))
assert A==seal['fixed'] and [csv(x[2])for x in J]==seal['fixedValues']
P=lambda a:[{x for x in j if type(x)==int}for j in a]
def mixed(keys):
 classes=defaultdict(list)
 for g,v in enumerate(keys):classes[v].append(g)
 return [ids for ids in classes.values()if len({(g%12==0)-(g%12==3) for g in ids})>1]
menu=[]
for pair in sorted({(h,l)for row in boxes for m,h,l in row[-1] if m==4}):
 j,a=run(pair,H0,L0)
 assert all(j[i][-1]==J[i][-1] for i in range(5,36,6))
 same=P(a)==P(A)
 assert not same or [[x.lower()if type(x)==str else x for x in row]for row in a]==[[x.lower()if type(x)==str else x for x in row]for row in A]
 ids=[i for i,row in enumerate(boxes)if [4,*pair]in row[-1]]
 radii=[tuple(map(r,z))for z in j]
 row=dict(words=pair,boxes=ids,shape=same,invalid=[g for g,t in enumerate(j)if not valid(t[2])],wall=[g for g,t in enumerate(j)if r(t[2])==1],
  signed=mixed(j),rad=mixed(radii),calls=[[csv(y)for y in x]for x in j],radii=[list(map(str,x))for x in radii])
 menu.append(row);print(*pair,same,'fail',row['invalid'],'cap',len(row['wall']),'mixed signed/radii',len(row['signed']),len(row['rad']))
print('totals',len(menu),sum(t['shape']for t in menu))
a,b,n=J[3]
print('directions',[(i,k,csv(K(x,y)))for i,x in enumerate([a,b,n])for k,y in enumerate([a,b,n])if sum(K(x,y))>0])
assert [(i,k)for i,x in enumerate([a,b,n])for k,y in enumerate([a,b,n])if sum(K(x,y))>0]==[(0,1),(0,2),(2,1)]
kept=[t for t in menu if t['shape']]
assert len(menu)==16 and len(kept)==11 and sum(not t['signed']for t in kept)==3 and sum(not t['rad']for t in kept)==2
assert all(t['wall']for t in kept if not t['signed'])
def closed(H,L):
 j,_=run(base,H,L)
 assert all(valid(x[-1])for x in j)
 ratios=[]
 for i in range(3):
  e=(i+1)%3;f=i-1;g=12*i
  X=4*H[f]*L[i];Y=4*L[e]*H[f];Z=4*L[i]*H[e];U=2*Z*Y;V=4*L[i]*U;W=2*X*V
  S=2*H[f]*Y;T=4*L[i]*S;O=2*L[i]*T
  assert list(map(lambda x:r(x[2]),j[g:g+12]))==[X,Y,Z,U,V,W,Y,S,T,O,Z,W/2]
  assert W==1024*H[f]**2*H[e]*L[i]**3*L[e]
  R=32*H[i]*L[e]*L[f];S0=H[i]*L[e]/(L[i]*H[e]);ratios.append((S0,R,S0*R))
  assert j[12*e+5]==tuple(mul(c,v)for c,v in zip([S0,R,S0*R],j[g+3]))
  if L==[h/2 for h in H]:
   Q=8*H[0]*H[1]*H[2]
   assert R==Q and W==H[i]*Q**2
 return dict(H=list(map(str,H)),L=list(map(str,L)),ratios=[list(map(str,z)) for z in ratios],calls=[[csv(v)for v in x] for x in j])
def iso(c):return closed([c/2]*3,[c/4]*3)
samples=[iso(x)for x in [F(99,100),F(1),F(101,100)]]
ha=[F(51,100),F(1,2),F(25,51)]
samples.extend([closed(ha,[h/2 for h in ha]),closed(ha,L0)])
for row in samples:print('H',*row['H'],'L',*row['L'],'ratios',*row['ratios'])
from itertools import combinations,product
def variants(w):
 for s in combinations([i for i,c in enumerate(w)if c!='*'],4):
  yield ''.join(c.lower() if i in s else c.upper()for i,c in enumerate(w))
allrows=[]
for pair in product(*map(variants,base)):
 if sorted(pair[0])!=sorted(pair[1]):continue
 j,a=run(pair,H0,L0)
 assert P(a)==P(A) and all(j[i][-1]==J[i][-1]for i in range(5,36,6))
 allrows.append(dict(words=pair,bad=[g for g,t in enumerate(j)if not valid(t[2])],
     wall=[g for g,t in enumerate(j)if r(t[2])==1],mixed=mixed(j),rMixed=mixed([tuple(map(r,x))for x in j])))
legal=[t for t in allrows if not t['bad']]
interior=[t for t in legal if not t['wall']]
sole,=[t['words']for t in interior if not t['mixed']]
assert sole==('Ac*ABc*ab****','AacBc****Ab**')
for cls in (allrows,legal,interior):print('pairs, signed pure, radii pure',len(cls),sum(not t['mixed']for t in cls),sum(not t['rMixed'] for t in cls))
assert (len(legal),len(interior))==(191,59)
j,a=run(sole,H0,L0)
assert j[0][0]==mul(F(1,2),j[13][0]) and j[0][1]==mul(2,j[13][1]) and j[0][2]==j[13][2]
# No extra physical direction labels on the handles. Two existing high axes.
H=[tuple(F(i==k,2)for k in range(3))for i in range(3)]
rays=set(mul(1/r(v),v)for x in j for v in x)
assert len(rays)==6
def accept(x,y):
 z=K(x,y)
 if sum(z)<=0:return False
 assert r(z)>F(1,8) and r(z)**2==sum(i*(i-z[k-1])for k,i in enumerate(z))
 if r(z)>1:return False
 assert valid(z)
 return True
def moves(x,y):return (accept(x,y),accept(y,x))
def direction(x):return tuple(moves(x,y)for y in H[:2])
D={direction(mul(F(1,4),e)):e for e in rays}
assert len(D)==6
T=[K(H[i],H[(i+1)%3])for i in range(3)]
assert all(valid(t)and r(t)==1 for t in T)
def read(x):
 bits=direction(x);e=D[bits]
 assert e==mul(1/r(x),x)
 # Choose a tangent by direction only. A successful probe is a null of twice the unknown radius.
 for i,t in enumerate(T):
  for rev in (0,1):
   def op(x,y):return K(y,x)if rev else K(x,y)
   code=op(e,t)
   if sum(code)!=2:continue
   z=op(x,t)
   assert valid(z)and r(z)==2*r(x)
   k=next(k for k,h in enumerate(H)if sum(K(code,h))>0)
   passed=accept(z,H[k])
   assert passed==(r(x)==F(1,4))
   return dict(direction=bits,tangent=i,swap=rev,second=k,passWall=passed)
 raise AssertionError
steps=[[read(v)for v in x[:2]] for x in j]
assert not mixed([str(s)for s in steps])
assert mixed([str([direction(v)for v in x[:2]])for x in j])
# Every dyadic contact across six rays, including all forbidden orders
for x,y in product(rays,repeat=2):
 z=K(x,y)
 if sum(z)>0:
  assert r(z) in (2,4)and mul(1/r(z),z)in rays
print('Alternative',sole,'call classes',len(set(j)),'directions',len(D),'successful cap reader on all 36')
out=dict(base=base,menu=menu,samples=samples,variants=allrows,alt=dict(words=sole,calls=[[csv(y) for y in x]for x in j],args=a,tests=steps))
Path('stationary.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
