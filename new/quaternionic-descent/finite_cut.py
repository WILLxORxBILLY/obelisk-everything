"""A finite two-button dimension test from the native signed pullbacks."""
from functools import cache
from collections import Counter
from fractions import Fraction
from math import ceil,log,sqrt
from random import SystemRandom
from bank import V,B,q
from ground_trial import plan,pull,push,verdict
assert __debug__
base='ccccccacacccccccccc'
N=65536
questions=[(s,x) for s in [0,1] for x in V if x and not q(x)]
assert len(questions)==270
def ask(z,w):
    for l in reversed(w):z=pull[z]['ac'.index(l)]
    return z
def bit(t,z):
    s,x=z
    return B((t>>(8*s))&255,x%256)

# Turn each aa insertion into its initial polar sign, including the
# already executed prefix. Use single-slot probe comparisons to decode.
def column(i):
    p=base[:i]
    def fire(z):
        y=z
        for l in p:y=push['ac'.index(l)][y]
        s,x=ask(y,p+'aa')
        assert (s,x%256)==z
        return x//256
    sig={z:fire(z) for z in questions}
    parts=[]
    for s in [0,1]:
        xs=[x for j,x in questions if j==s]
        t,=[t for t in V if all(B(t,x)==sig[s,x] for x in xs)]
        parts.append(t)
    return parts[0]+256*parts[1]

cols=[column(i) for i in range(len(base)+1)]
@cache
def book():
    # The 17 c and two fixed a stay in place. Insert exactly ten pairs.
    d={0:0}
    for i,x in enumerate(cols):
        for t,u in list(d.items()):
            v=t^x^N
            if v not in d or 1+u.bit_count()<d[v].bit_count():d[v]=u|(1<<i)
    assert len(d)==2*N
    out=[]
    for t in range(N):
        u=d[t]
        r=u.bit_count()
        assert r%2==0 and r<=10
        w='a'*(20-2*r)+''.join('aa'*((u>>i)&1)+a for i,a in enumerate([*base,'']))
        out.append(w)
    return out

def query(z):
    s,x=z
    y=z
    for l in base:y=push['ac'.index(l)][y]
    j,r,m,b=next((j,r,m,b) for j,row in enumerate(plan['alice'])
                 for r,(h,g,m,b) in enumerate(row['table']) if (h,g)==z)
    h,g=y
    w=min((plan['terminal'][f'{h}/{g%256+256*f}'] for f in (0,1)),key=len)
    k,a=ask((0,6),base+w)
    assert (k,a%256)==z
    return dict(alice=j,word=w,mask=m,flip=b^(a//256))

def challenge(t,i):
    z=questions[i]
    r=query(z)
    r['flip']^=bit(t,z)
    return dict(r,prefix=book()[t])

def draw(send_prefix):
    # Call with a trusted function that issues the given 39 letters and
    # returns only when the cut is secured. The returned ticket is private.
    words=book()
    rng=SystemRandom()
    t=rng.randrange(N)
    send_prefix(words[t])
    return challenge(t,rng.randrange(len(questions)))

def test():
    words=book()
    assert len(set(words))==N and all(len(w)==39 and w.count('a')==22 for w in words)
    print('initial sign columns',cols)
    # Verify complete signed action of every prefix simultaneously on a
    # basis of sixteen questions. Check all other questions on each
    # insertion through column(), then the decoder on all questions.
    from calibration import pairs
    for s in range(2):
        for x in sum((list(p) for p in pairs),[]):
            z=(s,x)
            y=z
            for l in base:y=push['ac'.index(l)][y]
            for t,w in enumerate(words):
                assert ask(y,w)==(s,x+256*bit(t,z))
    for i,z in enumerate(questions):
        for t in [0,1,255,256,65535,(i*71)%N]:
            r=challenge(t,i)
            s,x=ask((0,6),r['prefix']+r['word'])
            assert (s,x%256)==z
            row=plan['alice'][r['alice']]['table']
            m,b=next((m,b) for h,g,m,b in row if (h,g)==z)
            assert r['mask']==m and r['flip']==b^(x//256)
            assert verdict(r,0,r['flip']) and not verdict(r,0,r['flip']^1)
    lens=[len(query(z)['word']) for z in questions]
    a=[sum(B(t,x) for s,x in questions if not s) for t in V]
    assert Counter(a)=={0:1,64:135,72:120}
    dist=Counter(a[t%256]+a[t//256] for t in range(N))
    assert min(set(dist)-{0})==64
    assert max(lens)==42
    print('65536 different 39-call prefixes, 22 a and 17 c, suffix max',max(lens))
    print('distance from zero',sorted(dist.items()))
    for k in [128,255]:
        u=1-Fraction(128,270)*(1-Fraction(k*k,N))
        p=(1+sqrt(u))/2
        n=ceil(log(.05)/log(p))
        # Enclose the radical and check both sides using integers.
        m=10**12
        h=int(sqrt(u)*m)
        assert h*h<=u*m*m<(h+1)**2
        assert 20*(h+m+1)**n < (2*m)**n
        assert 20*(h+m)**(n-1) >= (2*m)**(n-1)
        print('capacity',k,'success at most',(h+m+1)/(2*m),'all-pass at 5 percent',n)
if __name__=='__main__':test()
