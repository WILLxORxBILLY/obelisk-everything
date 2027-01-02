from pathlib import Path
from itertools import permutations,combinations
E=[22,41,73,134,97,146,148,104];U=[230,217,185,118,110,157,155,103]
def p(n):return n.bit_count()&1
def B(rows,x,y):
 m=0
 for i,r in enumerate(rows):
  if x>>i&1:m^=r
 return p(m&y)
def T(rows,a,b):return b^(a if B(rows,a,b) else 0)
def rel(a,b):return B(E,a,b)+2*B(U,a,b)
def admissible(a0,a1,b0,b1,r):
 return rel(a0,b0)==rel(a0,b1)==rel(a1,b0)==0 and rel(a1,b1)==3 and rel(r,b0)==rel(r,b1)==0 and rel(r,a1)==3
base=[1<<i for i in range(8)]
extra=[a^b for a,b in combinations(base,2) if rel(a,b)==3]
checked=0
for bank in [base]+[base+[x] for x in extra]:
 for five in permutations(bank,5):
  assert not admissible(*five)
  checked+=1
print('zero or one setup production excluded in five-distinct-grade family, candidates',checked,'extra',len(extra))
fixture=[1,2,192,8,48];assert admissible(*fixture)
ROOT=Path(__file__).resolve().parent
for chart,rows in [('E',E),('U',U)]:
 assert B(rows,64,128)==B(rows,16,32)==1
 names=['p'+str(i) for i in range(8)]
 lines=['model CarryAND'+chart+' { port ['+','.join(names)+'] compare = '+str([[B(rows,1<<i,1<<j) for j in range(8)] for i in range(8)])+' }',
 'bzero = produce(p6,p7)','rzero = produce(p4,p5)']
 records=[]
 for i,(a,b) in enumerate([(1,192),(1,8),(2,192),(2,8)]):
  c=T(rows,a,b);r=T(rows,c,48);d=T(rows,a,c)
  assert d==b and r==(58 if i==3 else 48)
  assert [B(rows,a,b),B(rows,c,48),B(rows,a,c)]==[int(i==3)]*3
  an='p0' if a==1 else 'p1';bn='bzero' if b==192 else 'p3'
  lines+=['v'+str(i)+' = turn('+an+','+bn+')','o'+str(i)+' = turn(v'+str(i)+',rzero)','u'+str(i)+' = turn('+an+',v'+str(i)+')']
  records.append((a,b,c,r,d))
 lines+='case out = [o0,o1,o2,o3]','case return_bank = [u0,u1,u2,u3]','case before_bank = [bzero,p3,bzero,p3]','read ones = [1,1,1,1]','read zero = [0,0,0,0]','read first = [0,0,1,1]','read second = [0,1,0,1]','read expect = [0,0,0,1]','read comp = compare(p1,out)','read product = other(ones,comp)','prove force(zero,0,other(product,expect),0)','prove covers([first,second],product)','refute covers(first,product)','refute covers(second,product)','prove derive([first,second],product)'
 for i,n in enumerate(names):
  lines+=['read ret'+str(i)+' = compare('+n+',return_bank)','read old'+str(i)+' = compare('+n+',before_bank)','prove force(zero,0,other(ret'+str(i)+',old'+str(i)+'),0)']
 outdir=ROOT/'fixtures';outdir.mkdir(exist_ok=True)
 invdir=ROOT/'inverted';invdir.mkdir(exist_ok=True)
 text='\n'.join(lines)+'\n'
 (outdir/(chart+'.obl')).write_text(text)
 ix='\n'.join(('refute '+l[6:] if l.startswith('prove ') else 'prove '+l[7:] if l.startswith('refute ') else l) for l in lines)+'\n'
 (invdir/(chart+'.obl')).write_text(ix)
 print(chart,records)
