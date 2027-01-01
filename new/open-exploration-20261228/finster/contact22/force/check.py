"""Exact iid prices, Schur, dual contacts and all minimal joint obstructions."""
from fractions import Fraction as Q
from itertools import product,combinations
from math import prod,comb
import csv
assert __debug__
a=Q(5,2)+Q(1,10**24);d=a-Q(5,2)
g=(Q(47,50)-Q(7,50)*(a-1)**2)/(4*a)
k=4*a/(1+a)**2
V=[v for v in product([1,-1],repeat=5) if prod(v)==1]+[(Q(7,17),Q(23,17),1,1,1)]
def m(x,y):return Q(sum(i*j for i,j in zip(x,y)),5)
def z(x,y):return max(Q(),((1+a*m(x,y))**2-(a-1)**2)/(4*a))
M=[[z(x,y) for x in V]for y in V]
u=M[-1][:-1]
s=sum(u);w=sum(x*x for x in u)
h=1/(16+(s-1)**2/(1-w))
A,B,C=sorted(set(u),reverse=True)[:3]
assert sorted(u)==[0]*11+[C]+[B]*3+[A]
assert A+C<1<A+B and 2*B<1 and w<1<s and Q(53,1000)<h<Q(54,1000)<g<Q(1,16)
assert all(M[i][j]==int(i==j) for i in range(16) for j in range(16)) and M[-1][-1]==1
assert min(2*a/(1+a)*(1-m(x,y)) for x,y in combinations(V,2))>Q(1,16)
assert min(2*k*(1-z(x,y)) for x,y in combinations(V,2))>Q(1,16)
assert k*(h-g)<-Q(7,1000)
assert (61**4*2048*d)<Q(1,2000)**4
e=Q(1,1024)
J=(1-e)**2/16+e**2+e*(1-e)*s/8
ratio=(1-J)/(J-h)
assert 122-Q(94,5)<ratio<123-Q(94,5)
assert (1-g)**2>0 and (1-s/16)**2>0
print('Gram levels',*[str(x)for x in (A,B,C)])
print('sum',s,'sumSq',w,'h*',h,'g',g,'scale',k)
print('physical gap',k*(J-g)*(1+a)**2*Q(200,43)/256)
print('optimal compact shift',k*(h-g),'compact I',k*(J-g),'charged ratio',ratio,'last',122)
print('draw gap > 0, countermodel to sufficiency at these levels only')
with open('prices.csv','w') as f:
 t=csv.writer(f,lineterminator='\n')
 t.writerow('i j cosine hinge compact'.split())
 for i,x in enumerate(V):
    for j,y in enumerate(V):
        t.writerow([i,j,m(x,y),M[i][j],k*(M[i][j]-g)])
def classify(T):
 # nonnegative mass solving all selected stationarity equations at one shift
 R=[j for j in T if j!=16]
 L=sum(u[i] for i in R);W=sum(u[i]**2 for i in R)
 if 16 in T and L>1:
    coeff=[-u[i] if i in R else int(i==16) for i in range(17)]
    assert min(sum(coeff[i]*(M[i][j]-h)for i in T) for j in range(17))>0
    return 1
 q=[Q()]*17
 if 16 in T:q[16]=h*(1-L)/(1-W)
 for i in R:q[i]=h-u[i]*q[16]
 q[next(j for j in range(16) if j not in T and not u[j])]=1-sum(q)
 assert min(q)>=0 and sum(q)==1 and all(sum(M[i][j]*q[j] for j in range(17))==h for i in T)
 return 0
with open('joint.csv','w') as f:
 out=csv.writer(f,lineterminator='\n');out.writerow('i j l plus major high blocked'.split())
 for size in range(1,4):
    rows=list(combinations(range(17),size))
    vals=list(map(classify,rows))
    assert sum(vals)==(3 if size==3 else 0)
    print('row size',size,'checked',len(rows),'blocked',sum(vals))
    if size==3:
        for T,r in zip(rows,vals):
            bits=[int(16 in T),int(0 in T),int(any(i<16 and u[i]==B for i in T))]
            assert r==prod(bits)
            out.writerow([*T,*bits,r])
# Nonnegative dual charged by support, not coefficient norm.
p=[Q(0)]*17
p[-1]=Q(1,3)
for i in range(16):
 if u[i]<=C:p[i]=Q(1,18)
assert sum(p)==1 and sum(t>0 for t in p)==13
assert C<h and 11*h+h/B<1 and min(sum(p[j]*M[i][j] for j in range(17)) for i in range(17))>h
# 12 requires 11 zero classes, the light class and no extra. Then all missing labels receive zero.
assert 17*h<1
print('positive dual 13, signed dual 3, undivided equal sum 17 also suffices')
print('codes',16*comb(15,3)*12,'repair records',16*comb(15,3),'choices per record',3)
# tiny full-support neighborhood theorem
H=Q(1,10**18)
assert 61**4*2048*Q(1,10**88)<H**4
assert (Q(1,10**8)-H)**2>(Q(68,25)+H)*3*H
assert Q(172,25)*16*700*Q(1,10**8)<Q(1,16)
print('uniform insertion width 10^-88, squared distance charge < 1/16')
