"""Recover all valid additional parity equations for the two command skeletons.
Also find independent witnesses without either skeleton. No randomness or native chart supplied.
"""
from itertools import product
assert __debug__
def dot(x,y):return (x&y).bit_count()%2

def propose(types,extra):
    n=len(types)
    u=sum(1<<i for i,t in enumerate(types) if t&1)
    v=sum(1<<i for i,t in enumerate(types) if t&2)
    if not u or not v or u==v:return
    # Solve the two necessary closure equations for t and its old-value coefficient.
    i,j=next((a,b) for a in range(n) for b in range(a+1,n) if types[a]!=types[b])
    basis=[]
    for k in range(n):
        if k in (i,j):continue
        basis.append(next(z for p,q in product(range(2),repeat=2)
                          if not dot(z:=(1<<k)|(p<<i)|(q<<j),u) and not dot(z,v)))
    # The remaining hyperplane in this basis leaves the desired dimension.
    h=extra.bit_length()-1
    C=[x^(basis[h] if extra>>k&1 else 0) for k,x in enumerate(basis) if k!=h]
    def area(z):
        return sum(dot(u&z,(1<<k)-1) for k in range(n) if z&v&(1<<k))%2
    # Solve for the binary dual of every coordinate in ambient n-bit words.
    echelon={}
    for x in C:
        p=sum((area(x)^area(y)^area(x^y))<<k for k,y in enumerate(C))
        while p:
            h=p.bit_length()-1
            if h not in echelon:
                echelon[h]=(p,x)
                break
            row,add=echelon[h];p^=row;x^=add
        else:return
    keys=[]
    for i in range(n):
        p=sum((x>>i&1)<<k for k,x in enumerate(C))
        if not p:return
        x=0
        while p:
            row,add=echelon[p.bit_length()-1];p^=row;x^=add
        keys.append(x)
    # g + w corrects the charge. A correction exists iff it respects the relations.
    target=[1^area(d) for d in keys]
    if any(sum(t*(m>>j&1) for j,t in enumerate(target))%2 for m in (u,v)):return
    w=next((p for p in range(1<<n) if all(dot(p,d)==e for d,e in zip(keys,target))),None)
    if w is None:return
    L=[0]
    for x in C:L+=[y^x for y in L]
    if sum((-1)**(area(x)^dot(w,x)) for x in L)!=(-4 if n==7 else 16):return
    return C,w

for skeleton,target in [('1323312',([68,10,81,98],8)),('21231333323',([5,1032,18,35,67,1152,259,1538],27))]:
    n=len(skeleton)
    # Every nonzero parity restriction, in order. The lower proof is independent.
    found=[]
    for extra in range(1,1<<(n-2)):
        proposal=propose(tuple(map(int,skeleton)),extra)
        if proposal:found.append((extra,proposal))
    e=next(h for h,t in found if t==target)
    print('types',skeleton,'valid restrictions',len(found),'selected',e,target)
    # Enumerate an unrelated second family, starting with F,H and varying all tails.
    fresh=next(((1,2)+tail,h,witness) for tail in product([1,2,3],repeat=n-2)
               if all(x!=y for x,y in zip((2,)+tail,tail)) for h in range(1,1<<(n-2))
               if (witness:=propose((1,2)+tail,h)))
    print('independent solution',fresh)


# Independent constructive family. Audit all keys on ranks through 128.
for s in range(2,65,2):
    units=[1<<j for j in range(2*s)]
    m=units[:s];n=units[s:]
    A=sum(m[1:]);L=sum(n); p=m[0]
    forms=[A,L^p]+[x for pair in zip(m,n) for x in pair]+[p]
    duals=[n[0]^n[-1],m[0]^n[-1]]
    for j in range(s):
        duals.append(n[j]^(n[j-1] if j else 0))
        duals.append(m[j]^(m[j+1] if j+1<s else 0)^(n[-1] if j==0 else n[0] if j+1==s else 0))
    duals.append(n[0])
    def read(x):
        t=e=0; g=x&1; a=dot(A,x)
        for j in range(s+1):
            t^=dot(forms[2*j],x)
            e^=t&dot(forms[2*j+1],x)
            if j%2:e^=dot(forms[2*j]^forms[2*j+1],x)
        e^=g&t
        assert t==g
        h=a*g^g
        prefix=0
        for j in range(s):
            prefix^=dot(m[j],x)
            h^=prefix*dot(n[j],x)
            if j%2==0:h^=dot(m[j]^n[j],x)
        assert e==h
        return e
    for d,k in zip(duals,forms):
        assert read(d)==1
        assert all((read(d^y)^1^read(y))==dot(y,k) for y in units)
print('uniform triangular program, all duals checked at ranks 4,8,...,128')
