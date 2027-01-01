"""Independent dense rational evaluation of exterior coefficients and sandwich terms."""
import csv,re
from pathlib import Path
from fractions import Fraction as Q
from itertools import combinations,product
def load(file):return list(csv.DictReader(open('data/'+file+'.csv')))
def mul(a,b):
    return [[sum(x*y for x,y in zip(i,j)) for j in zip(*b)]for i in a]
def det(m):
    if len(m)==0:return Q(1)
    return sum((-1)**i*z*det([r[:i]+r[i+1:] for r in m[1:]])for i,z in enumerate(m[0]))
def eye(n):return [[Q(i==j)for j in range(n)]for i in range(n)]
def poly(m,s,orient=True):
    n=len(m)
    e=[sum(det([[m[i][j] for j in a] for i in a]) for a in combinations(range(n),k))for k in range(s+1)]
    r=eye(n)
    b=[[Q(0)]*n for _ in range(n)]
    for j in range(1,s+1):
        r=mul(r,m)
        for a,c in product(range(n),repeat=2):
            b[a][c]+=(-1)**(j-1)*e[s-j]*r[a][c]*(e[s] if orient else 1)
    return b
A,B=eye(5),eye(5)
A[0][:2]=[Q(3,5),Q(-4,5)];A[1][:2]=[Q(4,5),Q(3,5)]
B[1][1]=B[2][2]=-1
A[4][4]=B[4][4]=Q(1,2)
v=[[Q(1,2)],[0],[0],[1],[Q(1,2)]]
for row in load('phase'):
    g=eye(5)
    for x in row['word'][::-1]:g=mul(g,A if x=='A' else B)
    original=mul(g,v);p=mul(poly(g,4),v)
    for i,a in zip((0,1,4),('x','y','flag')):
        assert Q(row[a])==original[i][0] and Q(row['poly_'+a])==p[i][0]
    assert original[0][0]**2+original[1][0]**2<=(1-original[4][0])**2
gain=[]
for row in load('sign'):
    g=eye(3);g[1][1]=int(row['s']);g[2][2]=Q(row['t'])
    p=poly(g,2)
    for i in range(3):assert Q(row['poly'+str(i+1)])==p[i][i]
    if int(row['n'])<=4:gain.append(int(p[0][0]/g[2][2]**2))
    if g[1][1]<0:assert poly(g,2,False)[0][0]<0<p[0][0]
# All scalar columns supplied to the native relation checks.
def confirm(name,expected):
    reads=re.findall(r'^read (\w+) = \[([0-9,]+)\]',Path('native/'+name+'.obl').read_text(),re.M)
    assert {k:list(map(int,v.split(','))) for k,v in reads}==expected
n=[i//2+1 for i in range(8)];f=[i%2 for i in range(8)]
confirm('Phase',dict(time=n,flip=f,mag=[2**i for i in n],raw=[1-i for i in f],clean=[1]*8,gain=gain))
w=list(product(range(2),repeat=3))
confirm('Score',dict(count=list(map(sum,w)),top=[int(sum(v)==1) for v in w],prefix=[int(sum(v[:2])==0)for v in w],
    hit=[int(v==(0,0,1)) for v in w],final=[v[-1]for v in w],
    depth=[next((i for i,(a,b) in enumerate(zip(v,(0,0,1))) if a!=b),3) for v in w]))
print('Dense matrix polynomial checked on',len(load('phase')),'coherent paths and 40 signed controls. All 12 native columns reconstructed.')
