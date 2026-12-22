"""Independent finite algebra check of the December 19 six-mode note.
Input is its rational Gram data. No project module or project checker is run.
"""
from collections import defaultdict,Counter
from fractions import Fraction as F
from pathlib import Path
import json,hashlib,itertools,re,math
import sympy as sp
C=Path('../em-p5-fermionic-mre-bound/n12_exact_sos_cert.json')
assert C.read_bytes()==(Path.home()/'Downloads/Obelisk-Von-19Dec/n12_exact_sos_cert.json').read_bytes()
assert hashlib.sha256(C.read_bytes()).hexdigest()=='3d9849a6f6fd320c04d350d9d5648cd279564c71855620303d04d166da15a1f5'
# Pack the five exponents in disjoint nibbles. Their total degree never exceeds 8.
M=[16**i for i in range(5)]
bits=lambda x:bin(x).count('1')
states=[0,15,51,60,63]
# Direct expansion over swapped subsets. At each selected mode the Jordan-Wigner
# prefixes contribute the parity of lower mismatches. Each prior swap reverses
# the parity of the first copy, giving the choose(k,2) term independent of order.
A=defaultdict(Counter)
for i,j in itertools.product(range(5),repeat=2):
 u,v=states[i],states[j];d=u^v;b=d
 while True:
  k=bits(b);exp=k*(k-1)//2+sum(bits(d&((1<<m)-1)) for m in range(6) if b>>m&1)
  A[u^b,v^b][M[i]+M[j],int(i==4)+int(j==4)]+=(-1)**exp*(8>> (bits(d)//2))
  if b==0:break
  b=(b-1)&d
A={key:{mv:k for mv,k in val.items() if k} for key,val in A.items() if any(val.values())}
# Enumerate all output rectangles for Tr(AA*AA*). Avoid forming a reduced density matrix.
rows=defaultdict(set)
for x,y in A:rows[x].add(y)
P=Counter()
for x,w in itertools.product(rows,repeat=2):
 Y=rows[x]&rows[w]
 for y,z in itertools.product(Y,repeat=2):
  for ((a,t),c1),((b,u),c2),((c,v),c3),((d,q),c4) in itertools.product(*(A[pos].items() for pos in [(x,y),(w,y),(w,z),(x,z)])):
   P[a+b+c+d,t-u+v-q]+=c1*c2*c3*c4
P={k:v for k,v in P.items() if v}
assert len(P)==78 and {k[1] for k in P}=={-2,0,2}
assert all(c==P[e,-t] and (not t or c>0) for (e,t),c in P.items())
print('78 nonzero terms. Phase dependence has positive paired second harmonics.')
def gram_basis(s):
 ans=[]
 for j,v in enumerate(s.split(' - ')):
  parts=re.findall(r'a(\d)(?:\*\*(\d))?',v)
  assert '*'.join('a'+i+('**'+d if d else '') for i,d in parts)==v
  ans.append((sum(M[int(i)]*int(d or 1) for i,d in parts),1 if j==0 else -1))
 return ans
res=Counter()
for (e,t),v in P.items():res[e]+=F(128*v*(1 if t==0 else -1),8**4)
for a in itertools.product(M,repeat=4):res[2*sum(a)]-=23
blocks=json.loads(C.read_text())['blocks'];count=0
for block in blocks:
 B=[gram_basis(s) for s in block['basis']]
 G=sp.Matrix([[sp.Rational(q) for q in row] for row in block['R_matrix']])
 assert G==G.T and G.rows==len(B)
 for k in range(1,G.rows+1):
  assert G[:k,:k].det(method='bareiss')>0
  count+=1
 for i,j in itertools.product(range(G.rows),repeat=2):
  for (a,u),(b,v) in itertools.product(B[i],B[j]):res[a+b]-=F(str(G[i,j]))*u*v
assert count==60 and len(blocks)==8 and not any(res.values())
print('8 blocks. 60 positive leading principal minors. All polynomial coefficients matched.')
for support in [{0,4},{0,1,2,3}]:
 val=sum(F(c,8**4*len(support)**4) for (e,t),c in P.items() if all(i in support or not ((e//M[i])%16) for i in range(5)))
 assert val==F(23,128);print('Equal-amplitude support',sorted(support),'purity',val)
print('Finite arithmetic only. The reduction to this family and the orbit classification are written arguments.')
