"""Finite checks of the auxiliary pulse construction and sharp scan count."""
from itertools import permutations, combinations
from collections import Counter
from math import comb
import numpy as np

# Label base 4 digits I,X,Z,Y, low bit X, high bit Z. Product returns i^phase times a Hermitian Pauli.
def multiply(a,b):
    p=0
    x,y=a,b
    while x or y:
        A,B=x%4,y%4
        p += (A==3)+(B==3)-((A^B)==3)+2*((A>>1)&B)
        x//=4
        y//=4
    return p%4,a^b

def lift(seq):
    # Put the auxiliary at the lowest base-4 digit. Executed conjugations are +pi/4.
    v,phase=4*seq[0]+1,0
    pulses=[v]
    for s in seq[1:]:
        anticommute=multiply(s,v//4)[0]%2
        axis=4*s+(0 if anticommute else 2)
        # e^(i pi/4 Q) V e^(-i pi/4 Q) = i Q V
        p,v=multiply(axis,v)
        assert p%2==1 and v%4 in (1,3)
        phase=(phase+p+1)%4
        pulses.append(axis)
    assert phase in (0,2)
    return pulses,v//4,v%4,1-phase

I=np.eye(2,dtype=complex)
X=np.array([[0,1],[1,0]],complex)
Z=np.diag([1,-1])
Y=1j*X@Z
def pauli(a,n):
    if n==0: return np.ones((1,1))
    return np.kron(pauli(a//4,n-1),[I,X,Z,Y][a%4])
def mm(x,y):
    return np.einsum("ij,jk->ik",x,y,optimize=False)
def dense(seq,theta):
    pulses,t,h,sign=lift(seq)
    n=(max(seq).bit_length()+1)//2
    def rotation(a,b):
        return np.cos(b)*np.eye(2**(n+1))+1j*np.sin(b)*pauli(a,n+1)
    U=rotation(pulses[0],theta)
    for a in pulses[1:]:
        Q=rotation(a,np.pi/4)
        U=mm(mm(Q,U),Q.conj().T)
    project=(I+sign*pauli(h,1))/2
    target=np.cos(theta)*np.eye(2**n)+1j*np.sin(theta)*pauli(t,n)
    err=np.linalg.norm(mm(U,np.kron(np.eye(2**n),project))-np.kron(target,project))
    assert err<1e-12
    return err

def check_words():
    count=Counter()
    for k in range(1,5):
        for seq in permutations(range(1,16),k):
            L={0}
            for a in seq:
                L|={b^a for b in L}
            if len(L)!=2**k: continue
            axes,t,h,sign=lift(seq)
            x=0
            for a in seq: x^=a
            assert t==x and len(axes)==k
            count[k]+=1
    assert list(count.values())==[15,210,2520,20160]
    print("All independent ordered tuples in F2^4 by length",dict(count))
    print("Dense matrix test (commuting, mixed, and anticommuting controls), maximum error",
          max(dense(seq,theta) for seq in [[8,2],[1,4,2,8],[1,2,4,8],[1,4,16,64],[1,2],[1,4,3,8]]
              for theta in [np.pi/4,0.31,-0.49,1.33]))
    for n in range(1,5):
        m=2*n
        menu=[1<<i for i in range(m)]+[(1<<m)-1]
        dist={0:0}
        for a in menu:
            for v,r in list(dist.items()):
                dist[v^a]=min(dist.get(v^a,100),r+1)
        assert len(dist)==2**m and max(dist.values())==n
        print("basis plus total, n =",n,"radius",max(dist.values()),"pulses",2*n-1)

def check_deletions():
    counts=Counter()
    for menu in combinations(range(1,16),5):
        def distances(axes):
            d={0:0}
            for a in axes:
                for b,r in list(d.items()):
                    d[a^b]=min(d.get(a^b,100),r+1)
            return d
        d=distances(menu)
        if len(d)!=16: continue
        q=sum(len(distances(set(menu)-{a}))<16 for a in menu)
        even=all(sum(multiply(a,b)[0]%2 for b in menu)%2==0 for a in menu)
        assert even==(q==0)
        assert max(d.values())==2+(q+1)//2
        counts[q,max(d.values())]+=1
    print("Spanning five-label menus by (indispensable, radius)",dict(counts))
    assert sum(counts.values())==comb(15,5)-15*comb(7,5)

def check_scans():
    # Double a path. Toggle remaining orientations to remove odd outdegrees,
    # except one if the rank is odd. Use an arbitrary spanning tree of the complement.
    for d in range(3,25):
        paired={(i,i+1) for i in range(d-1)}
        remaining=set(combinations(range(d),2))-paired
        directed=paired|{(b,a) for a,b in paired}|remaining
        if d>=4:
            order=[0]
            parent={}
            for a in order:
                for b in range(d):
                    if b not in order and tuple(sorted((a,b))) in remaining:
                        parent[b]=a
                        order.append(b)
            assert len(order)==d
            for a in reversed(order[1:]):
                if sum(u==a for u,v in directed)%2:
                    x,y=sorted((a,parent[a]))
                    directed.remove((x,y))
                    directed.add((y,x))
        count=Counter(u for u,v in directed)
        r=d*(d+1)//2-1
        assert len(directed)==r and len(count)==d
        assert sum((v+1)//2 for v in count.values())==(r+1)//2
        assert len({tuple(sorted(e)) for e in directed})==comb(d,2)
    print("Sharp scan design verified in spacetime dimensions 3 through 24")

if __name__=='__main__':
    check_words()
    check_deletions()
    check_scans()
