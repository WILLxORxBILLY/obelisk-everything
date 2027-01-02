"""Endpoint tests. Grades are binary masks. Displayed historical cases are their duals."""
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
        # Difference of every monomial of form p times a monomial in q.
        assert M.read(x,[p]+qs)^M.read(y,[p]+qs)==1
    assert len(pairs)==1<<len(qs)
    return dict(h=h,p=p,q=qs,pairs=pairs)
def aliases(M):
    from functools import lru_cache
    m=1<<(M.r-2)
    masks=tuple(i for i in range(1<<m)if i.bit_count()%2)
    def one(i):return i.bit_count()==1
    def label(i):return i if one(i) else 0
    @lru_cache(None)
    def depth(S,f):
        if len(set(map(f,S)))==1:return 0
        return min(1+max(depth(a,f),depth(b,f))for q in range(1,1<<m)
                   if (a:=tuple(i for i in S if dot(i,q)))
                   and (b:=tuple(i for i in S if not dot(i,q))))
    depthlist=[depth(tuple(filter(one,masks)),label),depth(masks,one),depth(masks,label)]
    assert depthlist==[M.r-2,max(0,m-2),m-1]
    return dict(masks=masks,depths=depthlist)
def finite():
    # Test all Boolean functionals on four states and every pair of quiet questions.
    ok=[]
    for s in range(16):
        Q=[i for i in range(16)if not dot(s,i)]
        if s and not dot(s,15) and all(not dot(s,i&j)for i in Q for j in Q):
            ok.append(s)
    assert ok==[3,5,6,9,10,12]
    print('Four states / 16 linear responses, exact closed nonzero constant-silent supports',ok)
    # Every monomial in grade bits. Sum the differences on all hot pairs.
    info=[]
    for M in (small,four,cube):
        charts=[chart(M,h)for h in M.V if h]
        for C in charts:
            def degree(k):return k.bit_count()
            odd=[k for k in M.V if sum(k&x==k for t in C['pairs']for x in t)%2]
            assert min(map(degree,odd))==M.r-1
            # Exhibit fixing-h transports from one pair to every pair.
            x=C['pairs'][0][0]
            for t in C['pairs']:
                y=next(y for y in t if M.B[x][y])
                assert M.T(x^y,x)==y and M.T(x^y,C['h'])==C['h']
        info.append(dict(rank=M.r,rows=[M.mat[x] for x in M.E],actors=charts))
        print('Rank',M.r,'axes',len(charts),'pairs',sum(len(t['pairs'])for t in charts),'tested all',len(M.V),'monomials per axis, threshold',M.r-1)
    A=aliases(four)
    print('Rank 4 exact minimax depths',A['depths'],'rank 2',aliases(small)['depths'])
    # All subspaces of the 4-bit quotient. Multiplication by quiet
    # pair indicators projects a word onto each of its four components.
    spaces={frozenset([0])}
    for j in range(4):
        spaces.update([s|{i^x for x in s} for s in spaces for i in range(16)])
    ok=[s for s in spaces if all(i&k in s for i in s for k in four.E)]
    assert len(spaces)==67 and len(ok)==16 and sum(len(s)==8 for s in ok)==4
    print('Rank 4 quotient / 67 subspaces / 16 closed extensions / 4 maximal proper')
    save('study',dict(banks=info,rank4=A))
if __name__=='__main__':finite()
