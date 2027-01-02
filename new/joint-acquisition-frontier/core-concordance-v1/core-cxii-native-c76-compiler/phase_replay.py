from itertools import product
E=(22,41,73,134,97,146,148,104);U=(230,217,185,118,110,157,155,103)
def B(r,x,y):return sum((r[i]&y).bit_count() for i in range(8) if x>>i&1)&1
def Q(r,x):return (x.bit_count()+sum((r[i]&x&((1<<i)-1)).bit_count() for i in range(8) if x>>i&1))&1
def eta(r,a,b):return sum(((b>>i)&1)^((r[i]&b&((1<<i)-1)).bit_count()&1) for i in range(8) if a>>i&1)&1
def turn(r,a,b,inv=False):
 x,sa=a;y,sb=b
 return (x^y,sa^sb^eta(r,x,y)^int(inv)) if B(r,x,y) else b
def path(r,b,word):
 for a in word:b=turn(r,(abs(a),int(a<0)),b)
 return b
WA=[1,-2,48];WB=[3,58,-202]
def inverse(word):return [-a for a in reversed(word)]
def stage(rows,a,b,e,r,rev=False):
 c=turn(rows,a,b);c1=turn(rows,e,c)
 if rev:
  r1=turn(rows,c1,r);return turn(rows,c,r1,True)
 r1=turn(rows,c,r);return turn(rows,c1,r1,True)
def and_gate(r,x,y,out,rev=False):
 a=path(r,x,WA);b=path(r,y,WB)
 result=stage(r,a,b,(1,0),out,rev)
 assert path(r,a,inverse(WA))==x and path(r,b,inverse(WB))==y
 return result
phase=min(a for a in range(1,256) if all(Q(r,a) and not B(r,a,48) and B(r,a,49) for r in (E,U)))
print("phase actor",phase)
for r in [E,U]:
 for a,b,c,d,sa,sb,sc,sd in product(range(2),repeat=8):
  xs=[(48^a,sa),(48^b,sb),(48^c,sc),(48^d,sd)]
  u=and_gate(r,xs[0],xs[1],(48,0));v=and_gate(r,xs[2],xs[3],(48,0));w=and_gate(r,u,v,(48,0))
  assert w==(48^(a*b*c*d),0)
  w=path(r,w,[phase,phase])
  w=and_gate(r,u,v,w,rev=True)
  u=and_gate(r,xs[0],xs[1],u,rev=True);v=and_gate(r,xs[2],xs[3],v,rev=True)
  assert (u,v,w)==((48,0),(48,0),(48,a*b*c*d))
print("512 signed input tuples, clean graded scratch and exact cocycle sign")
