"""Four parent comparison algebras and conditional price."""
from itertools import combinations,product
from fractions import Fraction as Q
import csv
assert __debug__
def hit(M,x,y):
 a,b,c,d=[M>>i&1 for i in range(4)]
 G=(2+4*a+8*b,1+4*c+8*d,8+a+2*c,4+b+2*d)
 return sum((y&g).bit_count() for i,g in enumerate(G) if (x>>i)&1)%2
def mul(M,x,y):
 return sum(hit(M,1<<i,y&((1<<i)-1))for i in range(4) if x>>i&1)%2
def rows():
 for M in range(16):
    rad=[x for x in range(16) if all(not hit(M,x,y)for y in range(16))]
    null=len(rad).bit_length()-1
    assert null==2*(((M&9)==9)^((M&6)==6))
    for w in product([1,-1],repeat=4):
        z={2**i+2**j:Q(w[i]*w[j],2)for i,j in product((0,1),(2,3)) if not hit(M,2**i,2**j)}
        assert sum(t*t for t in z.values())==Q(4-M.bit_count(),4)
        D={}
        for x,y in product(z,repeat=2):
            D[x^y]=D.get(x^y,0)+z[x]*z[y]*(-1)**mul(M,x,y)
        if not null:assert all(j==0 or v==0 for j,v in D.items())
    if null:
        yield M,M.bit_count(),null,6,8,-1,-1,-1,-1,-1,-1
        continue
    E=[1,2,4,8]
    h,=[x for x in range(16) if all(hit(M,x,y)for y in E)]
    S=E+[h]
    omega=max(i for i in range(1,6)if any(all(hit(M,x,y)for x,y in combinations(k,2))for k in combinations(S,i)))
    r=Q(4-M.bit_count(),4)
    d=Q(7,50)+4+Q(34,25)*r
    low=min(1+Q(1,omega),Q(4,omega)+Q(7,50))
    high=min(1+Q(1,omega),Q(4,omega)+Q(2,5))
    yield M,M.bit_count(),null,4,4,h,omega,r,d,low,high
with open('chart.csv','w')as f:
 w=csv.writer(f,lineterminator='\n')
 w.writerow('mask,ones,nullity,projective,faithful,fifth,omega,cos2,iidbase,minlow,minhigh'.split(','))
 w.writerows(rows())
b=list(rows())
for i in range(5):
 p=[x for x in b if x[1]==i and x[2]==0]
 if p:print('hits',i,'charts',len(p),'clique',p[0][6],'prices',str(p[0][-2]),str(p[0][-1]))
for label in (37,51):
 a=[(int(r['m6']),int(r['m8']))for r in csv.DictReader(open('../native/charges.csv'))if int(r['l6'])==label]
 ok=[(i,j)for i,j in a if b[i][2]==b[j][2]==0]
 print('mask6',label,'paired charts',len(ok),'prices',len({(b[i][7],b[j][7])for i,j in ok}),'both opposite',int((15,15)in ok))
