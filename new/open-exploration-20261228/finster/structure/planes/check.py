"""Recover the incidence cone from native comparisons."""
from itertools import combinations,product
from pathlib import Path
import csv,sys,tempfile
from sympy import Matrix,eye,Rational as Q,ones,I,zeros,kronecker_product as kron
sys.path.insert(0,'../../frames')
from native import check
if not __debug__: raise SystemExit("requires assertions")
V=range(1,16)
def B(a,b): return ((((a&5)<<1)|((a&10)>>1))&b).bit_count()%2
with tempfile.TemporaryDirectory() as temp: vals=check(Path('../../frames/Stars.obl'),Path(temp))
# Actor zero leaves the 15 nonzero profiles fixed.
A=Matrix([vals[f'c{i}'][:15] for i in V])
assert A==Matrix(15,15,lambda i,j:B(int(i)+1,int(j)+1))
frames=[f for f in combinations(V,5) if all(A[i-1,j-1] for i,j in combinations(f,2))]
assert len(frames)==6
E=Matrix(15,6,lambda i,j:int(i+1 in frames[j]))
assert E.T*E==4*eye(6)+ones(6) and E*E.T==A+2*eye(15)
edges=[tuple(i for i in range(6) if a in frames[i]) for a in V]
assert sorted(edges)==list(combinations(range(6),2))
pauli=[eye(2),Matrix([[0,1],[1,0]]),Matrix.diag(1,-1),Matrix([[0,-I],[I,0]])]
U=[kron(pauli[x%4],pauli[x//4]) for x in V]
for i,j in product(range(15),repeat=2):
    assert U[i]*U[j]==(-1)**A[i,j]*U[j]*U[i]
swap=zeros(16)
for i,j in product(range(4),repeat=2):swap[4*i+j,4*j+i]=1
P=(eye(16)+swap)/2
F=[kron(x,x)*P-P/5 for x in U]
G=Matrix(15,15,lambda i,j:(F[i]*F[j]).trace())
assert G==16*(eye(15)-E*(E.T*E).inv()*E.T) and G.rank()==9 and G*E==zeros(15,6)
rays=[E[:,i]/5 for i in range(6)]+[(ones(15,1)-E[:,i])/10 for i in range(6)]
assert all(G*w==zeros(15,1) for w in rays)
C=ones(15)-eye(15)-A
assert [(w.T*C*w)[0] for w in rays]==[0]*6+[Q(3,10)]*6
vertices=set()
for rows in combinations(range(15),5):
    null=E[list(rows),:].nullspace()
    if len(null)!=1 or sum(null[0])==0:continue
    v=E*null[0]/(5*sum(null[0]))
    if min(v)>=0:vertices.add(tuple(v))
assert vertices==set(map(tuple,rays))
with open('axes.csv','w',newline='') as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow(['binary_id','left','right','pauli']+['B'+str(a) for a in V])
    for i,(a,b) in enumerate(edges):
        w.writerow([i+1,a,b,'IXZY'[(i+1)%4]+'IXZY'[(i+1)//4],*A[i,:]])
with open('extreme.csv','w',newline='') as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow(['vertex','type','disjoint']+['edge'+str(a) for a in V])
    for i,v in enumerate(rays):
        w.writerow([i%6,'star' if i<6 else 'complement',(v.T*C*v)[0],*v])
print('225 native comparisons, six stars, 15 edges, exact commutation signs')
print('Centered symmetric Gram rank',G.rank(),'incidence kernel dimension',E.rank())
print('3003 active sets, 12 vertices. Disjoint probabilities 0 and 3/10.')
