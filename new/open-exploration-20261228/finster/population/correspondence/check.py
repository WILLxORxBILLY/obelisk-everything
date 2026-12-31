"""Reproduce the common-assignment cuts by exact evaluation. No solver required."""
from pathlib import Path
from itertools import product, permutations, combinations
from fractions import Fraction as Q
import csv, io, sys, tempfile
import sympy as S
if not __debug__:raise RuntimeError
sys.path.insert(0,str(Path('../../frames').resolve()))
from native import check
with tempfile.TemporaryDirectory()as t:
    check(Path('Star.obl'),Path(t))
def save(name,rows):
    f=io.StringIO()
    csv.writer(f,lineterminator='\n').writerows(rows)
    if '--write' in sys.argv:Path(name+'.csv').write_text(f.getvalue())
    assert Path(name+'.csv').read_text()==f.getvalue()
V=['00','11','01','10']
pairs=[(162,223,'11','00'),(2549,4731,'11','01'),(2549,5046,'11','10'),
       (4731,5046,'01','10'),(2780,5052,'00','10'),(4842,6549,'01','00')]
assert {frozenset(p[2:])for p in pairs}=={frozenset(p)for p in combinations(V,2)}
save('conflicts',[['first','second','vertex1','vertex2'],*pairs])
def tables(i=5,held=tuple(range(1,7)),rows=()):
    if i==0:
        assert sum(held)==6
        yield (held,)+rows
        return
    def choose(j,w,prefix):
        if j==5:
            if w<=held[5]:yield prefix+(w,)
            return
        for a in range(min(held[j],w)+1):
            yield from choose(j+1,w-a,prefix+(a,))
    for row in choose(i,6-i,(0,)*i):
        yield from tables(i-1,tuple(y-x for x,y in zip(row,held)),(row,)+rows)
def walk(rows):
    x=[[rows[i][j]-int(i<=j) for j in range(6)]for i in range(6)]
    taps=[]
    for k in range(4):
        z=[[0]*6 for _ in range(6)]
        for a in range(6):
            for b in range(a,6):
                for u,v in [(a+1,b),(a-1,b),(a,b+1),(a,b-1)]:
                    if min(u,v)<0 or max(u,v)>5:u,v=a,b
                    z[min(u,v)][max(u,v)]+=x[a][b]
        x=z
        for r in range(3-k%2):
            taps.append(sum(x[a][b]for b in range(r+1)for a in range(b+1)))
    return taps
selected={k for e in pairs for k in e[:2]}
O={}
R=[['id','triangle','scaled_taps']]
for i,t in enumerate(tables()):
    if i in selected:
        O[i]=walk(t)
        R.append([i,''.join(str(t[j][k])for j in range(6)for k in range(j,6)),' '.join(map(str,O[i]))])
assert i+1==25532
save('packets',R)
v=lambda x:str(O[x][1]%2)+str(O[x][2])
assert all(x[0]==-1 and x[1] in (-2,-1,0) and x[2] in (0,1) for x in O.values())
for a,b,u,w in pairs:
    assert O[a][3:]==O[b][3:] and {v(a),v(b)}=={u,w}
assert {tuple(sorted((O[a][1],O[b][1]))) for a,b,_,_ in pairs if O[a][2:]==O[b][2:]}=={(-2,-1),(-1,0)}
print('25,532 upper triangles. All quoted raw suffixes checked by folded motion.')
weights=[3,1,3,7]
def terms(row):
    return sum(weights[i]*weights[j] for i,j in combinations(range(len(row)),2)if row[i]==row[j])
def price(row):
    w=weights[:len(row)]
    return Q('.14')+Q(4*(sum(a*a for a in w)+2*terms(row)),sum(w)**2)
rows=[]
for t in product(range(3),repeat=4):
    h=terms(t[:3]);k=terms(t)
    assert k>=3 and 4*h+3*k>=21
    ok=all(t[i]!=t[j]for i,j in combinations(range(4),2)if V[i][1]==V[j][1])
    rows.append([''.join(map(str,t)),int(ok),h,k,price(t[:3]),price(t)])
save('assignments',[['tags','injective_per_symbol','prefix','full','prefix_price','full_price'],*rows])
assert sum(t[1]for t in rows)==36
assert {(h,k)for _,ok,h,k,*_ in rows if ok and 4*h+3*k==21}=={(0,7),(3,3)}
print('All six suffix edges reproduced from the quoted table. 81 assignments, 36 injective, 2 Pareto vertices.')
A=((1,1,2),(2,2,1),(2,2,1))
M=tuple(tuple(Q(x,sum(r))for x in r)for r in A)
def prod(v):
    a=1
    for t in v:a*=t
    return a
def perm(X):return sum(prod(row[j]for row,j in zip(X,p)) for p in permutations(range(3)))
assert perm(A)==24 and 24**3>16*29**2 and perm(M)==Q(6,25)
witness={'012':1,'021':4,'100':1,'101':1,'102':3,'201':3,'210':7}
assert sum(witness.values())==20
W=[['marks','independent','joint','repeats','price']]
for row in product(range(3),repeat=3):
    word=''.join(map(str,row))
    p=prod(M[i][v]for i,v in enumerate(row))
    w=Q(witness.get(word,0),20)
    h=sum(row[i]==row[j]for i,j in combinations(range(3),2))
    if w:
        assert row[0]!=row[1]
        for k in range(1,4):
            for b in range(3):assert abs(sum(r[b]for r in M[:k])-row[:k].count(b))<1
    W.append([word,p,w,h,Q('.14')+Q(4*(3+2*h),9)])
for j in [1,2]:
    for i,k in product(range(3),repeat=2):
        assert sum(r[j]for r in W[1:]if int(r[0][i])==k)==M[i][k]
    print(['','Independent','Joint'][j],'matching mass',sum(r[j]for r in W[1:]if not r[3]),'mean conditional L',sum(r[j]*r[4]for r in W[1:]))
save('paper',W)
cuts=[['support','atoms','shift','compact_scale','saving','inverse_diagonal','inverse_off_diagonal','least_deletion_cost','diameter2']]
for name,n,d,R in [('W',10,8,3),('D',16,10,Q(7,2))]:
    for s in [Q(1,100),Q(d,n*(n-1))]:
        T=S.Rational(s.numerator,s.denominator)
        K=(d*S.eye(n)-(S.Rational(d,n)+T)*S.ones(n))/S.Rational(str(R**2))
        M=K.inv()
        assert K.det()<0 and max(M)<=0 and M[0,1]<0
        assert (K*M)==S.eye(n)
        assert K[1:,1:].is_positive_semidefinite
        loss=Q(d,n*(n-1))-s
        assert sum(K[1:,1:])/(n-1)**2==S.Rational(str(loss/R**2))
        if not loss:assert M[0,0]==0
        cuts.append([name,n,s,R**2,s/R**2,M[0,0],M[0,1],loss/R**2,Q(2*d)/(R**2)])
save('facets',cuts)
print('W and D at two raised targets each. All deletion faces pass, boundary inverse diagonals vanish.')
