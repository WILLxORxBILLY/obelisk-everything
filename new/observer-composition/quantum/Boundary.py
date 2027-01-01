"""Reference ladder and signed H. Exact SymPy checks."""
import sympy as s, json
from sympy import eye as E, zeros as O, Matrix as M, I, sqrt, Rational as Q, kronecker_product as K
from itertools import combinations,product
from pathlib import Path
def block(A,B,C,D):return A.row_join(B).col_join(C.row_join(D))
def u(n,i):return E(n)[:,i]
def dy(n,i,j):return u(n,i)*u(n,j).T
def Z(m):return O(m,m)
def mul(S,I):
 for x in S:I=I*x
 return I
def st(A):return s.trace(A)/A.rows
one=E(4);J=M([[0,-1],[1,0]]);X=M([[0,1],[1,0]]);D=s.diag(1,-1)
def spin(z):
 q=z.row_join(J*z.conjugate())
 return block(Z(2),q,q.H,Z(2))
G=[spin(f*u(2,n))for n in range(2)for f in [1,I]]+[s.diag(1,1,-1,-1)]
def words():
 for i,g in enumerate(G):
  assert g*g==one and g==g.H and st(g)==0
  for h in G[:i]:assert g*h==-h*g
 volume=mul(G,one);vol=st(volume)
 assert vol in [-1,1] and volume==vol*one
 grades=[one]+G+[x*y for x,y in combinations(G,2)]
 assert M([[st(x.H*y)for y in grades]for x in grades])==E(16)
 chars=[]
 for w in grades:
  row=[int(st(w*g*w.H*g))for g in G]
  assert s.prod(row)==1
  chars.append(row)
 assert len(set(map(tuple,chars)))==16
 assert all((-g)*(-h)==g*h for g,h in combinations(G,2))
 assert mul([-g for g in G],one)==-volume
 for g,h in combinations(G,2):
  p=(one+g)/2;k=g*h
  assert p*h*p==Z(4) and k*k==-one
  L=(one-p)*h*p
  assert L.H*L==p
  W=(one+k)/sqrt(2);U=I*(g+h)/sqrt(2)
  assert all((x-y).applyfunc(s.expand)==Z(4)for x,y in [(W*W,k),(U*U,-one),(U*g*U.H,h),(U*h*U.H,g)])
  assert (W*h*W.H-g).applyfunc(s.expand)==(W*g*W.H+h).applyfunc(s.expand)==Z(4)
  for x in G:
   if x!=g and x!=h:assert (U*x*U.H+x).applyfunc(s.expand)==Z(4)
 for i,j,k,l in (q for q in product(range(5),repeat=4) if len(set(q))==4):
  a=G[i]+G[j];b=G[k]+G[l]
  assert (a*b+b*a).applyfunc(s.expand)==Z(4)
 B=I*G[0]*G[1]
 assert B*B==one and B.H==B and all(st(B*h)==0 for h in [one]+G)
 print('Five signs. Volume',vol,'16 trace-orthogonal grades, 15 faces, 10 F09 tests.')
 return int(vol),chars

