"""Full-rank exhaustive scan in original chain coordinates, modulo a prime."""
from math import comb
import runpy
from itertools import combinations

assert __debug__
base=runpy.run_path('../../../beal/Certificates.py')
p=2**61-1

def scan(columns,pivot=None):
    # Quotient by the common pivot. Every remaining choice needs n columns.
    if pivot is not None:
        j=next(j for j,t in enumerate(pivot) if t)
        w=pow(pivot[j],-1,p)
        e=[x*w%p for x in pivot[:j]+pivot[j+1:]]
        columns=[[(x-y*v[j])%p for x,y in zip(v[:j]+v[j+1:],e)] for v in columns]
    n=len(columns[0])
    if n==1:
        assert all(c[0] for c in columns)
        return len(columns)
    return sum(scan(columns[k+1:],v) for k,v in enumerate(columns[:len(columns)-n+1]))

if __name__=='__main__':
    print('m  literal 0..2m full-rank m-subsets modulo',p)
    for m in range(1,11):
        w=base['solve'](m)
        base['verify'](m,w)
        assert m==10 or sum(x>0 for x in w)==(1 if m==1 else m+1)
        T=[x%p for x in base['target'](m)]
        C=[[x%p for x in v] for v in base['distributions'](m)]
        if m==1:
            assert C[1][0]*T[1]==C[1][1]*T[0]
            print('1  singleton exact t=1, no universal m+1 claim')
        elif m==2:
            # C_t has mass 8^t. The only singular pair gives a negative mass.
            from flint import fmpz_mat
            assert [S for S in combinations(range(5),2) if not fmpz_mat([C[i] for i in S]+[T]).det()]==[(1,2)]
            assert C[1]!=C[2] and C[1][0]==0 and C[2][0]>0
            assert [x-y for x,y in zip(C[2],C[1])]==[8*x for x in T]
            print("2  sole signed two-term support (1,2), weights (-1,8)/7, positive minimum 3")
        else:
            total=scan(C,T)
            assert total==comb(2*m+1,m)
            print(m,total,'minimum',m+1, flush=True)
