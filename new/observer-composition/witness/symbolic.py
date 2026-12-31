"""Independent exact evaluation of every instruction on 7^10 assignments.
Reduced ordered decision diagrams. No imports from the generator or its inverse."""
from pathlib import Path
from functools import cache
import struct,json,hashlib
d=json.loads(Path('ledger.json').read_text())['ledger']
tape=Path('fold.bin').read_bytes()
assert hashlib.sha256(tape).hexdigest()==d['sha256']
cmd=list(struct.iter_unpack('<HHB',tape))
assert len(cmd)==56910 and cmd[28455:]==cmd[:28455][::-1]
table=[(10,()) for _ in range(256)]
@cache
def node(i,values):
 if len(set(values))==1:return values[0]
 assert len(values)==7 and all(i<table[v][0] for v in values)
 k=len(table);table.append((i,values))
 return k
def operation(g,a,b):
 if g==1 and not (((((a>>4)&b)^((b>>4)&a)).bit_count())&1):return a
 return a^b
@cache
def gate(g,a,b):
 if a<256 and b<256:return operation(g,a,b)
 k=min(table[a][0],table[b][0])
 x=table[a][1] if k==table[a][0] else (a,)*7
 y=table[b][1] if k==table[b][0] else (b,)*7
 return node(k,tuple(gate(g,u,v) for u,v in zip(x,y)))
@cache
def vals(a):
 return frozenset([a]) if a<256 else frozenset.union(*(vals(x) for x in table[a][1]))
@cache
def lin(row,i,b,c):
 if i==10:return (c>>b)&1
 return node(i,tuple(lin(row,i+1,b,(c+w*row[i])%7) for w in range(7)))
# Formula obtained by back substitution over Q then taking residues. 1/4=2, 1/3=5.
Inv=[
 (1,0,0,0,0,0,0,0,0,0),(0,0,0,1,0,0,0,0,0,0),
 (-2,-3,0,0,0,1,0,0,0,0),(0,0,0,-1,-4,0,0,0,1,0),
 (-1,1,0,0,0,0,0,0,0,0),(0,0,0,-2,1,0,0,0,0,0),
 (4,3,-3,0,0,-3,1,0,0,0),(1,-1,1,0,0,0,0,0,0,0),
 (0,0,0,4,0,0,0,0,-1,2),(-3,0,0,0,0,2,-1,5,0,0)]
predict=(70,0,40,0,94,0,24,50,0,10)
target=tuple(sum(p*r[i] for p,r in zip(predict,Inv)) for i in range(10))
out=[lin(r,0,b,0) for r in Inv for b in range(3)]
nextword=[lin(target,0,b,0) for b in range(3)]
types=[7,8,1,42,36,38,9,23,39,12]
sites=[26,27,28,26,27,26,27,28,26,27]
def pilot(t):return t%7+8*(t//7)
def marked(i,s):return 2*s+16*i+(1-i%2)
flat=[];X=[0]+[1<<i for i in range(8)]
for i,t in enumerate(types):
 X.extend([node(i,tuple(range(0,14,2))),pilot(t)])
 flat.extend([((1+16*sites[i])>>b)&1 for b in range(10)]+[node(i,tuple(marked(i,s) for s in range(7)))])
X.extend([0]*(1424-len(X)));initial=X[:]
cuts={r[1]:k for k,r in enumerate(d['groups'])}
maximum=0;onSite=0;changed=[]
for i,(dst,src,g) in enumerate(cmd,1):
 assert 28<dst<1424 and 0<=src<1424 and dst!=src and g in (0,1)
 before=X[dst];X[dst]=gate(g,before,X[src]);w=len(vals(X[dst]))
 maximum=max(maximum,w)
 if 29<=dst<=92:
  onSite=max(onSite,w)
  if g and X[dst]!=before:
   assert vals(gate(0,before,X[dst]))=={17}
   changed.append(dst-28)
 if i in cuts:
  k=cuts[i]
  if k==0:cal=X[:]
  if 1<=k<=12:
   n=11*min(k,10)
   assert X[93:93+n]==flat[:n] and not any(X[29:93]) and not any(X[247:])
   if k==11:assert X[203:234]==[1]+out and not any(X[234:237])
   if k==12:assert X[203:237]==[1]+out+nextword
assert changed==[s for s in sites+sites[::-1] for _ in range(2)]
assert X==initial
print('Symbolic execution',7**10,'launches,',len(cmd),'commands,',len(table),'diagram entries')
print('Maximum alphabet at one update',maximum,'on installed lanes',onSite,'site hits',len(changed))
# Three free local residues for each of ten calls. Retain all three variables
# symbolically.
for i in range(10):
 x=cal[:]
 x[9+2*i]=node(0,tuple(range(0,14,2)))
 x[10+2*i]=node(1,tuple(node(2,tuple(p+8*q for q in range(7))) for p in range(7)))
 for dst,src,g in cmd[d['groups'][i][1]:d['groups'][i+1][1]]:x[dst]=gate(g,x[dst],x[src])
 def label(p,q):return types.index(p+7*q) if p+7*q in types else 10
 expected=node(0,tuple(node(1,tuple(node(2,tuple(marked(label(p,q),s) for q in range(7))) for p in range(7))) for s in range(7)))
 assert x[103+11*i]==expected
 assert x[93+11*i:103+11*i]==flat[11*i:10+11*i] and not any(x[247:])
print('Verified encoder and capture for all',10*343,'local triples. All intermediate and final checks passed.')
