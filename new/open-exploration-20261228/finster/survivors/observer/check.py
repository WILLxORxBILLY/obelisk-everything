"""Exact certificates for the 15-bin price, panel and observer. No solver oracle."""
from fractions import Fraction as Q
from itertools import combinations,product,accumulate
import csv,sys,io,math
from pathlib import Path
from tempfile import TemporaryDirectory
from flint import fmpz_mat
if not __debug__:raise RuntimeError
sys.path.insert(0,str(Path('../../frames').resolve()))
from native import check
def put(name,s):
 if '--write' in sys.argv:Path(name).write_text(s)
 assert Path(name).read_text()==s,name
def save(name,rows):
 f=io.StringIO()
 csv.writer(f,lineterminator='\n').writerows(rows)
 put(name,f.getvalue())
edges=[''.join(c)for c in combinations("012345",2)]
def D(a,b):return int(set(a).isdisjoint(b))
def B(a,b):return int(len(set(a)&set(b))==1)
def C(a,b):return 200*(a==b)+236*D(a,b)+7
assert all(C(a,b)==243-236*B(a,b)-36*(a==b) for a,b in product(edges,repeat=2))
stars=[set(x for x in edges if i in x) for i in '012345']
cliques=[set(t)for t in combinations(edges,5) if all(B(x,y)for x,y in combinations(t,2))]
assert len(cliques)==6 and all(t in stars for t in cliques)
assert all(sum(B(x,y) for y in t)==2 for t in stars for x in edges if x not in t)
m=fmpz_mat([[50*(a==b)+59*D(a,b)for a in edges]for b in edges])
assert m.charpoly().degree()==15
assert m.charpoly()==fmpz_mat([[(404 if j==0 else -127 if j<=5 else 109) if j==k else 0 for j in range(15)]for k in range(15)]).charpoly()
print('Six largest stars, external hit degrees and price eigenvalues verified.')
def depth(a):
 return [[i,j,C(a[i],a[j])+C(a[i+1],a[j+1])-C(a[i+1],a[j])-C(a[i],a[j+1])] for i in range(14) for j in range(i,14)]
best='01 02 05 12 13 14 15 23 24 25 45 35 34 04 03'.split()
order='25 35 02 23 04 34 24 15 01 14 12 03 45 05 13'.split()
rows=[['order','left','right','gap','mixed_times_50']]
for n,a in [('ten',best),('zero',order)]:
 assert sorted(a)==edges
 tab=depth(a)
 k=max(j-i for i,j,v in tab if v)
 print(n,'maximum price separation',k)
 if n=='ten':assert k==10
 rows.extend([n,i,j,j-i,v]for i,j,v in tab)
save('band.csv',rows)
# No depth <=9. In the two ends, compare every row and column to its outermost entry.
def permitted(l,r):
 return all(D(l[0],r[0])+D(l[i],r[j])==D(l[i],r[0])+D(l[0],r[j])
            for i in range(1,len(l))for j in range(1,len(r))if i+j<=5)
states=[(['01',a],[b]) for a in ('02','23')for b in edges if b not in ('01',a)]
counts=[]
while states:
 counts.append(len(states))
 nxt=[]
 for l,r in states:
  assert len(l)+len(r)<10
  for b in set(edges)-set(l+r):
   u,v=(l+[b],r)if len(l)<=len(r)else(l,r+[b])
   if permitted(u,v):nxt.append((u,v))
 states=nxt
print('No depth nine ordering, alternating end counts',counts)
g=list(csv.DictReader(open('../../realization/probes/graphs.csv')))
assert len(g)==168
U=[[int(a in r['support'].split()) for a in order]for r in g]
R=[int(25*Q(r['disjoint']))for r in g]
P=[list(accumulate(r)) for r in U]
L=[0,-80,-85,-81,-113,-102,-70,-103,-135,-54,50,-10,-8,49,52]
Q0=[-80,-8,5,-10,2,6,-8,-5,15,15,-7,0,7,0]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def coeff(t):return [r+[p[i]*p[i+d]for d in range(t+1) for i in range(14-d)] for r,p in zip(U,P)]
A=coeff(8)
V=[dot(L,u)+dot(Q0,[x*x for x in p])for u,p in zip(U,P)]
assert all(v>=2 if d else v==0 for v,d in zip(V,R))
assert [sum(row)for row in zip(*U)]==[56]*15
assert fmpz_mat(A).rank()==89
assert fmpz_mat([a+[d] for a,d in zip(A,R)]).rank()==90
B9=coeff(9)
assert fmpz_mat(B9).rank()==fmpz_mat([a+[d] for a,d in zip(B9,R)]).rank()==91
mat=fmpz_mat([a+[-d]for a,d in zip(B9,R)])
T,count=mat.nullspace()
for i in range(count):
 if T[mat.ncols()-1,i]:
  q=[str(Q(int(T[j,i]),int(T[mat.ncols()-1,i])))for j in range(mat.ncols()-1)]
  break
