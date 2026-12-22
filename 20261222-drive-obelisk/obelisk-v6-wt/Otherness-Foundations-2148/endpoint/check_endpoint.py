"""Exact endpoint and two-qubit horizon checks, Python 3.9+, no dependencies."""
from itertools import combinations, product

def pop(x):
    return bin(x).count("1")

def verify_path(n):
    # Bit j denotes endpoint j+1. Integer labels implement the quotient
    # by the all-ones vector via the representative with high bit clear.
    N=2*n+2
    full=(1<<N)-1
    def rep(x):
        return min(x,x^full)
    def B(x,y):
        return pop(x&y)%2
    def edge(i,j):
        return rep((1<<(i-1))|(1<<(j-1)))
    def pulse(x,a):
        return rep(x^a) if B(x,a) else x
    q=[edge(i,i+1) for i in range(1,N)]
    assert len({edge(i,j) for i,j in combinations(range(1,N+1),2)})==N*(N-1)//2
    counts=[]
    for enabled in [False,True]:
        R={q[0]}
        M=q if enabled else q[1:]
        row=[]
        for k in range(2*N-3):
            predicted={edge(i,j) for i,j in combinations(range(1,N+1),2)
                       if i+j<=k+3 and (enabled or i==1)}
            assert R==predicted
            row.append(len(R))
            R=R | {pulse(x,a) for x in R for a in M}
        assert R==predicted
        counts.append(row)
    print('N',N,'star, full path',*counts)

def paley():
    def entry(i,j):
        if i==j: return 0
        if i==0: return 1
        if j==0: return -1
        return 1 if (j-i)%7 in (1,2,4) else -1
    return [[entry(i,j) for j in range(8)] for i in range(8)]

def pfaff(A,indices):
    if not indices: return 1
    return sum((-1)**(k+1)*A[indices[0]][indices[k]]*
               pfaff(A,indices[1:k]+indices[k+1:]) for k in range(1,len(indices)))

def check_skew(A,d):
    for i,u in enumerate(A):
        for j,v in enumerate(A):
            assert u[j]==-v[i]
            assert sum(x*y for x,y in zip(u,v))==(d if i==j else 0)

# In the real Euclidean Clifford algebra gamma_i^2 = 1, store the even
# products P_x = i^(|x|/2) gamma_x, with gamma indices in ascending order.
# Multiplication returns the power of i and the XOR label.
def mul(x,y):
    crossings=sum(pop((b-1)&y) for b in (1<<i for i in range(8)) if b&x)
    return (pop(x&y)+2*crossings)%4,x^y

def verify_chirality(C):
    F=255
    labels=[x for x in range(128) if pop(x)%2==0]
    assert len(labels)==64
    # i^4 gamma_1...gamma_8 = chirality. Use only the even monomials.
    def reduce_label(x,chi):
        if x<128: return 1,x
        power,y=mul(x,F)
        assert power%2==0
        return chi*(-1)**(power//2),y
    def multiply(A,B,chi):
        out={}
        for x,a in A.items():
            for y,b in B.items():
                p,z=mul(x,y)
                sign,t=reduce_label(z,chi)
                # Gaussian integer pair (real,imaginary) for each product.
                re,im=out.get(t,(0,0))
                ar,ai=((1,0),(0,1),(-1,0),(0,-1))[p]
                out[t]=re+a*b*sign*ar,im+a*b*sign*ai
        assert all(im==0 for re,im in out.values())
        return {t:re for t,(re,im) in out.items() if re}
    def character(x,y):
        return (-1)**pop(x&y)
    assert all(sum(character(a,x)*character(a,y) for a in labels)==64*(x==y)
               for x in labels for y in labels)
    for switch in [1,-1]:
        D=[switch]+[1]*7
        A=[[D[i]*C[i][j]*D[j] for j in range(8)] for i in range(8)]
        pf=pfaff(A,tuple(range(8)))
        assert abs(pf)==49
        for chi in [1,-1]:
            H={}
            for i,j in combinations(range(8),2):
                s,x=reduce_label((1<<i)|(1<<j),chi)
                H[x]=s*A[i][j]
            assert len(H)==28 and 0 not in H
            H2=multiply(H,H,chi)
            H3=multiply(H2,H,chi)
            if pf==49*chi:
                assert H3=={x:112*a for x,a in H.items()}
                assert H2[0]*8==224
                assert not (H.keys() & H2.keys())
                # Projector (H² + 4 sqrt(7) H)/224 has trace 1.
                # The coefficient at each edge, times 8, is A_ij/sqrt(7).
                assert all(8*4*7*abs(a)==224 for a in H.values())
                print('Pf',pf,'chirality',chi,'H^3=112 H, 28 equal magnitudes, 64 even outcomes')
            else:
                assert H2=={0:28}
                print('Pf',pf,'chirality',chi,'H^2=28 I, wrong-sector loss certified')

def verify_six():
    # k=2 on endpoints 1..4, with the unused pair filled separately.
    check_skew([[0,1,1,1],[-1,0,1,-1],[-1,-1,0,1],[-1,1,-1,0]],3)
    K=[[0,1,1,1,1,0],[-1,0,1,-1,0,1],[-1,-1,0,0,1,-1],
       [-1,1,0,0,-1,-1],[-1,0,-1,1,0,1],[0,-1,1,1,-1,0]]
    check_skew(K,4)
    assert all(abs(K[i][j])==1 for i,j in combinations(range(6),2) if i+j<=4)
    # k=4,5: A(t) has affine entries in t. A(t)A(t)^T-5I is a
    # multiple of t²-t-1. Test the polynomial identity at three points.
    def mat(t):
        u=1-t
        return [[0,1,1,1,1,1],[-1,0,1,-1,-1,1],[-1,-1,0,t,u,0],
                [-1,1,-t,0,0,-u],[-1,1,-u,0,0,-t],[-1,-1,0,u,t,0]]
    for i,j in product(range(6),repeat=2):
        def err(t):
            A=mat(t)
            assert A[i][j]==-A[j][i]
            return sum(x*y for x,y in zip(A[i],A[j]))-5*(i==j)
        assert all(err(t)==-err(0)*(t*t-t-1) for t in (0,1,2))
        if i<j and i+j<=6:
            ab=mat(0)[i][j],mat(1)[i][j]
            assert ab in [(1,1),(-1,-1),(0,1),(1,0)]
    assert 5>2**2  # (|t|+|1-t|)/2=sqrt(5)/2 > 1
    # k=6: no three full, flat, orthogonal skew rows. Normalize the first.
    n=0
    for bits in product((-1,1),repeat=7):
        rows=[[0,1,1,1,1,1],[-1,0,*bits[:4]],[-1,-bits[0],0,*bits[4:]]]
        if all(sum(a*b for a,b in zip(x,y))==0 for x,y in combinations(rows,2)):
            n+=1
    assert n==0
    print('N 6 k=2,3,4,5 exact lower certificates, k=6 full three-row obstructions 128/128')

if __name__=='__main__':
    if not __debug__: raise SystemExit('Do not run with -O')
    for n in range(2,7): verify_path(n)
    C=paley()
    check_skew(C,7)
    print('Paley C, CC^T=7I')
    for row in C: print(' '.join(f'{a:2d}' for a in row))
    verify_chirality(C)
    verify_six()
