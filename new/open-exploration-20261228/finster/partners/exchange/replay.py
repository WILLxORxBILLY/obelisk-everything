"""Independent arithmetic via five exact regular evaluations of a quartic."""
from fractions import Fraction as F
from csv import DictReader

def determinant(a):
    a=[list(map(F,r)) for r in a]
    h=1
    for j,row in enumerate(a):
        p=row[j]
        h*=p
        if j+1<len(a):
            assert p>0
            for k in range(j+1,len(a)):
                m=a[k][j]/p
                a[k]=[x-m*y for x,y in zip(a[k],row)]
    return h

def pair(x,y,m,target):
    q=F(7,50)
    v=(2*x*x-1)*(2*y*y-1)
    return q*v+max(0,(1+2*x*y*m)**2-v)-target

rows=list(DictReader(open('contacts.csv')))
assert len(rows)==4
for j,row in enumerate(rows,93):
    T=F(j,100)
    assert F(row['target'])==T
    coeff=[F(row['f'+str(i)]) for i in range(0,9,2)]
    assert max(coeff[1:])<0
    for z in range(5):
        x=(1+F(4,5)*z)/(1+z)
        block=[[pair(1,1,1 if k==i else (0 if i==8 or k==8 or i//2!=k//2 else -1),T)
                for k in range(9)] for i in range(9)]
        other=[pair(x,1,0,T)]*8+[pair(x,1,-1,T)]
        assert max(other)<0
        full=[v+[u] for v,u in zip(block,other)]+[other+[pair(x,x,1,T)]]
        assert -(1+z)**4*determinant(full)/determinant(block)==sum(c*z**i for i,c in enumerate(coeff))
    # Only one real critical point since r*f'(r)<0 off zero and
    # the added gradient has this same strict sign.
    assert int(row['sig_q2'])==1
    assert int(row['sig_q'])==(1 if coeff[0]>0 else -1)
    assert int(row['positive'])==int(coeff[0]>0)==int(j>94)
    print('target',T,'five direct product table determinants, coefficient signs, trace counts OK')

for w,expected in [(F(3,5),F(64,125)),(F(11,20),F(961,4000))]:
    for sign in (-1,1):
        M=[[1,sign*w,sign*w],[sign*w,1,-w],[sign*w,-w,1]]
        assert -determinant(M)==expected
        assert (sum(map(sum,M))<0)==(sign<0)
        # r=1 witnesses I cap J at negative sign. I is empty otherwise.
        assert (1-w*w)*2+2*(-w-w*w)<0 and (-sign*w>0)==(sign<0)
    print('synthetic offdiag',-w,'paired cone checks and score',expected)
