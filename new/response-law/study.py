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
def example(M,X,Y,name):
    assert len(X)==len(Y)
    U,V=span(X),span(Y)
    A=[M.read(x,X) for x in X]; B=[M.read(y,Y) for y in Y];C=[a^b for a,b in zip(A,B)]
    D=[x^y for x,y in zip(X,Y)]
    k,s=rank(D),rank(C)
    both=rank([x<<M.r|d for d,x in zip(D,C)])
    n=len(U)
    rows=[sum((M.B[u][x]^M.B[v][y])<<i for i,(x,y)in enumerate(zip(U,V)))for u,v in zip(U,V)]
    assert sum(u==v for u,v in zip(U,V))==n>>k
    assert sum(not w for w in rows)==n>>s
    assert sum(u==v and not w for u,v,w in zip(U,V,rows))==n>>both
    assert s%2==0 and s<=2*k
    assert sum(w.bit_count()for w in rows)==(n-(n>>s))*n//2
    return dict(name=name,r=M.r,X=X,Y=Y,U=U,V=V,A=A,B=B,k=k,s=s,both=both,
                row=[[w>>i&1 for i in range(n)]for w in rows])
def demos():
    return [example(M,X,Y,name)for M,X,Y,name in [
        (small,[1,2],[1,3],"Positive pair"),
        (small,[1,2,2],[1,3,2],"Retain old b"),
        (four,[2,1,4],[11,1,4],"One changed comparison"),
        (four,[1,4,5],[1,4,4],"Silent dependency"),
        (small,[1,2],[0,0],"Total erasure"),
        (four,[1,2,4,8],[1,3,4,12],"Two turns")]]
def trade(M,m):
    # The selected slots receive T_1. All are chosen in the positive half.
    a=1;hot=M.hot(a)
    order=[i for p in M.pairs(a)for i in p]
    S=set(order[:m])
    Y=[M.T(a,x)if x in S else x for x in M.V]
    assert sum(i!=v for i,v in enumerate(Y))==m
    assert len(set(Y))==len(Y)-(m%2)
    changed=[[x,y]for x in M.V for y in range(x+1,len(Y))if M.B[x][y]!=M.B[Y[x]][Y[y]]]
    assert len(changed)==m*(len(hot)-m)
    assert all((x in S)^(y in S) and x in hot and y in hot for x,y in changed)
    return dict(order=order,Y=Y,edges=changed)
def checkPlane():
    M=small;H=2
    counts=collections.Counter()
    for Y in it.product(M.V,repeat=4):
        S=[i for i in M.V if i!=Y[i]];m=len(S)
        D=[i^Y[i]for i in S];k=rank(D)
        rows=[[M.B[i][j]^M.B[Y[i]][Y[j]]for j in M.V]for i in M.V]
        edges=sum(map(sum,rows))//2
        untouched=[i for i in M.V if i not in S and not any(rows[i])]
        assert set(untouched)=={i for i in M.V if i not in S and all(not M.B[i][d]for d in D)}
        assert len(untouched)<=4>>k
        if m<=H:
            assert edges>=m*(H-m)
            eq=all(M.B[i][d]for i in S for d in D) and all(not M.B[d][e]for d in D for e in D)
            assert eq==(edges==m*(H-m))
        if not edges and m==H:assert any(list(Y)==[M.T(a,i)for i in M.V]for a in M.V)
        counts[m,edges]+=1
    print('All 256 plane assignments. Minimum changed edges at 0, 1 and 2 moved slots', [min(e for t,e in counts if t==m)for m in range(3)])
if __name__=='__main__':
    checkPlane()
    D=demos();print('Fusion examples (motion, profile, combined ranks)',[(t['k'],t['s'],t['both'])for t in D])
    tradeoffs=[trade(four,i) for i in range(9)]
    for M in (small,cube):
        for i in range(len(M.V)//2+1):trade(M,i)
    print('Sharp movement and changed-pair counts at every budget through half the bank for ranks 2, 4, 8.')
    save('cases',dict(demo=D,moves=tradeoffs))
