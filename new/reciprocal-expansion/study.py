"""Independent finite audits. State labels and linear forms use binary masks."""
import json,itertools as it,collections
from functools import reduce
from operator import xor
from pathlib import Path
assert __debug__
def save(k,d):Path('evidence/'+k+'.json').write_text(json.dumps(d,separators=(',',':'),sort_keys=True)+'\n')
def span(g):
 out=[0]
 for a in g:out.extend([b^a for b in out])
 return out
def dot(a,b):return (a&b).bit_count()%2
class Bank:
 def __init__(self,rows):
  self.r=len(rows)
  self.E=[1<<i for i in range(self.r)]
  self.V=range(1<<self.r)
  self.mat=span(rows)
  self.B=[[dot(self.mat[x],y) for y in self.V]for x in self.V]
  self.q=[(x.bit_count()+sum(self.B[a][x&(a-1)]for a in self.E if x&a))%2 for x in self.V]
  assert len(set(self.mat))==len(self.V)
  assert all(self.q[x^y]==self.q[x]^self.q[y]^self.B[x][y] for x in self.V for y in self.V)
 def T(self,a,x):return x^(self.B[a][x]*a)
 def P(self,a,x):return (a^x)*self.B[a][x]
 def hot(self,a):return [x for x in self.V if self.B[a][x]]
 def pairs(self,a):return [[x,x^a]for x in self.hot(a)if x<x^a]
 def read(self,x,R):return sum(self.B[x][b]<<i for i,b in enumerate(R))
small=Bank([2,1])
four=Bank([2,1,8,4])
cube=Bank([22,41,73,134,97,146,148,104])
def rank(U):
 piv={}
 for x in U:
  while x:
   if x.bit_length()not in piv:piv[x.bit_length()]=x;break
   x^=piv[x.bit_length()]
 return len(piv)
def apply(rows,x):
 out=0
 while x:
  i=x&-x
  out^=rows[i.bit_length()-1]
  x^=i
 return out

def lines(M):
 # Every positive triangle has six orderings.
 return [(a,b,a^b) for a in M.V for b in M.hot(a) if a<b<a^b]

def tensor(M,x,y):
 return sum(y<<(i*M.r) for i,e in enumerate(M.E) if x&e)

class Square:
 def __init__(self,M):
    self.M=M
    self.E=[1<<i for i in range(M.r**2)]
    self.rows=[self.t(M.mat[i],M.mat[j])for i in M.E for j in M.E]
    self.D=[self.t(x,x)for x in M.V]
    self.omega=reduce(xor,(self.t(e,M.mat.index(e))for e in M.E))
    assert rank(self.rows)==len(self.E)
    assert all(self.b(self.D[x],self.D[y])==M.B[x][y]for x in M.V for y in M.V)
    assert all(self.b(self.omega,self.t(i,j))==M.B[i][j]for i in M.E for j in M.E)
    assert rank(self.D)==M.r*(M.r+1)//2
 def t(self,x,y):return tensor(self.M,x,y)
 def cov(self,x):return apply(self.rows,x)
 def b(self,x,y):return dot(self.cov(x),y)
 def turn(self,h,x):return x^(h*self.b(h,x))
 def word(self,axes):
    a=[(u,self.cov(u))for u in axes]
    def go(x):
        for u,c in a:x^=dot(x,c)*u
        return x
    return [go(v)for v in self.E]
 def expected(self,h):
    M=self.M
    return [self.t(M.T(h,i),M.T(h,j))for i in M.E for j in M.E]
 def factors(self,h):
    M=self.M
    t=M.hot(h)[0]
    Z=[x for x in M.V if not (M.B[h][x] or M.B[t][x])]
    R=self.t(h,t)^self.t(t,h)
    unit=R^self.D[h]
    axes=[]
    while len(Z)>1:
        a=Z[1];b=next(v for v in Z if M.B[a][v])
        for p,q in [(self.t(h,a),self.t(h,b)),(self.t(a,h),self.t(b,h))]:
            axes.extend([unit^p,unit^q])
            unit^=p^q
        Z=[x for x in Z if not(M.B[a][x]or M.B[b][x])]
    return axes+[unit,R]
 def audit(self,h):
    M=self.M
    axes=self.factors(h)
    assert all(not self.b(i,j) for i in axes for j in axes)
    assert all(self.b(self.omega,i)==0 for i in axes)
    # Even for a silent product the same words descend to omega-perp / omega.
    A=self.word(axes);L=self.word(axes[:-1])
    assert A==self.expected(h)
    for F in [A,L]:
        assert rank([e^v for e,v in zip(self.E,F)])==len(axes)-(F is L)
        assert all(apply(F,x)==self.D[M.T(h,i)]for i,x in enumerate(self.D))
    assert len(axes)==2*M.r-2
    return A,L
 def fork(self,actions):
    for h,z in it.combinations(actions,2):
        if self.M.B[h][z]:continue
        A,L=actions[h];C,K=actions[z]
        for j,e in enumerate(self.E):
            p=apply(K,L[j]);q=apply(L,K[j])
            if p!=q:
                assert apply(C,A[j])==apply(A,C[j])
                assert all(apply(K,apply(L,x))==apply(L,apply(K,x))for x in self.D)
                return dict(h=h,z=z,e=e,hz=p,zh=q,reader=next(t for t in self.E if self.b(t,p^q)))