save("price.csv",[["column","weight"]]+list(enumerate(q)))
null,k=fmpz_mat(A).transpose().nullspace()
for j in range(k):
 x=[int(null[i,j])for i in range(168)]
 if dot(R,x):
  x=[v//math.gcd(*x) for v in x]
  break
assert sum(x)==0 and dot(R,x) and all(dot(x,c)==0 for c in zip(*A))
save('stars.csv',[['row','support','disjoint25','dual','signed']]+[[i,g[i]['support'],R[i],V[i],x[i]]for i in range(168)])
save('order.csv',[['bin','ten','zero','linear','square']]+[[i,best[i],order[i],L[i],(Q0+[0])[i]]for i in range(15)])
print('Static dual minimum on nonstars',min(v for v in V if v))
print('Time 8 signed relation, max entry and pairing',max(map(abs,x)),dot(R,x))
print('Time 8 ranks 89/90 and time 9 ranks 91/91')
# Native comparison across the entire graph in the static order.
labels=[0,1,2,7,11,15]
def x(a):return 'x'+str(labels[int(a[0])]^labels[int(a[1])])
raw=Path('../../realization/probes/Contact.obl').read_text().split('case target =')[0].replace('model Contact','model Static')
pairs=list(product(order[:1],order))
raw+='case second = ['+','.join(x(b)for a,b in pairs)+']\n'
raw+='read zero = '+str([0]*15)+'\n'
for j,a in enumerate(order):
 wanted=[B(a,b)for _,b in pairs]
 raw+=f'read test{j} = compare({x(a)},second)\nread target{j} = {wanted}\nread err{j} = other(test{j},target{j})\nprove force(zero,0,err{j},0)\n'
put('Static.obl',raw)
with TemporaryDirectory() as work:
 values=check(Path('Static.obl'),Path(work))
 for j,a in enumerate(order):assert values[f'test{j}']==[B(a,b)for _,b in pairs]
print('225 graph comparisons checked in the actual static order.')
# The pinned six-bin acquisition, reconstruction from the stated positive controls.
import json,hashlib
assert hashlib.sha256(Path('six.json').read_bytes()).hexdigest()=='d8b7394b4c6b347db525601fc7a4f24a7eec4b9e54763b7c883559e096b1249c'
f=json.load(open('six.json'))
assert all(Q(sum(C(a,b)for a,b in product(s,t)),1250)==Q(47,50)+Q(1016,625)*(s!=t)for s,t in product(stars,repeat=2))
B6=f['integer_rows']
tap=f['row_ti']
assert tap==[[t,j] for t in [1,2,3,4]for j in range(2+t%2)]
coeff=[-2,0,1,0,0,2,-1,Q(1,3),0,0]
assert fmpz_mat(B6).rank()==10
assert list(map(tuple,f['column_ab']))==list(combinations(range(5),2))
assert [dot(coeff,r)for r in zip(*B6)]==[int(b==a+1)for a,b in f['column_ab']]
assert not any(row[-1]for row in B6[:5])
inv=[[Q(v)for v in r]for r in f['physical_inverse']]
den=[4**t for t,_ in tap]
assert list(map(int,f['tick_denominators']))==den
assert all(sum(inv[i][l]*B6[l][j]/den[l]for l in range(10))==int(i==j)for i,j in product(range(10),repeat=2))
assert [Q(dot(r,f['signed_test']['X']),d)for r,d in zip(B6,den)]==list(map(Q,f['signed_test']['y']))
save('taps.csv',[['time','tap','physical_weight']]+[[t,i,d*w]for (t,i),d,w in zip(tap,den,coeff)])
print('Center cost, ten taps, signed fixture, full inverse and sparse five-weight price decoder passed.')
