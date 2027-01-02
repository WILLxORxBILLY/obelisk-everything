from pathlib import Path
from itertools import product
E=[22,41,73,134,97,146,148,104];U=[230,217,185,118,110,157,155,103]
def p(n):return n.bit_count()&1
def B(r,x,y):
 v=0
 for i,z in enumerate(r):
  if x>>i&1:v^=z
 return p(v&y)
def eta(r,a,b):
 return sum(((b>>i)&1)^p(r[i]&b&((1<<i)-1)) for i in range(8) if a>>i&1)&1
def signed(r,a,b,inverse=False):
 x,sa=a;y,sb=b
 if not B(r,x,y):return b
 return x^y,sa^sb^eta(r,x,y)^int(inverse)
def stage(rows,a,b,e,r):
 c=signed(rows,a,b)
 r1=signed(rows,c,r)
 c1=signed(rows,e,c)
 r2=signed(rows,c1,r1,True)
 c2=signed(rows,e,c1,True)
 b2=signed(rows,a,c2,True)
 assert c2==c and b2==b
 return r2
root=Path(__file__).resolve().parent
for chart,R in [('E',E),('U',U)]:
 checks=0
 for p0,q0,sa,sb,se,sr in product(range(2),repeat=6):
  a=(2 if p0 else 1,sa);b=(8 if q0 else 192,sb);e=(1,se)
  for r in (48,49,58):
   initial=(r,sr);o=stage(R,a,b,e,initial)
   if p0&q0:
    if r==48:expect=(49,sr^se)
    elif r==49:expect=(58,sr^sa^sb^se^1)
    else:expect=(48,sr^sa^sb^1)
    assert o==expect
   else: assert o==initial
   assert stage(R,a,b,e,stage(R,a,b,e,o))==initial
   checks+=1
 print(chart,'signed complete branches',checks)
 # grade-level dictionary fixtures for all 12 input/output-trit combinations.
 names=['p'+str(i) for i in range(8)]
 lines=['model Trit'+chart+' { port ['+','.join(names)+'] compare = '+str([[B(R,1<<i,1<<j) for j in range(8)] for i in range(8)])+' }',
 'bzero = produce(p6,p7)','rzero = produce(p4,p5)','rone = other(rzero,p0)','rtwo = other(rzero,other(p1,p3))']
 for k,(pa,qb,t) in enumerate(product(range(2),range(2),range(3))):
  a='p1' if pa else 'p0';b='p3' if qb else 'bzero';r=['rzero','rone','rtwo'][t]
  lines+=['c'+str(k)+' = turn('+a+','+b+')','u'+str(k)+' = turn(c'+str(k)+','+r+')','d'+str(k)+' = turn(p0,c'+str(k)+')','o'+str(k)+' = turn(d'+str(k)+',u'+str(k)+')','backc'+str(k)+' = turn(p0,d'+str(k)+')','backb'+str(k)+' = turn('+a+',backc'+str(k)+')']
  expected=['rzero','rone','rtwo'][(t+int(pa&qb))%3]
  lines+=['read delta'+str(k)+' = other(o'+str(k)+','+expected+')','read restore'+str(k)+' = other(backb'+str(k)+','+b+')','read zero'+str(k)+' = [0,0,0,0,0,0,0,0]','prove force(zero'+str(k)+',0,delta'+str(k)+',0)','prove force(zero'+str(k)+',0,restore'+str(k)+',0)']
 outdir=root/'fixtures';outdir.mkdir(exist_ok=True);inv=root/'inverted';inv.mkdir(exist_ok=True)
 (outdir/(chart+'.obl')).write_text('\n'.join(lines)+'\n')
 (inv/(chart+'.obl')).write_text('\n'.join('refute '+l[6:] if l.startswith('prove ') else l for l in lines)+'\n')
