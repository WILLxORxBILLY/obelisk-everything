"""Report 104. Rational checks of contacts and conflict prices."""
from fractions import Fraction as F
import csv,io,sys
from pathlib import Path
from itertools import combinations
assert __debug__
D=[20,24,18,0,9,6,5,10,17,3,27,23,15,12,29,30]
allowed=[[i+5] for i in range(5)]+[[(i+1)%5,i+5] for i in range(5)]+[[0]]+[[i,i+1] for i in range(4)]+[[4]]
assert sorted(D)==[i for i in range(32) if i.bit_count()%2==0]
rows=io.StringIO()
w=csv.writer(rows,lineterminator='\n')
w.writerow(['w_slot','d_column','d_mask','available','chosen'])
A=[[int((x>>(i%5))%2==(i<5)) for x in D]for i in range(10)]
B=[[int(i in e) for e in allowed]for i in range(10)]
for i in range(10):
 for j in range(16):
    assert B[i][j]<=A[i][j]
    w.writerow([i,j,D[j],A[i][j],B[i][j]])
assert sum(map(sum,A))==80 and sum(map(sum,B))==25
p=Path('incidence.csv')
if '--write' in sys.argv:p.write_text(rows.getvalue())
assert rows.getvalue().encode()==p.read_bytes()
c,b=F(47,50),F(7,50)
gap=c-b*F(3,2)
assert gap==F(73,100) and c-b==F(4,5) and c-b*F(9,4)==F(5,8)
# Centered cross matrix A−J/2 has squared singular values 8,0.
for i in range(10):
 for j in range(10):
    assert sum((2*t-1)*(2*s-1) for t,s in zip(A[i],A[j]))==16*(int(i==j)-int(abs(i-j)==5))
assert (2*gap)**2*8<80
r2=(8+b-c)*(10+b*F(9,4)-c)
assert r2==F(135,2) and (F(2795,1000)*F(16,5)-gap)**2<r2<(F(2796,1000)*F(16,5)-gap)**2
limit=[]
for n in range(11):
    ok=[]
    for m in range(17):
        a,d=F(n,8),F(m,10)
        z=b*(a+F(3,2)*d)/(1+b*(a+F(9,4)*d))
        assert 0<=z<F(2,3)
        cap=c*(z*z/b+a*(1-z)**2+d*(1-F(3,2)*z)**2)
        if cap<=1:ok.append(m)
    assert ok==list(range(len(ok)))
    limit.append(ok[-1])
print('Allowed opposite sizes',limit)
assert limit==[16,14,12,10,9,7,6,4,3,1,0]
for k in range(11):
    for S in combinations(range(10),k):
        assert sum(not any(B[i][j] for i in S) for j in range(16))<=limit[k]
print('Exact threshold 73/50. Graph threshold in (2.795,2.796). 25 edges checked over 1024 subsets.')
W=[[0],[0,1],[1],[2],[2,3],[3],[4],[4,5],[5],[5,6],[6],[7],[7,8],[8],[8,9],[9]]
D2=[9,3,23,20,15,29,30,18,10,12,24,27,0,17,5,6]
assert sorted(D)==sorted(D2)
rows=io.StringIO()
w=csv.writer(rows,lineterminator='\n')
w.writerow(['w_slot','d_column','d_mask','available','chosen'])
for i in range(10):
 for j in range(16):
    avail=A[i][D.index(D2[j])]
    assert int(i in W[j])<=avail
    w.writerow([i,j,D2[j],avail,int(i in W[j])])
p=Path('forest.csv')
if '--write' in sys.argv:p.write_text(rows.getvalue())
assert rows.getvalue().encode()==p.read_bytes()
assert sum(map(len,W))==22
t=F(554,607)
def price(n,m):
 a,d=F(n,8),F(m,10)
 return 1/(a+d-b*(a+F(3,2)*d)**2/(1+b*(a+F(9,4)*d)))
assert price(4,10)==t
for k in range(11):
    for S in combinations(range(10),k):
        m=sum(not set(S)&set(e) for e in W)
        assert price(k,m)>=t
need=[16-max(m for m in range(17) if m+k>0 and price(k,m)>t) for k in range(11)]
assert need==[0,1,3,5,7,8,10,11,13,14,16]
print('Strict expansion at 554/607',need)
parts=[]
for cuts in combinations(range(1,10),3):
    x=(0,)+cuts+(10,)
    a=[j-i for i,j in zip(x,x[1:])]
    if sorted(a)==a and all(sum(z)!=4 for k in [1,2,3] for z in combinations(a,k)):
        parts.append(a)
assert parts==[[1,1,1,7]]
assert F(22)*9<200<23*F(89,10)
assert (8+b-t)*(10+b*F(9,4)-t)<(9+F(21,100)-t)**2
print('22-edge forest and component obstruction passed')
