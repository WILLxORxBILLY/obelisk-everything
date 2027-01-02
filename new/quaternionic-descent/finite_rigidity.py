"""Finite extra histories identifying both uncalibrated buttons at minimum active dimension."""
from itertools import combinations
from bank import V,axes,B,eta
from ground_trial import plan,pull,push,labels
from finite_cut import base,challenge,questions,bit,ask
assert __debug__
units=axes+[x<<8 for x in axes]
order={'a':4,'c':24}
def step(z,l):
    s,x=z
    if l=='c':s^=1
    if not s:
        for a in ([1] if l=='a' else plan['period']):
            if B(a,x%256):x^=a+256*eta(a,x%256)
    return s,x
def addr(z):
    s,x=z
    return (x%256)<<(8*s)
def image(x,l):
    return addr(step((0,x) if x<256 else (1,x//256),l))
def compact(w):
    stack=[]
    for a in w:
        if stack and stack[-1][0]==a:
            _,k=stack.pop()
            if k+1<order[a]:stack.append((a,k+1))
        else:stack.append((a,1))
    return ''.join(a*k for a,k in stack)
def inv(w):
    return compact(''.join(a*(order[a]-1) for a in reversed(w)))
def lin(M,x):
    y=0
    while x:
        a=x&-x
        y^=M[a.bit_length()-1]
        x^=a
    return y
maps={l:[image(x,l) for x in units] for l in order}
def displacement(w):
    # Left translations of A and C are unknown, 16 bits each.
    d=[0]*32
    for l in w:
        d=[lin(maps[l],x)^(units[j%16] if j//16=='ac'.index(l) else 0)
           for j,x in enumerate(d)]
    return [sum(((x>>j)&1)<<i for i,x in enumerate(d)) for j in range(16)]
def add(d,x):
    while x and x.bit_length() in d:x^=d[x.bit_length()]
    if x:d[x.bit_length()]=x

# Use the initial 16 places on the uninterrupted c cycle.
E=[compact('c'*i+'aa'+'c'*(24-i)) for i in range(16)]
def grade(i):
    x=(0,1)
    for _ in range((-i)%24):x=step(x,'c')
    return addr(x)
es=[grade(i) for i in range(16)]
coeff={0:0}
for i,e in enumerate(es):
    coeff.update({x^e:m+(1<<i) for x,m in coeff.items()})
assert len(coeff)==65536
def H(x):return compact(''.join(w for i,w in enumerate(E) if coeff[x]>>i&1))
def extra():
    # Short relations between positive turns. The choice here is fixed.
    def turn(z):
        s,x=z
        w=plan['turns'][f'{s}/{x%256}']
        return w if x<256 else w*3
    for s,x,l in [(1,1,'a'),(0,167,'a'),(1,167,'a'),(1,35,'a'),(1,221,'c'),(0,71,'a')]:
        j,y=step((s,x),l)
        yield compact(inv(l)+turn((s,x))+l+turn((j,y^256)))
def loops():
    yield ''
    for l,n in order.items():yield l*n
    for w in E:yield w*2
    for u,v in combinations(E,2):yield (u+v)*2
    for i,w in enumerate(E):
        for l in order:
            yield inv(l)+w+l+H(lin(maps[l],es[i]))
    yield from extra()
def zero_ticket(w,i):
    r=challenge(0,i)
    return dict(r,prefix=w+base)
def test():
    for l in order:
        for z in labels:assert step(z,l)==push['ac'.index(l)][z]
        for s in [0,1]:
            for x in V:assert lin(maps[l],x<<(8*s))==addr(step((s,x),l))
    for e,w in zip(es,E):
        for z in questions:assert ask(z,w)==(z[0],z[1]+256*bit(e,z))
    words=list(loops())
    for w in words:
        for z in questions:assert ask(z,w)==z
    d={}
    ranks=[]
    for w in extra():
        for x in displacement(w):add(d,x)
        ranks.append(len(d))
    gauges={}
    for u in units:
        v=(u^lin(maps['a'],u))+65536*(u^lin(maps['c'],u))
        assert all((x&v).bit_count()%2==0 for x in d.values())
        add(gauges,v)
    assert len(d)==len(gauges)==16
    print('basis',es)
    print('zero loop tests',len(words),'distinct',len(set(words)),'max including base',max(map(len,words))+len(base))
    print('six word lengths',list(map(len,extra())),'ranks',ranks,'gauge dimension',len(gauges))
if __name__=='__main__':test()
