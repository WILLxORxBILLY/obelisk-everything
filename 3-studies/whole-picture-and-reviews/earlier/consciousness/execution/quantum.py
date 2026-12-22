"""Compare conjugation including signs using i^p X^x Z^z on three qubits.
The empty list of corrections is allowed. No floating-point arithmetic."""
from verify import I,A,B,C,D,d,e,j,wt,test,turn,run,name,R
assert __debug__
# A=XII, B=ZII, C=YZI, D=YXI, d=IIX, e=IIZ
basis=((1,0),(0,1),(1,3),(3,1),(4,0),(0,4))
def P(q):
    x=z=0
    for i,(a,b) in zip(I,basis):
        if q&i:x^=a;z^=b
    return wt(x&z)%4,x,z
def mul(a,b):
    p,x,z=a
    r,y,w=b
    return (p+r+2*wt(z&y))%4,x^y,z^w
def conj(q,r):
    a=P(q)
    ar=mul(a,r)
    if ar==mul(r,a):return r
    return ((ar[0]+1)%4,ar[1],ar[2])
def apply(word,r):
    for q in word:r=conj(q,r)
    return r
def neg(r):
    return ((r[0]+2)%4,r[1],r[2])
step=(A,B,d,A^d,B,e,A^d,C)
word=step*3
assert P(j)==(0,0,2)
for x in R:
    assert mul(P(x),P(x))==P(0)
    for y in R:
        assert test(x,y)==int(mul(P(x),P(y))!=mul(P(y),P(x)))
        assert conj(x,P(y)) in (P(turn(x,y)),neg(P(turn(x,y))))
    assert run(word,x)==turn(j,x)
print("One 8-step block three times", *map(name,step))
print("All 4096 commutations and signed single turns verified.")
print("Negative relative signs on generators:",[name(x) for x in I if apply(word,P(x))!=conj(j,P(x))])
def works(w):
    return all(apply(w,P(x))==conj(j,P(x)) for x in R)
corrections=[q for q in R if not q&D and works(word+tuple(i for i in I if i&q for _ in range(2)))]
assert len(corrections)==1
print("Append conjugation by Pauli",name(corrections[0]),"for exact action on all 64.")
# Changing a rotation's sign is equivalent, up to scalar, to using it three times.
from itertools import combinations
for k in range(7):
    hit=False
    for positions in combinations(range(24),k):
        candidate=tuple(q for i,q in enumerate(word) for _ in range(3 if i in positions else 1))
        if all(apply(candidate,P(x))==conj(j,P(x)) for x in I):
            assert works(candidate)
            print("With inverse rotations allowed, reverse steps",[i+1 for i in positions],
                  "to realize the same signed conjugation in 24 turns.")
            hit=True
            break
    if hit:break
assert hit
# The selected block exchanges the roles of B and C. No corrected signs needed.
clean=(A,C,d,A^d,C,e,A^d,B)*3
assert works(clean)
print("Selected block",*map(name,clean[:8]),"three times: identical signed action on every Pauli, all forward rotations.")
