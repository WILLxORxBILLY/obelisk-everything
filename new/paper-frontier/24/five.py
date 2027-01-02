"""Insertion ranks and local sharpness for the number of distinct maps."""
from itertools import product,permutations
from sympy import Matrix,eye,kronecker_product as tensor
def trace0(w):
 s=1;k=0
 for x in w:
    if (k&2)and (x&1):s=-s
    k^=x
 return s if not k else 0
def rows(n,t):
 G=list(product(range(4),repeat=n))
 for p in G:
    if sum(i.bit_count()for i in p)>t:continue
    for seq in permutations(range(1,n)):
        yield [trace0([x for j in (0,)+seq for x in (p[j],q[j])])for q in G]
def ranks():
 for n in (1,2,3):
    M=Matrix(list(rows(n,5-n)))
    print(n,M.shape,M.rank())
    assert M.rank()==[0,4,15,38][n]
    if n==2:
        assert list(M.nullspace()[0])==[-1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1]
    if n==3:
        assert M[:,48:].rank()==16
        print("fixed 3 first index",M[:,48:].rank())
 G=list(product(range(4),repeat=3))
 M=Matrix([[trace0([x for j in (0,)+seq for x in (p[j],q[j])])for q in G] for p in G if 0 in p for seq in permutations((1,2))])
 assert M.rank()==57
 print('two free inserts',M.shape,M.rank())
 for v in M.nullspace():
    assert not any(x for x,a in zip(v,G)if 0 in a)
    assert all(v[i]==v[G.index(w)]for i,q in enumerate(G)for w in permutations(q))
    print(' '.join(('+'if x>0 else '-')+''.join(map(str,q))for q,x in zip(G,v)if x))
def forms(seq):
 u=[Matrix(4,4,lambda a,b:int(a==i and b==j))for i,j in product(range(4),repeat=2)]
 Q=Matrix.vstack(*(Matrix.hstack(*[(A.T*B*A-B).reshape(16,1)for B in u])for A in seq))
 return [h.reshape(4,4) for h in Q.nullspace()]
def control():
 I=eye(2);X=Matrix([[0,1],[1,0]]);Z=Matrix.diag(1,-1)
 R=Matrix([[5,4],[-4,-5]])/3
 A,B,C,D,E=[tensor(u,v)for u,v in ((X,I),(Z,I),(X*Z,X),(I,Z),(I,R))]
 w=[A,B,C,D,E]
 assert all(h*h in (eye(4),-eye(4))and h.trace()==0 and h.det()==1 for h in w)
 assert A*B==-B*A and not forms(w)
 for j in range(5):
    vs=forms(w[:j]+w[j+1:])
    assert any(x.det()for x in vs)
    print('omit',j,len(vs),[x.det()for x in vs])
 z=A*B*C*D*E
 print('five distinct returns',z.trace(),z.inv().trace())
 assert z.trace()!=z.inv().trace()
if __name__=='__main__':
 ranks();control()
