"""Exact integer controls for finite private memory, noncommuting recurrence and sampling."""
from itertools import permutations,product
from math import lcm
from fractions import Fraction as Q
def perm_pow(p,n):
    q=tuple(range(len(p)))
    while n:
        if n&1:q=tuple(p[i]for i in q)
        p=tuple(p[i]for i in p)
        n//=2
    return q
def mono(p,phase,n):
    q=list(range(len(p)));v=[0]*len(p)
    for _ in range(n):
        v=[t+phase[i]for t,i in zip(v,q)]
        q=[p[i]for i in q]
    return q,v
def echo(a,b):
    p,u=a;q,v=b
    return all(q[p[i]]==p[q[i]] and u[i]+v[p[i]]==v[i]+u[q[i]] for i in range(len(p)))
def recurrence():
    for d in range(1,7):
        P=list(permutations(range(d)))
        L=lcm(*range(1,d+1))
        assert all(perm_pow(p,L)==P[0]for p in P)
        # A phase at one marked memory index distinguishes every nontrivial shift.
        for n in range(1,L):
            i=next(j for j in range(1,d+1)if n%j)
            p=list(range(1,i))+[0]+list(range(i,d))
            a=mono(p,[0]*d,n);b=mono(P[0],[1]+[0]*(d-1),n)
            assert not echo(a,b)
        print('D',d,'minimal power',L,'permutations',len(P))
    A=[mono(p,z,12) for p in permutations(range(4))for z in product(range(2),repeat=4)]
    assert all(echo(x,y)for x in A for y in A)
    print('monomial pairs',len(A)**2,'integer phase histories')
def rotation(n):
    # A=diag(z,z*), B=real rotation by arg z, z=(3+4i)/5.
    # AB-BA has equal singular values 2 sin^2 theta. Echo mismatch sin^4(n theta).
    a,b=1,0
    for _ in range(n):a,b=3*a-4*b,4*a+3*b
    assert a*a+b*b==25**n
    return Q(b,5**n)**4
def sampling():
    trials=0
    for T in range(2,161):
        for k in range(T):
            for f in range(T+1):
                # Probabilities in units 1/[T(k+1)].
                bad=f*max(0,k+2-f) if f else 0
                good=(T-f)*max(0,k+1-f)
                assert bad*T<=k*(bad+good)+T*(k+1)
                assert T*(k+1)-bad-good<=T*f
                trials+=1
    # fixed cutoff 1, two bad items among 10: all retained items bad on acceptance
    assert 2*10>1*2+10
    print('sampling inequalities',trials,'cases, fixed-cutoff trap')
def main():
    recurrence();sampling()
    best=Q(1);l=[]
    for n in range(1,129):
        p=rotation(n)
        if p<best:l.append((n,format(float(p),'.6g')));best=p
    assert rotation(2)>rotation(1) and best<Q(1,10**6)
    print('noncommuting echo minima n<=128',l)
    for n in range(1,10):
        def write(i):
            v=0
            for j in range(n):
                v^=(i>>j)&1
                v=(v>>1)|((v&1)<<(n-1))
            return v
        assert len({write(i) for i in range(1<<n)})==1<<n
        assert write(0)==0 and write((1<<n)-1)==(1<<n)-1
    print('private history capacity 1..9 bits')
if __name__=='__main__':main()
