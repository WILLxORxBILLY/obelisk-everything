"""Sequential candidate validation under fresh bounded conditional errors.

From blueprint-quadratic import noise.certified. The call signature
recover(r, ask, rng, p, delta) uses only scalar answers on three public vectors.
"""
from fractions import Fraction
from math import comb
from algebra import acquire, dot
if __package__:
    from .rows import block
else:
    from rows import block

def plan(p,delta):
    """Return attempt cap, validation length per attempt, and reads per test."""
    p,delta=Fraction(str(p)),Fraction(str(delta))
    if not 0<=p<Fraction(1,2) or not 0<delta<1:
        raise ValueError('invalid channel parameters')
    q=p
    R=1
    while q>Fraction(1,32):
        q-=(1-2*p)*comb(R,R//2)*(p*(1-p))**((R+1)//2)
        R+=2
    h=1
    while (1<<h)*delta<8:
        h+=1
    return h,64*h,R

def check(r,frame,ask,rng,tests,reps):
    """Return a verdict and mismatch count. Frame is a candidate only."""
    if len(frame)!=r or any(not 0<f<1<<r for f in frame) or any(
        dot(f,g)!=(i==j) for i,f in enumerate(frame) for j,g in enumerate(frame)):
        raise ValueError('orthonormal frame required')
    misses=0
    for _ in range(tests):
        x,y,z=[rng.randrange(1<<r) for _ in range(3)]
        prediction=sum(dot(f,x)&dot(f,y)&dot(f,z) for f in frame)&1
        ones=0
        for _ in range(reps):
            b=ask(x,y,z)
            if b not in (0,1):
                raise ValueError('response is not binary')
            ones+=b
        misses+=prediction!=int(ones*2>reps)
    return 8*misses<=tests,misses

def recover(r,ask,rng,p,delta,log=None):
    """Recover an unordered frame with joint error/refusal probability <= delta."""
    h,N,R=plan(p,delta)
    if r<1:
        raise ValueError('rank must be positive')
    if r<=3:
        return [1<<i for i in range(r)]
    for _ in range(h):
        try:
            frame=acquire(r,ask,lambda s:rng.randrange(1,(1<<s)-1),
                          block=block(r,p,Fraction(1,4)))
            ok,d=check(r,frame,ask,rng,N,R)
        except ValueError:
            if log is not None:
                log.append('rejected read or candidate')
            continue
        if log is not None:
            log.append({'misses':d,'accepted':ok})
        if ok:
            return frame
    raise ValueError('retry cap reached')
