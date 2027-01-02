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
def chart(M,h):
    p=M.hot(h)[0]
    qs=[]
    for z in M.V:
        if not M.B[h][z] and rank([h]+qs+[z])>1+len(qs):qs.append(z)
    assert len(qs)==M.r-2
    pairs=[sorted(t,key=lambda x:M.B[p][x])for t in M.pairs(h)]
    pairs.sort(key=lambda t:M.read(t[0],qs))
    for i,(x,y) in enumerate(pairs):
        assert (M.T(h,x),M.T(h,y),M.B[x][y])==(y,x,1)
        assert (M.B[p][x],M.B[p][y])==(0,1)
        assert M.read(x,qs)==i==M.read(y,qs)
        assert M.mat[x]^M.mat[y]==M.mat[h]
        assert M.read(x,[p]+qs)^M.read(y,[p]+qs)==1
    assert len(pairs)==1<<len(qs)
    return dict(h=h,p=p,q=qs,pairs=pairs)
def col(M,z):
    return sum(M.B[z][x]<<x for x in M.V)
def mark(M,h):
    C=chart(M,h)
    root=col(M,h)
    nodes=[root]
    for z in C['q']+[C['p']]:
        b=col(M,z)
        nodes=[v for w in nodes for v in (w^(w&b),w&b)]
        assert all(nodes) and sum(nodes)==root
    # Leaves have q0,...,qn,p from high to low. Chart labels use q0 as lowest bit.
    for x in M.hot(h):
        index=M.read(x,[C['p']]+C['q'][::-1])
        assert nodes[index]==1<<x and nodes[index^1]==1<<M.T(h,x)
    assert rank([col(M,z)for z in M.E]+nodes)==len(nodes)+M.r-1
    assert rank([col(M,z)for z in M.E]+[a|b for a,b in zip(nodes[::2],nodes[1::2])])==len(nodes)//2+M.r-1
    return C
def gradeBasis(M):
    # Generate all nonempty squarefree monomials and invert subset sums.
    U={i:col(M,i)for i in M.E}
    for k in M.V:
        if k and k not in U:U[k]=U[k&-k]&U[k&(k-1)]
    assert rank(U.values())==len(M.V)-1
    for i in M.E:
        for k in M.V:
            if k and not k&i:U[k]^=U[k|i]
    assert all(U[M.mat[x]]==1<<x for x in M.V if x)
def allFlips(n):
    # Exhaust all permutations of n atoms with square equal to the identity.
    num=0
    for t in it.permutations(range(n)):
        if any(t[t[i]]!=i for i in range(n)):continue
        num+=1
        V=range(1<<n)
        N={k^sum(((k>>i)&1)<<t[i]for i in range(n)) for k in V}
        atoms={e for e in N if e and not any(0<b<e and b&e==b for b in N)}
        assert atoms=={(1<<i)|(1<<j)for i,j in enumerate(t)if i<j}
        for e in atoms:
            pieces={a&e for a in V}-{0,e}
            assert len(pieces)==2 and all(k.bit_count()==1 for k in pieces)
            for p in V:
                if p&e in pieces:assert {p&e,e^(p&e)}==pieces
    return num
def twins():
    count=0
    for n in range(2,6):
        E=list(it.combinations(range(n),2))
        for d in range(1,1<<len(E)):
            rows=[0]*n
            for i,(a,b) in enumerate(E):
                if d>>i&1:
                    rows[a]|=1<<b
                    rows[b]|=1<<a
            classes={r:[] for r in rows}
            for i,r in enumerate(rows):classes[r].append(i)
            V=set(span(rows))
            for x,y in it.combinations(range(n),2):
                assert (rows[x]==rows[y])==all((v>>x&1)==(v>>y&1) for v in V)
            # Nonempty row profiles persist as distinguishable cases after collapse.
            for c in classes.values():
                for u in c:
                    for v in c:assert rows[u]>>v&1==0
            count+=1
    return count
if __name__=='__main__':
    print('F2 tables through five names',twins())
    print('Boolean involutions through seven atoms',sum(allFlips(i)for i in range(1,8)))
    D=[]
    for M in (small,four,cube):
        gradeBasis(M)
        turns=[mark(M,h)for h in M.V if h]
        m=1<<(M.r-2)
        print('Rank',M.r,'axes',len(turns),'exchanged pairs',m*len(turns),'ANDs',m-1,2*m-1,4*m-1-M.r)
        D.append(dict(r=M.r,rows=[M.mat[x]for x in M.E],turns=turns))
    save('tables',D)
