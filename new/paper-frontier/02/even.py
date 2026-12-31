"""Pure actions and complete futures on even charge-plane registers."""
from itertools import product
from functools import cache
assert __debug__

def move(x,i):
    a,b=x[i:i+2]
    return x[:i]+((2*a-b)%3,a)+x[i+2:]

def pure(x,i):
    y=x
    for _ in range(4):
        y=move(y,i)
    assert y==move(x,i)
    return y

def orbit(x,step):
    seen={x}
    todo=[x]
    for v in todo:
        for i in range(len(v)-1):
            z=step(v,i)
            if z not in seen:
                todo.append(z)
                seen.add(z)
    return seen

def cotest(x,i):
    a,b=x[i:i+2]
    return x[:i]+((2*a+b)%3,(-a)%3)+x[i+2:]

for k in (2,4,6,8):
    n=3**(k-1)
    F=orbit((1,)+(0,)*(k-1),cotest)
    assert len(F)==n
    assert all(sum(u)%3==1 for u in F)
    for t in (0,1,2):
        pop={x for x in product(range(3),repeat=k)
             if (sum(x[::2])-sum(x[1::2]))%3==t and len(set(x))>1}
        if not pop:continue
        assert orbit(min(pop),pure)==pop
        # Evaluate a determining family of head tests using all coordinates
        # and all differences of pairs of coordinate entries.
        tests=[u for u in F if sum(bool(i) for i in u)<=2]
        if t:tests=list(F) if k<=4 else [
            tuple(((j==i)+d*(-1)**j)%3 for j in range(k))
            for i in range(k-1) for d in (0,1)]
        assert set(tests)<=F
        def key(x):
            return tuple(sum(a*b for a,b in zip(x,u))%3==0 for u in tests)
        classes={key(x) for x in pop}
        assert len(classes)==(len(pop) if t else len(pop)//2)
        if not t:
            assert all(key(x)==key(tuple(-a%3 for a in x)) for x in pop)
        print('slots, sum, pure orbit, futures at anchor 0',k,t,len(pop),len(classes))

# Direct minimax oracle for the nonconstant four-slot zero-sum slice.
pop=[x for x in product(range(3),repeat=4)if (x[0]-x[1]+x[2]-x[3])%3==0 and len(set(x))>1]
bits=set()
for u in orbit((1,0,0,0),cotest):
    for a in range(2):
        bits.add(sum(1<<i for i,x in enumerate(pop)if sum(v*w for v,w in zip(u,x))%3==a))
@cache
def succeeds(s,h):
    if s.bit_count()<=1:return True
    if s.bit_count()>2**h:return False
    for mask in sorted(bits):
        a=s&mask
        if a and s^a and succeeds(s^a,h-1) and succeeds(a,h-1):return True
    return False
for h in [5,6]:
    win=succeeds((1<<len(pop))-1,h)
    assert win==(h==6)
    print('adaptive depth',h,'succeeds',win)