def levels(chars):
 C=sum((K(g,g.T) for g in G),Z(16))
 spec={int(x):n for x,n in C.eigenvals().items()}
 assert spec=={5:1,1:10,-3:5}
 omega=sum((K(u(4,i),u(4,i))for i in range(4)),O(16,1))
 assert C*omega==5*omega
 for h in G:assert sum((g*h*g for g in G),Z(4))==-3*h
 signs=[z for z in chars if sum(z)==-3]
 assert len(signs)==5 and all(sum(z)==-3 for z in zip(*signs))
 p=s.diag(sqrt(2),sqrt(2),1)
 q=s.diag(1,1,sqrt(2))
 c1=sum((K(u(2,i),dy(3,i,2)) for i in range(2)),O(6,3))
 c2=sum((K(J*u(2,i),dy(3,2,i)) for i in range(2)),O(6,3))
 B=c1.row_join(c2)
 A=block(K(E(2),p),B,B.H,K(E(2),q))
 coeff=lambda g:sum((g[j,i]*A[3*i:3*i+3,3*j:3*j+3] for i,j in product(range(4),repeat=2)),Z(3))/4
 assert sum((K(g,coeff(g))for g in [one]+G),Z(12))==A
 assert all(coeff(g)==coeff(g).H for g in [one]+G)
 assert A.is_positive_semidefinite
 t=s.symbols('t',real=True)
 a=(1-t)/2;b=(1+t)/2
 out=block(K(E(2),a*p+b*q),-t*B,-t*B.H,K(E(2),b*p+a*q))
 assert (out-K(one,coeff(one))+sum((t*K(g,coeff(g))for g in G),Z(12))).applyfunc(s.expand)==Z(12)
 w=K(u(4,0),u(3,0))+K(u(4,1),u(3,1))+sqrt(2)*K(u(4,2),u(3,2))
 defect=s.simplify((w.H*out*w)[0]/4)
 cut=(7+4*sqrt(2))/17
 assert s.simplify(defect-(a*sqrt(2)+b-t*sqrt(2)))==0
 assert s.simplify(defect.subs(t,cut))==0 and defect.subs(t,Q(3,4))<0
 # Explicit three Kraus factors for compression to the first three outputs.
 a0=a.subs(t,cut);b0=b.subs(t,cut)
 assert s.simplify(a0+b0/sqrt(2)-cut)==0
 V=[s.diag(1,1,-1,0)[:,:3]]
 for m in [0,1]:
  v=O(4,3);v[:2,2]=-J[:,m];v[3,m]=sqrt(2)
  V.append(v)
 for g in [one]+G:
  result=sum((z*x.H*g*x for x,z in zip(V,[a0,b0/2,b0/2])),Z(3))
  assert (result-(1 if g==one else -cut)*g[:3,:3]).applyfunc(s.simplify)==Z(3)
 assert Q(3,5)<Q(7,10)<cut<Q(3,4)<1 and 3-5*Q(7,10)<0
 for d in product((-1,1),repeat=5):
  if s.prod(d)==-1:assert max(sum(a*b for a,b in zip(d,z))for z in chars)==3
 print('C spectrum',spec,'k=3 witness expectation',defect,'cut',cut,'k=4 cut 3/5')
 return dict(cut=str(cut),value=float(cut),spectrum=spec,
             A3=[[str(x)for x in r]for r in A.tolist()],C4=[[str(x)for x in r]for r in C.tolist()])
def group():
 H=X+D;U=I*H/sqrt(2);R=U*D
 assert U*U==-E(2) and R**4==-E(2) and D*R*D==R**3
 assert U.H*U==E(2) and U*D*U.H==X
 signed=[(R**i*D**j).applyfunc(s.simplify)for i in range(8)for j in [0,1]]
 mod=lambda A:A.applyfunc(lambda x:int(x)%3)
 trit=[mod((H*D)**i*D**j)for i in range(8)for j in [0,1]]
 assert len({tuple(x)for x in trit})==len({tuple(x)for x in signed})==16
 for i,j in product(range(16),repeat=2):
  k=2*((i//2+3**(i%2)*(j//2))%8)+(i+j)%2
  assert signed[i]*signed[j]==signed[k]
  assert mod(trit[i]*trit[j])==trit[k]
 assert H*H==2*E(2) and mod(H*H)==mod(-E(2))
 assert all(mod((c*H).T*(c*H))!=E(2) for c in range(3))
 old=json.loads(Path('../aperture/trit.json').read_bytes())['cases']
 for name,bank in [('E',[1,2,4,8,16,32,64,128]),('U',[14,13,11,7,16,32,64,128])]:
  z,d,x0,y0=bank[:4]
  P=[z,d,z^d]
  for x,y in product(range(3),repeat=2):
   f=bank[:];c=old[name+str(x)+str(y)+'11']
   for i,j,a,b,h,e in c['trace'][:c['ends']['split']]:
    assert (f[i],f[j])==(a,b) and b^(a*h)==e
    f[j]=e
   l,r=map(int,mod(H*M([x,y])))
   assert f[2:4]==[P[l]^x0^d,P[r]^y0^z]
 print('16 signed forms, 256 ordered products, both 9-input native split tables reconciled.')
 return [[int(v)for v in a]for a in trit]
if __name__=='__main__':
 vol,C=words()
 r=dict(volume=vol,chars=C,levels=levels(C),group=group())
 Path('certificate.json').write_text(json.dumps(r,indent=1)+'\n')
