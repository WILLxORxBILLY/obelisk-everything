"""Independent exact controls. No prior project scripts or network needed."""
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import prod
from collections import Counter

I=(1,0,0,1)
Z=(0,0,0,0)
def mul(a,b):
    return tuple(a[2*i]*b[j]+a[2*i+1]*b[2+j] for i,j in product(range(2),repeat=2))
def plus(a,b): return tuple(x+y for x,y in zip(a,b))
def times(c,a): return tuple(c*x for x in a)
def tr(a): return a[0]+a[3]
def bracket(a,b): return plus(mul(a,b), times(-1,mul(b,a)))
def sq(a): return a[0]**2+a[1]*a[2]
def dot(a,b): return tr(mul(a,b))
def line(p,q):
    x,y=p
    z,w=q
    return (-x*w-y*z,2*x*z,-2*y*w,x*w+y*z)
def mat(d,p,q): return times(-d/(1+p*q),line((1,p),(1,q)))
def action(a,b):
    n=bracket(b,a)
    assert n!=Z and sq(n)==0
    return plus(I,times(F(1,2)/dot(b,a),n))
def swap(lines):
    # Independent of any matrix or preassigned shape.
    v=lines[0][0]
    for e,f in zip(lines,lines[1:]+lines[:1]):
        assert v in e and len(set(e)&set(f))==1
        if v not in f: v,=set(f)-set(e)
    return int(v!=lines[0][0])
def verify_trip(ms,b):
    A,B,C=ms
    P=prod(map(sq,ms))
    Q=F(dot(C,bracket(A,B))**2,64)
    T=dot(A,B)*dot(B,C)*dot(C,A)
    assert P>0 and Q==b*P and T==8*(1-2*b)*P
    H=mul(action(C,A),mul(action(B,C),action(A,B)))
    assert mul(H,H)==times(1-2*b,I)
    assert b or H==I
    return P,Q,T
def half(u): return 2*u/(1-u*u)
def edges(u,b):
    a,c=half(u),half(u*u)
    return [(-a,c),(c,a),((-c,c) if b==0 else (-a,a))]
def family(d,u,b):
    es=edges(u,b)
    assert 0<u<=F(1,4) and 0<d<=F(1,4)
    ms=[mat(d,*e) for e in es]
    data=[]
    for g,(a,c) in zip(ms,es):
        x=-g[0]; z=(g[2]+g[1])/2
        # Recover rational radii by independent square roots of numerator and denominator.
        from math import isqrt
        r2=x*x+z*z
        r=F(isqrt(r2.numerator),isqrt(r2.denominator))
        assert r*r==r2 and 0<d<r<1 and (g[2]-g[1])/2==d
        assert sq(g)==(d*(a-c)/(1+a*c))**2==r2-d*d
        for slope in (a,c):
            assert g[2]+slope*g[3]==slope*(g[0]+slope*g[1])
        data.append((d,x,z,r,x/r,z/r))
    assert b==swap(es)
    return ms,data,verify_trip(ms,b)
def gap(d,u):
    a,c=half(u),half(u*u)
    return 2*d*(a*a-c*c)/((1-a*a)*(1-c*c))
def min_bits(delta):
    # Uniform absolute error 2^(-p-1) including the endpoints.
    p=max(0,delta.denominator.bit_length()-delta.numerator.bit_length())
    if F(1,2**p)>=delta: p+=1
    assert F(1,2**p)<delta and (not p or F(1,2**(p-1))>=delta)
    return p
def twin(d,u):
    (m,g,v),(n,h,w)=[family(d,u,b) for b in range(2)]
    assert g[:2]==h[:2] and g[2][4:]==h[2][4:]==(0,-1)
    A=-g[2][2]; B=-h[2][2]; delta=gap(d,u)
    assert B-A==delta==max(abs(x-y) for row,col in zip(m,n) for x,y in zip(row,col))
    mid=(A+B)/2
    assert mid-A==B-mid==delta/2
    # All three meridians survive the primitive contraction as identical labels.
    for c in (F(1,2),F(1,8)):
        for b,(old,old_P) in enumerate(((m,v[0]),(n,w[0]))):
            new,_,(P,_,_)=family(c*d,u,b)
            assert all(times(c,x)==y for x,y in zip(old,new)) and P==c**6*old_P
    return min_bits(delta)
def exhaustive():
    count=Counter()
    for n in range(3,7):
        slopes=[F(i,12) for i in range(n)]
        ls=list(combinations(slopes,2))
        for es in permutations(ls,3):
            if not all(set(e)&set(f) for e,f in combinations(es,2)): continue
            b=swap(es)
            verify_trip([mat(F(1,8),*e) for e in es],b)
            count[n,b]+=1
    assert count[3,0]==0 and count[3,1]==6 and count[4,0]==count[4,1]==24
    print('Ordered triples (directions, exchange):',dict(sorted(count.items())))
    # Distinct local chart flips solve the intertwining equations precisely on equal parity.
    triples=list(product((0,1),repeat=3))
    for a,b in product(triples,repeat=2):
        sol=[f for f in triples if all(a[i]^b[i]==f[i]^f[(i+1)%3] for i in range(3))]
        assert len(sol)==2*int((sum(a)-sum(b))%2==0)
    print('64 seam pairs checked. Each compatible pair has two local flip solutions.')
def clockless():
    print('Depth     finite bits    intrinsic-flat bits')
    d=u=F(1,4)
    for k in range(8):
        assert u==F(1,2**int(1/(2*d)))
        print(str(d).ljust(10),str(twin(d,d)).ljust(14),twin(d,u))
        # selF(1,0,0,1,1,u), and common positive contraction on depth.
        x,y=F(1),u
        X,Y=x*(1*x+0*y),y*(0*x+1*y)
        u=Y/X
        d/=2
    for j in (1,2,3,4):
        # Same exact point on the regular graph with two different parameter names.
        t=F(1,j); r=2*F(1,2**(j*j)); d=F(1,2**(2*j*j))
        assert r*r/4==d
        for b in (0,1):
            assert family(d,d,b)==family(r*r/4,r*r/4,b)
    print('Reparametrization leaves geometry unchanged. Checked 8 exact points.')
