"""Two places of five things, each two other, and one link c.  c is other to m1 things of place 1 and m2 of place 2.
i1, i2: all five together.  Do the i's agree for good (is i1+i2 silent to all)?  Is each place complete, is the world complete, and is there a thing with three sides in the world?"""
import itertools
n=11
for m1,m2 in ((1,1),(1,2),(2,1),(2,2),(3,1)):
    A=[0]*n
    def o(a,b): A[a]|=1<<b; A[b]|=1<<a
    for p in (0,5):
        for a in range(p,p+5):
            for b in range(p,a): o(a,b)
    for a in range(m1): o(10,a)
    for a in range(m2): o(10,5+a)
    def row(s):
        r=0
        for i in range(n):
            if s>>i&1: r^=A[i]
        return r
    B=lambda a,b:bin(row(a)&b).count('1')&1; i1,i2=31,31<<5; rep={}
    for s in range(1<<n): rep.setdefault(row(s),s)
    made={A[i] for i in range(n)}; rs={A[i]:1<<i for i in range(n)}; new=list(made)
    while new:
        x=new.pop()
        for y in list(made):
            if B(rs[x],rs[y]) and x^y not in made: made.add(x^y); rs[x^y]=rs[x]^rs[y]; new.append(x^y)
    k=(len(rep).bit_length()-1)//2
    L=list(rs.values()); z=None
    for c in L:
        W=[b for b in L if B(c,b)][:60]
        for a,b in itertools.combinations(W,2):
            if B(a,b)==0 and any(B(a,d)==0 and B(b,d)==0 and row(d) not in (row(a),row(b)) for d in W): z=1; break
        if z: break
    print('link other to %d and %d: i1 moves %s, i2 moves %s, they agree for good: %-3s | world: cells %d, made %d of %d questions: %s, three sides: %s'%(m1,m2,bool(B(1<<10,i1)),bool(B(1<<10,i2)),'yes' if row(i1^i2)==0 else 'no',k,len(made),len(rep)-1,'complete' if len(made)==len(rep)-1 else 'not complete','yes' if z else 'no'))
