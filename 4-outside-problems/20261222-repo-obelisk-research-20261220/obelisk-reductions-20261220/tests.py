import numpy as np,math as m, itertools as it, json
from collections import Counter
from pathlib import Path
from fractions import Fraction as F
# Independent finite test of nested sets for KG(6,2).
V=list(it.combinations(range(6),2))
stars=[set(v for v in V if i in v) for i in range(6)]
tri=set(it.combinations([3,4,5],2))
def labels(r):return [tri]+stars*(r//2)+stars[:3*(r%2)]
R=[1];old=[[0]for v in V]
maps=[[]for v in V]
for t in range(1,10):
 new=labels(R[-1]); assert len(new)==3*R[-1]+1
 if t>1:assert new[:len(prev)]==prev
 for j,v in enumerate(V):
  used=set(maps[j]);candidates=[i for i,s in enumerate(new) if v in s and i not in used]
  maps[j]+=candidates[:R[-1]-len(used)]
  assert len(set(maps[j]))==R[-1] and all(v in new[i] for i in maps[j])
 for s in new[:7]:assert all(set(a)&set(b) for a,b in it.combinations(s,2))
 R.append(len(new));prev=new
print('Nested flags at T=0..9',R)
# Reconstruct J17 from the original inputs using the prior standalone table parser
src=Path('../obelisk-revised-20261220/bank.py').read_text().split('products=[1]')[0]
# Only parse defs. No old fixture runner or model evaluation binary.
import ast
exec(compile(ast.Module([s for s in ast.parse(src).body if isinstance(s,(ast.Import,ast.ImportFrom,ast.FunctionDef))],type_ignores=[]),'bank-helpers','exec'))
B=json.load(open('../BlindSpots62/joint.json'));sizes=[];f=[];w=[];pool=[];ec=0;dc=0
for I in B:
 n=len(I['labels']); d={'A':1,'B':2}
 txt=Path('../Pass62/studies/'+str(I['study'])+'.obl').read_text()
 for line in txt.splitlines():
  z=re.fullmatch(r'(?:(?:read|case) )?(\w+) = (.*)',line.strip())
  if z and z[1]!='compare': d[z[1]]=evaluate(ast.parse(z[2],mode='eval').body)
 qs=[tuple(evaluate(ast.parse(a,mode='eval').body) for a in xy)for xy in re.findall(r'^\s*refute\s+covers\(\s*(\[[^]]+\]|\w+)\s*,\s*(\[[^]]+\]|\w+)\s*\)',txt,re.M)]
 c=[fibre(*q)for q in qs];f.append(c[0]);w.append(max(c));pool.append(fibre(*[list(zip(*z))for z in zip(*qs)]))
 edges={(i,j)for i,j in it.combinations(range(n),2) if any(x[i]==x[j] and y[i]!=y[j] for x,y in qs)}
 assert edges==set(map(tuple,I['edges']))
 assert all(I['labels'][i]!=I['labels'][j]for i,j in edges)
 assert set(it.combinations(sorted(I['clique']),2))<=edges
 assert len(set(I['labels']))==len(set(I['clique']))==I['k']
 sizes.append(I['k']);ec+=len(edges);dc+=len(c)
print('Bank',len(B),dc,ec,Counter(sizes))
for cs in [f,w,sizes,pool]: print(m.prod(cs),m.log2(m.prod(cs)))
# 2-qubit symplectic rank for every subspace and every 1-command transvection; all possible horizons saturate at 1
def extend(S,x):return S|{a^x for a in S}
def form(a,b):return ((a&(b>>2))^((a>>2)&b)).bit_count()%2
spaces={frozenset([0])}
for i in range(16):spaces|={extend(S,i)for S in spaces}
assert len(spaces)==67
dis=Counter()
for S in spaces:
 for a in range(16):
  U=extend(S,a)if any(form(a,x)for x in S)else S
  rad={x for x in U if all(not form(x,y)for y in U)}
  D=m.isqrt(len(U)*len(rad));assert D**2==len(U)*len(rad)
  L=max(len(W)for W in spaces if W<=U and all(not form(x,y)for x in W for y in W))
  assert D==L
  dis[D]+=1
print('Two-qubit dimensions',dis)
# Matrix noncommuting example. Splitter and typical subspace use different bases.
for b in range(1,9):
 M=257
 basis=np.array([[.8,-.6],[.6,.8]])
 lam=np.array([.875,.125]); lnd=np.log2
 sig=(lam[:,None]*basis**2).sum(axis=0)
 C=sum(lam*lnd(lam))-sum(sig*lnd(sig))
 Ns=[M]
 for _ in range(b):
  new=[]
  for z in Ns:
   counts=Counter(a for _,a in sorted((F(8*j,l),a)for a,l in enumerate([7,1]) for j in range(1,z+1))[:z])
   new+=[counts[0],counts[1]]
  Ns=new
 prob=lam
 for _ in range(b-1):prob=np.kron(prob,lam)
 assert max(abs(np.array(Ns)-M*prob))<=2*b
 assert sum(Ns)==M
 p=1;A=1
 for _ in range(b):p=np.kron(p,sig);A=np.kron(A,basis**2)
 bound=M*2**(b*(C+.1));g=np.floor(p*bound);assert sum(g)<=bound
 ok=(np.minimum(np.array(Ns)[:,None],g)*A).sum()/M
 assert -.00001<=ok<=1.00001
print('Noncommuting splitter tested 1..8, 257 seeds, C',C)
# arithmetic of analytic thresholds
def margin(m0,k):
 q=m0+1;L=q*m.log(q)/m0
 e=min(1/(2*q),1/(k*(k+1)*L));v=m.log(m0/e)
 B=1+(1-e)*k*(1-(e/m0/(1-e))**(1/k))*(1-(k-1)*e/2)
 return L*B-v-1+e/2,L-v-1+(k*L-.5)*(1-m.exp(-v/k))-1/(k*(k+1))
print('Margins',[(j,margin(j,2)) for j in range(3,11)])
print('Min k=3',min(margin(j,3)[1]for j in range(3,11)))
print('Min original margin q=4..501 n=3..101',min(margin(j,k)[0]for j in range(3,501) for k in range(2,101)))
for q in [2,3,4,5,8,16]:
 for n in [2,3,4]:
  if q==n==2:continue
  a=0;b=1
  for _ in range(55):
   u=(a+b)*.5
   if u==1:break
   f=((1+(q-1)*u)*m.log1p((q-1)*u)+(q-1)*(1-u)*m.log1p(-u))/q
   if u*(q-1)/q*m.log((1+(q-1)*u)/(1-u))>n*f:b=u
   else:a=u
  print('q n a t',q,n,a,a**n)
