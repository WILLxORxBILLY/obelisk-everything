import json,sys
from itertools import combinations
from random import Random
D=16;P=list(combinations(range(D),2));idx={ij:k for k,ij in enumerate(P)}
def p(x):return x.bit_count()&1
def wedge(x,y):return sum((((x>>i&1)*(y>>j&1))^((x>>j&1)*(y>>i&1)))<<k for k,(i,j) in enumerate(P))
def clique(H):return sum(1<<k for k,(i,j) in enumerate(P) if H>>i&1 and H>>j&1)
def rows(M):
 a=[0]*D
 for k,(i,j) in enumerate(P):
  if M>>k&1:a[i]|=1<<j;a[j]|=1<<i
 return a
def decomp(M):
 g=[]
 while M:
  i,j=P[(M&-M).bit_length()-1];r=rows(M);a,b=r[i],r[j]
  M^=wedge(a,b);g.append((a,b))
 return g
def add(piv,x,code):
 while x:
  k=x.bit_length()-1
  if k in piv:
   a,c=piv[k];x^=a;code^=c
  else:piv[k]=(x,code);return True
 return False
def decode(piv,x):
 code=0
 while x:
  k=x.bit_length()-1;a,c=piv[k];x^=a;code^=c
 return code
def compile(s):
 L=((s&255)<<8)|(s>>8);h=s.bit_count();assert p(s&L)==0 and p((s&255)&(s>>8))==1
 # choose active coordinate also contained in L.
 i0=(s&L&-(s&L)).bit_length()-1
 Q=[clique(L)^wedge(1<<i,L) if s>>i&1 else 0 for i in range(D)]
 gates=decomp(Q[i0]);piv={}
 for j,(a,b) in enumerate(gates):assert add(piv,wedge(a,b),1<<j)
 for i in range(D):
  if i==i0 or not s>>i&1:continue
  a,b=(1<<i)^(1<<i0),L
  if add(piv,wedge(a,b),1<<len(gates)):gates.append((a,b))
 codes=[decode(piv,x) for x in Q]
 cost=h-1-int(s==L)+(h-1)//2
 assert len(gates)==cost
 # quadratic polynomials in Boolean ring: each product also has a linear diagonal.
 lin=[(1<<i) if (s&L)>>i&1 else 0 for i in range(D)]
 for i,code in enumerate(codes):
  for j,(a,b) in enumerate(gates):
   if code>>j&1:lin[i]^=a&b
 return L,gates,codes,lin,cost
def run(data):
 report={}
 for chart,obj in data.items():
  rec=[];checks=0
  for k,op in enumerate(obj['ops']):
   s=op['s'];M=op['mat'];L,gates,codes,lin,cost=compile(s)
   # actual G entry = I + s L^T + 2R modulo 4
   R=[]
   for i in range(D):
    row=0
    for j in range(D):
     v=(M[i*D+j]-int(i==j)-(s>>i&1)*(L>>j&1))%4;assert v%2==0;row|=v//2<<j
    R.append(row)
   rng=Random(1300+k);samples=[0]+[1<<i for i in range(D)]+[(1<<i)|(1<<j) for i,j in P]+[rng.getrandbits(D) for _ in range(512)]
   for x in samples:
    z=rng.getrandbits(D);scalar=sum((p(a&x)*p(b&x))<<j for j,(a,b) in enumerate(gates))
    xl=x^(s if p(x&L) else 0)
    zh=z^(s if p(z&L) else 0)
    # add linear residual plus carry reconstructed from shared products
    for i in range(D):
     zh^=(p(R[i]&x)^p(lin[i]&x)^p(codes[i]&scalar))<<i
    for i in range(D):
     exp=sum(M[i*D+j]*((x>>j&1)+2*(z>>j&1)) for j in range(D))%4
     assert exp==((xl>>i&1)+2*(zh>>i&1))
    checks+=1
   rec.append({'axis':k+1,'s':s,'L':L,'cost':cost,'gates':gates,'output_masks':codes,'linear_diagonal':lin,'lift_linear_correction':R})
  report[chart]={'cost_sum':sum(a['cost'] for a in rec),'checks':checks,'axes':rec}
 return report
if __name__=='__main__':
 data=json.load(open(sys.argv[1]))
 result=run(data['matrices'] if 'matrices' in data else data)
 print(json.dumps(result,indent=2))
