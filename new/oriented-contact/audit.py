"""Independent symbolic and Gaussian integer audits. Python 3.12, stdlib."""
from collections import Counter
from itertools import product, combinations, permutations
from fractions import Fraction
from pathlib import Path

def calls(word,reports,h):
    for t in word:
        j='xyz'.index(t.lower())
        yield 2*reports[j]+(h[j]^int(t.isupper()))

def coefficients(word,reports,mask):
    result=Counter()
    for h in product((0,1),repeat=len(reports)):
        s=(-1)**sum(h[i] for i in mask)
        # Monomials packed in base 16, per-entry degree at most 14.
        assert len(word)<16
        p={(i,i,0):s for i in (0,1)}
        for a in calls(word,reports,h):
            t=Counter()
            for (i,j,m),v in p.items():
                for k in (0,1):
                    t[i,k,m+16**(4*a+2*k+j)]+=v
            p=t
        key=tuple(v for j,v in enumerate(h) if j not in mask)
        for q,v in p.items():result[key,q]+=v
    return sum(bool(v) for v in result.values())

def plus(a,b):return a[0]+b[0],a[1]+b[1]
def times(a,b):return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def scale(s,a):return s*a[0],s*a[1]
def norm(a):return a[0]**2+a[1]**2
def nu(a):
    if a==(0,0):return float('inf')
    n=norm(a)
    return (n&-n).bit_length()-1
def quat(w,x,y,z):
    return ((w,x),(y,z),(-y,z),(w,-x))
def mm(a,b):
    return tuple(plus(times(a[2*i],b[j]),times(a[2*i+1],b[2+j])) for i in (0,1) for j in (0,1))
def frame(word,device,flip=False):
    F=[[(0,0)]*8 for _ in range(4)]
    for x,y,z in product((0,1),repeat=3):
        m=quat(1,0,0,0)
        for a in calls(word,(0,1,0),(x,y,z)):m=mm(device[a],m)
        F[2*x+z][4*y:4*y+4]=[scale(-1 if flip and x else 1,a) for a in m]
    return F
def det(F,I,J):
    total=(0,0)
    for p in permutations(J):
        term=((-1)**sum(x>y for x,y in combinations(p,2)),0)
        for i,j in zip(I,p):term=times(term,F[i][j])
        total=plus(total,term)
    return total
def profile(F):
    order=[];count=0
    for k in range(1,5):
        V=[nu(det(F,I,J)) for I in combinations(range(4),k) for J in combinations(range(8),k)]
        order.append(min(V));count+=len(V)
    assert count==494
    S=[plus(plus(a,d),scale(-1,plus(b,c))) for a,b,c,d in zip(*F)]
    return order,min(map(nu,S)),Fraction(sum(map(norm,S)),4*sum(norm(z) for row in F for z in row))

def prefix(w):return w[:w.index('z')+1]
def readfile(path,triples=False):
    D={2:[],6:[]}
    for row in Path(path).read_text().splitlines():
        r,*middle,w=row.split()
        if not triples:assert int(middle[0])==(1 if r=='2' else 0)
        D[int(r)].append(w)
    return D

if __name__=='__main__':
    assert __debug__
    pair=readfile('game.log');triple=readfile('triple-hits.txt',True)
    short={prefix(w) for w in pair[2] if len(w)<14}
    common={prefix(w) for w in pair[2]}&{prefix(w) for w in pair[6]}
    assert common=={'xXyYz'} and short=={'xyXyz','xyXz','xXyz'}
    assert [len(pair[i]) for i in (2,6)]==[5,658]
    assert [len(triple[i]) for i in (2,6)]==[1,65]
    print('pair prefix intersection',sorted(common),'short gap prefixes',sorted(short))
    for w in pair[2]:
        assert not coefficients(w,(0,1,0),(0,2))
        print('verified gap',len(w),w)
    T,=triple[2]
    assert T in triple[6] and len(T)==10
    assert all(len(w)>=10 for w in triple[6] if prefix(w) in short)
    # Six arbitrary qubit letters, independent even if the reports coincide.
    counts=[coefficients(T,(0,1,2),tuple(j for j in range(3) if m>>j&1)) for m in range(8)]
    assert all(counts[:-1]) and counts[-1]==0
    print('independent-sector triple',T,counts)
    for z in (0,1):
        r=(0,1,z)
        C=[coefficients(T,r,tuple(j for j in range(3) if m>>j&1)) for m in range(8)]
        assert all(C[:-1]) and C[-1]==0
        assert coefficients(T[:-1]+'z',r,(0,1,2))
        print('triple',r,C)
    assert not coefficients('xXyYXx',(0,0),(0,1))
    assert not coefficients('xXyYzZYy',(0,1,1),(1,2))
    w='xXyYzZyYZzyYxX';bad='xXyYzZyYZzYyxX'
    assert coefficients(w[:6],(0,1,0),(0,2)) and coefficients(bad,(0,1,0),(0,2))
    A=quat(1,2,0,0)
    devices=[(A,quat(1,0,2,0),A,quat(1,0,0,2)),
             tuple(quat(*v) for v in [(1,2,2,0),(2,-1,0,2),(0,2,1,-2),(2,0,2,1)]),
             tuple(quat(*v) for v in [(1,2,2,2),(2,1,2,-2),(2,2,-1,2),(2,-2,2,-1)])]
    inf=float('inf')
    for i,D in enumerate(devices):
        assert len({sum(map(norm,m)) for m in D})==1
        out=[profile(frame(s,D,f)) for s,f in [(w,False),(bad,False),(w,True)]]
        for x in out:print('device',i,*x)
        assert out[0][0]==out[2][0] and out[0][1]==inf and out[2][1]<inf and out[1][1]<inf
        if not i:assert out==[([0,8,20,inf],inf,0),([0,8,20,46],24,Fraction(516947968,6103515625)),([0,8,20,inf],12,Fraction(7424,15625))]
    # Stationary three-level countermodel. Each matrix is a signed permutation.
    Q=[[3,-2,1],[1,-3,-2],[-1,2,3],[2,3,-1]]
    assert all(sorted(map(abs,m))==[1,2,3] for m in Q)
    e=[0,0,0]
    for h in product((0,1),repeat=3):
        j=1
        for a in calls(T,(0,1,0),h):
            j=(1 if j>0 else -1)*Q[a][abs(j)-1]
        e[abs(j)-1]+=(-1)**sum(h)*(1 if j>0 else -1)
    assert e==[0,-2,-2]
    print('qutrit 010 signed columns and difference on first input',Q,e)