def verify(M):
    r=M.r;V=M.V;m=1<<(r-2);D=r*(r-1)//2
    L=lines(M)
    parity=[sum(1<<(j-1)for j in t) for t in L]
    null=len(V)-1-rank(parity)
    assert null==r+(r>=4)
    exc=[M.q[x]^int(x!=0) for x in V]
    assert all(not(exc[a]^exc[b]^exc[c])for a,b,c in L)
    forms=[sum(M.B[a][x]<<x for x in V)for a in V]
    assert rank(forms)==r
    if r>=4:assert rank(forms+[sum(e<<i for i,e in enumerate(exc))])==r+1
    out=[]
    for beta in [1,0]:
        pairs=[(a,b)for a,b in it.combinations(V[1:],2)if M.B[a][b]==beta]
        if not pairs:continue
        prods=[forms[a]&forms[b]for a,b in pairs]
        assert rank([forms[i]for i in M.E]+prods)==r+D-(1-beta)
        expected=m*(m+beta)//2
        # All products at ranks 2,4. Every first axis, one second axis of each kind in rank 8.
        probes=pairs if r<8 else [(a,next(b for b in V[1:]if b!=a and M.B[a][b]==beta))for a in V[1:]]
        for a,b in probes:
            f=forms[a]&forms[b]
            assert sum(dot(f,u<<1)for u in parity)==expected
        out.append(dict(beta=beta,orbit=len(pairs),nonlinear=D-(1-beta),broken=expected,tested=len(probes)))
    S=Square(M)
    A={h:S.audit(h)for h in V[1:]}
    fork=S.fork(A)
    assert bool(fork)==(r>=4)
    print('Rank',r,'active triangles',len(L),'turn-compatible dimension',null,'broken',[(i['beta'],i['broken'])for i in out])
    print('Tensor axes',len(A),'word lengths',2*r-3,2*r-2,'commuting test',fork)
    return dict(r=r,rows=[M.mat[i]for i in M.E],triangles=L,exception=exc,products=out,fork=fork)
def finite():
    # One new column exhaustively on every symmetric zero-diagonal table up to five old names.
    ncases=0
    for n in range(1,6):
        edges=[(1<<(n*i+j))|(1<<(n*j+i))for i,j in it.combinations(range(n),2)]
        for v in span(edges):
            D=[v>>(i*n)&((1<<n)-1)for i in range(n)]
            for f in range(1<<n):
                r=rank(D);k=rank(D+[f])-r
                assert rank([x|(((f>>i)&1)<<n)for i,x in enumerate(D)]+[f])==r+2*k
                ncases+=1
    print('Symmetric zero-diagonal bordered tables including zero controls',ncases)
if __name__=='__main__':
    finite()
    save('atlas',[verify(M)for M in [small,four,cube]])
