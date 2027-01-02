"""Span all echo tests through each length without assuming a presentation of the signed lift."""
import sys
from pathlib import Path
assert __debug__

def insert(row, piv):
    while row:
        i=row.bit_length()
        if i in piv:row^=piv[i]
        else:
            piv[i]=row
            return True
    return False

def rank(n):
    piv={}; ranks=[]; basis=[]
    P={0:[(0,'')]}
    for length in range(1,n+1):
        Q={}
        for v,arr in P.items():
            for i in range(n):
                y=v^(1<<i); new=Q.setdefault(y,[])
                flip=1<<(v*n+i)
                new.extend((u^flip,w+str(i+1)) for u,w in arr)
        for x,arr in Q.items():
            # Keep original words for replay. Reduction is performed only on differences.
            ps={}; L=[arr[0]]
            for a,w in arr[1:]:
                if insert(a^arr[0][0],ps):L.append((a,w))
            Q[x]=L
            if not x:continue
            for a,w in L:
                b=a
                while b:
                    j=(b&-b).bit_length()-1
                    b&=b-1
                    a^=1<<(((j//n)^x)*n+j%n)
                if insert(a,piv):
                    basis.append((w,x,int(x.bit_count()%4 in (1,2))))
        P=Q
        ranks.append(len(piv))
    assert ranks[-1]==(n-1)*(1<<n)+1
    if n>=4:assert ranks[-1]-ranks[-2]==2*n-1
    print('directed echo ranks',n,ranks)
    if n==8:
        assert ranks==[8,64,372,862,1366,1674,1778,1793]
        Path(sys.argv[1]).write_text('half\tmask\tcharge\n'+''.join(f'{w}\t{x}\t{a}\n' for w,x,a in basis))
for n in (3,4,5,6,7,8):rank(n)