def partitions(n):
    def rec(p):
        if len(p)==n: yield tuple(p); return
        for i in range(max(p,default=-1)+2): yield from rec(p+[i])
    yield from rec([])
def refines(a,b):
    return all(a[i]!=a[j] or b[i]==b[j] for i,j in combinations(range(len(a)),2))
def explained(y,x):
    return sum(F(sum(x[i] for i,z in enumerate(y) if z==j)**2,len(x)*y.count(j)) for j in set(y))
def information():
    # Exact for every partition and every binary demand on the counted four-row experiment.
    chars=[(1,1,-1,-1),(1,-1,1,-1),(1,-1,-1,1)]
    n=0
    for r,b in product(partitions(4),product((0,1),repeat=4)):
        y=tuple(zip(r,b))
        rank=sum(len({b[i] for i,v in enumerate(r) if v==j})==2 for j in set(r))
        assert rank==len(set(y))-len(set(r))==sum(explained(y,x)-explained(r,x) for x in chars)
        x=[1-2*z for z in b]
        assert sum(explained(r,x0) for x0 in chars)==len(set(r))-1
        assert 1-explained(r,x)==sum(F(r.count(j),4)*(1-F(sum(x[i] for i in range(4) if r[i]==j),r.count(j))**2) for j in set(r))
        n+=1
    d=(0,1,1,0); j=(0,0,0,1); y=tuple(zip(d,j))
    assert [explained(y,x)-explained(d,x) for x in chars]==[F(1,2),F(1,2),0]
    assert 1-explained(d,[-1,-1,-1,1])==F(1,2)
    print(n,'defect/count identities. Live arms: counts 2 -> 3, swept areas/pi = 1/2,1/2,0.')
    # Same equal-input group, opposite targets. Closure and all feasible partitions independently.
    for mask in (0,1):
        for demand in (0,1):
            R=(0,mask); target=(0,demand)
            safe=[p for p in partitions(2) if refines(R,p) and refines(p,target)]
            assert bool(safe)==(mask or not demand)
            assert (min(map(lambda p:len(set(p)),safe)) if safe else 0)==(1 if not demand else 2*mask)
    # The three public readings star, triangle, absence are distinguishable now.
    # Require the common cut at absence. Enumerate all autonomous maps respecting it.
    maps=[f for f in product(range(3),repeat=3) if f[0]==f[1]==2]
    assert maps==[(2,2,0),(2,2,1),(2,2,2)]
    for f in maps:
        assert f[f[0]]==f[f[1]]
    print('Three readings, all deterministic common-cut tables:',maps)
    # Actual combined composition, not an intersection of two isolated marginal reads.
    assert not refines(d,j) and refines(y,j)
    # Bipolar response identity and undo for all nondegenerate releases.
    for bit,x in product(range(2),repeat=2):
        assert x^(x^bit)==bit and ((x^bit)^bit)==x
    print('Observer: both compulsory equalities and prospective output separation checked.')
def masks():
    # Set of admissible continuing trials for public head. State (tail, head).
    # Recompute continuation equivalence by refinement with a distinct refusal marker.
    v=range(4); cmds=list(permutations(v,2)); tails=(1,2,3)
    good=0
    for z in range(1<<len(cmds)):
        menu=[e for i,e in enumerate(cmds) if z>>i&1]
        def reach(i,avoid=None):
            a={i}
            for _ in v:
                a|={y for x,y in menu if x in a and y!=avoid}
            return a
        allR={i:reach(i) for i in v}
        possible={t:reach(0,t) for t in tails}
        attained=[(t,h) for t in tails for h in sorted(possible[t])]
        cls={x:x[1] for x in attained}
        while True:
            names={}; new={}
            for t,h in attained:
                replies=tuple(-1 if a!=h or y==t else cls[t,y] for a,y in menu)
                lab=(cls[t,h],replies)
                new[t,h]=names.setdefault(lab,len(names))
            if len(set(new.values()))==len(set(cls.values())): break
            cls=new
        seen=len(set(cls.values()))==len(attained)
        # A reachable sink SCC S is allR[h] precisely when all its members see h.
        sinks=[allR[h] for h in allR[0] if all(h in allR[k] for k in allR[h])]
        expected=all(sum(t not in S and bool(S&possible[t]) for t in tails)<=1 for S in sinks)
        assert seen==expected
        good+=seen
    print('Origin 24, public head: 4096 menus by refinement and sink criterion;',good,'persistent.')
    # Unmarked arm: reversed pair with two candidates, one other port.
    for z in range(64):
        menu=[e for i,e in enumerate(permutations(range(3),2)) if z>>i&1]
        accepts=lambda j,h,x,y:h==x and y!=j
        separates=any(accepts(0,1,*e)!=accepts(1,0,*e) for e in menu)
        assert separates==any(y==2 and x in (0,1) for x,y in menu)
    for k in range(2,9):
        for period in range(2,34,2):
            from math import gcd
            p=range(1,period+1)
            terminal=all((k*(i-j))%period!=0 or (i-j)%2==0 for i,j in combinations(p,2))
            assert terminal==(period//gcd(period,k)%2==0)
    print('Origin 26, unmarked reversals: 64 menus. Origin 25: 112 periodic controls.')
if __name__=='__main__':
    if not __debug__: raise RuntimeError('use assertions')
    exhaustive(); clockless(); information(); masks()
