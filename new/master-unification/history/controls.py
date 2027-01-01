"""Exact controls for MaskSigns.md. Uses only binary integers."""
from itertools import combinations, product
from fractions import Fraction

def dot(a,b):
    return (a&b).bit_count()%2

def span(rows):
    S={0}
    for r in rows:
        S |= {r^s for s in S}
    return S

def spaces(n,k):
    """Enumerate reduced row echelon bases on n bits."""
    for piv in combinations(range(n),k):
        free=[(i,j) for i,p in enumerate(piv) for j in range(p+1,n) if j not in piv]
        for x in range(1<<len(free)):
            rows=[1<<j for j in piv]
            for e,(i,j) in enumerate(free):
                rows[i]|=((x>>e)&1)<<j
            yield rows

def collision(rows,X,Y):
    seen={}
    for x,y in zip(X,Y):
        q=tuple(dot(x,l) for l in rows)
        if seen.setdefault(q,y)!=y:
            return True
    return False

def exclude(h,paid):
    n=2*h+1
    X=list(range(1<<n))
    Y=[(dot(x&((1<<h)-1),x>>h),x>>(2*h)) for x in X]
    # Affine gate offsets only add free affine terms. Every independent
    # operand pair spanning the same plane has the same product modulo
    # affine functions. Dependent operands add no power. A lower-rank
    # panel can be extended to a rank-three (or two) one.
    panels=list(spaces(n+paid,h+1))
    count=0
    for u,v in (spaces(n,2) if paid else [(0,0)]):
        expanded=[x|((dot(x,u)*dot(x,v))<<n) for x in X]
        for rows in panels:
            assert collision(rows,expanded,Y)
            count+=1
    print('h,delta,width,gates,failed panels:',h,1,h+1,paid,count)
    assert count==(216225 if paid else 7)

def masks():
    checks=0
    for t in range(1,4):
        V=range(1<<t)
        for menu in range(1,1<<((1<<t)-1)):
            M=[p for p in V if p and (menu>>(p-1))&1]
            if any(not any(p&(1<<j) for p in M) for j in range(t)):
                continue
            C=span(M)
            h=len(C).bit_length()-1
            W=span([p|(b<<t) for p in M for b in V if b&p==b])
            assert W=={p|(b<<t) for p,b in product(C,V)}
            rad=[u for u in V if all(not dot(p,u) for p in C)]
            assert len(rad)*len(C)==1<<t
            for z in V:
                assert (z in C)==all(not dot(z,u) for u in rad)
            for d in range(t-h+1):
                for Z in combinations(range(1,1<<t),d):
                    if len(span(M+list(Z)))!=1<<(h+d):
                        continue
                    patterns={tuple(dot(z,u) for z in Z) for u in rad}
                    assert len(patterns)==1<<d
                    table=[(dot(p,b),tuple(dot(z,b) for z in Z)) for p,b in product(C,V)]
                    assert len(set(table))==1<<(d+1)
                    assert Fraction(sum(row[0] for row in table),len(table))==Fraction(2**h-1,2**(h+1))
                    checks+=1
    print("covering menus with independent extensions checked:", checks)
if __name__=='__main__':
    masks()
    exclude(1,0)
    exclude(2,1)

def manuscript_controls():
    # S10. Balanced fermionic splitter on two even six-mode cats. Construct
    # the induced action by expanding the exterior product of mode images.
    # All amplitudes in the resulting two-copy state are integers / 16.
    A=[[0]*64 for _ in range(64)]
    for left,right in product((0,63),repeat=2):
        cols=[i for i in range(12) if ((left|(right<<6))>>i)&1]
        state={0:1}
        for i in cols:
            nxt={}
            for mask,c in state.items():
                for j,sign in [(i%6,1 if i<6 else -1),(i%6+6,1)]:
                    if mask>>j&1: continue
                    dst=mask|(1<<j)
                    nxt[dst]=nxt.get(dst,0)+sign*c*(-1)**(mask>>(j+1)).bit_count()
            state=nxt
        for mask,c in state.items():
            v=Fraction(8*c,1<<(len(cols)//2))
            assert v.denominator==1
            A[mask%64][mask//64]+=int(v)
    assert sum(x*x for row in A for x in row)==16**2
    nu=Fraction(sum(sum(x*y for x,y in zip(r,s))**2 for r in A for s in A),16**4)
    assert nu==Fraction(23,128)
    # S6. Four independent one-particle assignments in party order.
    count=0
    for placement in product(range(3),repeat=4):
        if all((placement[i^1]==0)+(placement[i^2]==1)+(placement[i]==2)==1 for i in range(4)):
            count+=1
    ratio=Fraction(count,81)/Fraction(5,9)**3
    assert count==9 and ratio==Fraction(81,125)
    # S2. Canonically ordered rows UU, UV, VU, VV. Evaluate the
    # partial transpose on the specified integer witness directly.
    rows=[[0,1,3,4],[2,5],[6,7],[8]]
    v=[16,0,0,0,12,0,0,0,-25]
    num=0
    for i,a in enumerate((4,3,1,1)):
        col=[r[i] for r in rows if i<len(r)]
        for j,k in product(col,repeat=2):
            num+=a*v[(j//3)*3+k%3]*v[(k//3)*3+j%3]
    ray=Fraction(num,27*sum(x*x for x in v))
    assert ray==Fraction(-148,3075)
    print('S10 cat purity, S6 W ratio, S2 canonical NPT witness:',nu,ratio,ray)

if __name__=='__main__':
    manuscript_controls()
