from pathlib import Path
from itertools import product
E=[22,41,73,134,97,146,148,104];U=[230,217,185,118,110,157,155,103]
WA=[1,-2,48];WB=[3,58,-202];WN=[1,2,2]
def p(n):return n.bit_count()&1
def B(r,x,y):
 v=0
 for i,z in enumerate(r):
  if x>>i&1:v^=z
 return p(v&y)
def eta(r,a,b):return sum(((b>>i)&1)^p(r[i]&b&((1<<i)-1)) for i in range(8) if a>>i&1)&1
def R(r,a,b,inv=False):
 x,sa=a;y,sb=b
 if not B(r,x,y):return b
 return x^y,sa^sb^eta(r,x,y)^int(inv)
def path(r,b,word):
 for a in word:b=R(r,(abs(a),int(a<0)),b)
 return b
def inverse(word):return [-a for a in reversed(word)]
def prod(r,a,b):
 x,s=a;y,t=b
 assert B(r,x,y)
 return x^y,s^t^eta(r,x,y)
def stage(rows,a,b,e,r):
 c=R(rows,a,b);r1=R(rows,c,r);c1=R(rows,e,c)
 r2=R(rows,c1,r1,True);c2=R(rows,e,c1,True);b2=R(rows,a,c2,True)
 assert c2==c and b2==b
 return r2
def nand(rows,x,y,r=(48,0)):
 a=path(rows,x,WA);b=path(rows,y,WB);r1=stage(rows,a,b,(1,0),r);r2=path(rows,r1,WN)
 assert path(rows,a,inverse(WA))==x and path(rows,b,inverse(WB))==y
 return r2
def prep(rows):
 fixed={1<<i:(1<<i,0) for i in range(8)}
 for a,b in [(16,32),(2,48),(8,50),(2,8),(128,10),(64,138),(1,2),(64,128)]:
  v=prod(rows,fixed[a],fixed[b]);fixed[v[0]]=v
 return fixed
def prove_runtime():
 for chart,rows in [('E',E),('U',U)]:
  f=prep(rows);assert f[58]==(58,1) and f[202]==(202,1) and f[3]==(3,0) and f[48]==(48,0) and f[192]==(192,0)
  for i,sg in product(range(2),repeat=2):
   assert path(rows,(48^i,sg),WA)==((1,2)[i],sg)
   assert path(rows,(48^i,sg),WB)==((192,8)[i],sg)
   assert path(rows,(48^i,sg),WN)==(48^(1^i),sg)
   # exact inverse source-free grade negation is not substituted for signed inverse
   assert path(rows,path(rows,(48^i,sg),WA),inverse(WA))==(48^i,sg)
  for a,b,sa,sb in product(range(2),repeat=4):
   x=(48^a,sa);y=(48^b,sb);v=nand(rows,x,y)
   assert v==(48^(1^(a&b)),0)
   # Four NANDs produce XOR, fresh initialized result for every gate; preserve original x,y.
   c=nand(rows,x,y);d=nand(rows,x,c);e=nand(rows,y,c);z=nand(rows,d,e)
   assert z==(48^(a^b),0)
  print(chart,'eight positive prep products; all input signs; NAND and four-NAND XOR pass')
def fixture(chart,rows):
 names=['p'+str(i) for i in range(8)]
 ls=['model Macro'+chart+' { port ['+','.join(names)+'] compare = '+str([[B(rows,1<<i,1<<j) for j in range(8)] for i in range(8)])+' }']
 ls+=['r0=produce(p4,p5)','r1=other(r0,p0)','g50=produce(p1,r0)','g58=produce(p3,g50)','g10=produce(p1,p3)','g138=produce(p7,g10)','g202=produce(p6,g138)','s3=produce(p0,p1)','bzero=produce(p6,p7)']
 for v,(a,b) in enumerate(product(range(2),repeat=2)):
  x=['r0','r1'][a];y=['r0','r1'][b]
  ls+=['a'+str(v)+'=turn(r0,turn(p1,turn(p0,'+x+')))','b'+str(v)+'=turn(g202,turn(g58,turn(s3,'+y+')))','c'+str(v)+'=turn(a'+str(v)+',b'+str(v)+')','d'+str(v)+'=turn(c'+str(v)+',r0)','e'+str(v)+'=turn(p0,c'+str(v)+')','h'+str(v)+'=turn(e'+str(v)+',d'+str(v)+')','g'+str(v)+'=turn(p0,e'+str(v)+')','f'+str(v)+'=turn(a'+str(v)+',g'+str(v)+')','out'+str(v)+'=turn(p1,turn(p1,turn(p0,h'+str(v)+')))','xa'+str(v)+'=turn(p0,turn(p1,turn(r0,a'+str(v)+')))','yb'+str(v)+'=turn(s3,turn(g58,turn(g202,f'+str(v)+')))','zero'+str(v)+'=[0,0,0,0,0,0,0,0]','delta'+str(v)+'=other(out'+str(v)+','+('r0' if a&b else 'r1')+')','dx'+str(v)+'=other(xa'+str(v)+','+x+')','dy'+str(v)+'=other(yb'+str(v)+','+y+')','prove force(zero'+str(v)+',0,delta'+str(v)+',0)','prove force(zero'+str(v)+',0,dx'+str(v)+',0)','prove force(zero'+str(v)+',0,dy'+str(v)+',0)']
 # All exact grade turns; sign-sensitive inverse not expressed by this evaluator.
 root=Path(__file__).resolve().parent
 for folder,lines in [('fixtures',ls),('inverted',['refute '+s[6:] if s.startswith('prove ') else s for s in ls])]:
  out=root/folder;out.mkdir(exist_ok=True);(out/(chart+'.obl')).write_text('\n'.join(lines)+'\n')

def shortest_checks():
 # Shared positive production closure with equal signed parity.
 S={1<<i for i in range(8)}
 while True:
  T=S|{a^b for a in S for b in S if B(E,a,b)==B(U,a,b)==1 and eta(E,a,b)==eta(U,a,b)}
  if S==T:break
  S=T
 assert len(S)==88
 start=((48,0),(49,0),(48,0),(49,0))
 goal={((1,0),(2,0),(1,0),(2,0)),((192,0),(8,0),(192,0),(8,0)),((49,0),(48,0),(49,0),(48,0))}
 def step(st,a,se,su):return tuple(R(E if i<2 else U,(a,se if i<2 else su),v) for i,v in enumerate(st))
 choices=[(a,e,u) for a in sorted(S) for e,u in product(range(2),repeat=2)]
 checks=0
 for a in choices:
  st=step(start,*a);assert st not in goal;checks+=1
  for b in choices:
   assert step(st,*b) not in goal;checks+=1
 print('all 1- and 2-quarter transports rejected on full 88 common supply, including chart-dependent signs:',checks)

if __name__=='__main__':
 shortest_checks()
 prove_runtime()
 for c,r in [('E',E),('U',U)]:fixture(c,r)
