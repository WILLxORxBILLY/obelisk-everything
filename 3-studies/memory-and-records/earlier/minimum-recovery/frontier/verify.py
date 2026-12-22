"""Exhaustive local checks for the examples. Only integer arithmetic is used."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
import kernel
import second

if not __debug__:
    raise RuntimeError("Run with assertions on.")
w = kernel.weight

def inspect(name, rows):
    n=len(rows)
    assert len(set(rows))==n and rows[0]==0 and rows.count(0)==1
    assert all((r>>i)&1==0 for i,r in enumerate(rows))
    mass, widths=Counter(), Counter()
    success=total=boundary=0
    active=set(rows)
    for a,b in combinations(range(n),2):
        d=rows[a]^rows[b]
        assert w(d)*2==n and (rows[a]>>b)&1==(rows[b]>>a)&1
        t=[n-2*w(d^r) for r in rows]
        assert sum(t)==n and sum(x*x for x in t)==n*n
        s=[i for i,x in enumerate(t) if x]
        v=Fraction(sum(map(abs,t)),n)
        assert (v<2)==(len(s)<4)==(d in active)
        assert v>=Fraction(5,2) or v in (1,2,Fraction(7,3))
        assert (v==2)==(len(s)==4)
        vals=sorted(abs(t[i]) for i in s)
        if v==2:
            assert len(s)==4 and vals==[n//2]*4
            assert sum(t[i]<0 for i in s)==1
            # Each oriented answer dissents on one disjoint quarter.
            all_bits=(1<<n)-1
            wrong=[(d^rows[i])^(all_bits if t[i]<0 else 0) for i in s]
            assert all(w(x)*4==n for x in wrong)
            assert all(x&y==0 for x,y in combinations(wrong,2))
            p,q,r=[rows[i] for i in s if t[i]>0]
            assert ((p&q)|(p&r)|(q&r))==d
            boundary+=1
        if v==Fraction(7,3):
            assert n%144==0 and vals==[n//3]*5+[2*n//3]
        if v==Fraction(5,2):
            assert n%64==0 and vals in ([n//4]*7+[3*n//4],[n//4]*4+[n//2]*3)
        if (rows[a]>>b)&1:
            total+=1
            success+=int(d in active)
            mass[str(v)]+=1
            widths[len(s)]+=1
    print(name, n,'profiles;',n*(n-1)//2,'pairs;', boundary,'at 2;',success,'of',total,'positive pairs represented')
    print('  positive edges by L:',dict(sorted(mass.items())),'and by support:',dict(sorted(widths.items())))
    if name=='Twisted':
        a,b=4,39
        raw=[n-2*w(rows[a]^rows[b]^r) for r in rows]
        assert [(i,bias) for i,bias in enumerate(raw) if bias]==[(1,-32),(2,32),(33,32),(34,32)]
        print('  4 XOR 39 signed basis:', [(i,raw[i]) for i in range(n) if raw[i]])

def check_switching(rows):
    n=len(rows)
    # Deliberately change row and column signs. Their triangle records agree.
    mask=sum((i%3==0)<<i for i in range(n))
    full=(1<<n)-1
    def switch(table,mask):
        return [v^mask^(full if mask>>i&1 else 0) for i,v in enumerate(table)]
    other=switch(rows,mask)
    counts=[]
    for r in range(n):
        based=switch(rows,rows[r])
        assert based==switch(other,other[r]) and based[r]==0
        idx=set(based)
        count=0
        for v in based:
            if all(v^x in idx for x in based):
                count+=1
        counts.append(count)
    assert len(set(counts))==1
    print('  complete partners at each reference (including itself):',counts[0])

def construct(points,cmp):
    return [sum(cmp(i,j)<<t for t,j in enumerate(points)) for i in points]

if __name__=='__main__':
    for name,labels,rule in [
       ('Cell',range(4),kernel.baseline['symplectic']),
       ('Two planes',range(16),kernel.baseline['symplectic']),
       ('Latin',tuple(kernel.product(range(6),repeat=2)),kernel.baseline['latin']),
       ('Twisted',kernel.points,kernel.baseline['twisted']),
       ('Switched',kernel.points,kernel.switched(1))]:
        rows=construct(labels,rule)
        inspect(name,rows)
        check_switching(rows)
    # Recompute sign spectra on every unordered pair of all lifted tables.
    def checked(rows,labels,x,y,**kwargs):
        inspect('Lift '+str((x,y,kwargs)),rows)
    second.verify(0,checked)
    second.verify(2,checked)
    second.third_64(checked)
    second.third_256(checked)
