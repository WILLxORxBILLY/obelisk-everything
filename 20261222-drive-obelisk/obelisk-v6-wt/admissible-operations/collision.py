from itertools import product

def fails(D,f):
    return next(((q,x,y,f(q,f(x,y)),f(f(q,x),f(q,y)))
                 for q,x,y in product(D,repeat=3)
                 if f(q,f(x,y)) != f(f(q,x),f(q,y))),None)

def report(D,B,rules):
    for name,f in rules.items():
        assert all(f(q,x) in D and (f(q,x)!=x)==B(q,x) for q,x in product(D,repeat=2))
        invol = all(f(q,f(q,x))==x for q,x in product(D,repeat=2))
        absorb = any(f(q,x)==q and q!=x for q,x in product(D,repeat=2))
        fresh = any(not B(q,a) and not B(x,a) and B(f(q,x),a) for q,x,a in product(D,repeat=3))
        failure = fails(D,f)
        print(name, 'involution', invol, 'absorbs', absorb, 'new witness', fresh, 'first failure', failure)
        if len(D)==15:
            assert (failure is None)==(not absorb and not fresh)
        assert (failure is None)==(name in ('reflection','turn'))

S=range(1,8)
def reflect(q,x): return (2*q-x-1)%7+1
def triple(q,x): return x if q==x else q^x
report(S,lambda q,x:q!=x,dict(reflection=reflect,triple=triple))
D=range(1,16)
def B(q,x): return bin(((q>>1 & x)^(x>>1 & q))&5).count('1')%2==1
def turn(q,x): return q^x if B(q,x) else x
def overwrite(q,x): return q if B(q,x) else x
def twist(q,x):
    if q!=1: return turn(q,x)
    return {2:6,6:2,3:7,7:3}.get(x,turn(q,x))
report(D,B,dict(turn=turn,overwrite=overwrite,twist=twist))
# Verify the separating witness argument for every positive ordered pair.
count=0
for q,x in product(D,repeat=2):
    if not B(q,x): continue
    y=next(t for t in D if t!=q and not B(q,t) and B(x,t))
    assert B(q,x^y) and y not in {q,q^x^y}
    count+=1
print(count,'positive ordered pairs checked')
