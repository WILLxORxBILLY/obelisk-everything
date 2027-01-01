"""Two reusable tokens per site. Native compiler and complete transition cover."""
from contact import *
from collections import deque
def act(s,a,c):
    x,l,z=s
    if a<2:z^=c*((x>>2^x>>3)&1)
    if not a%2:l^=((x>>(a+1))&1)<<(a//2)
    return x^(1<<a),l,z
def short(c):
    start=(0,0,0)
    q=deque([start]);words={start:()}
    while q:
        s=q.popleft()
        for i in range(4):
            t=act(s,i,c)
            if t not in words:
                words[t]=words[s]+(i,)
                q.append(t)
    return words
def batch(c):
    paths=short(c)
    assert len(paths)==64<<c
    samples=[(w+(a,),act(s,a,c),mask) for s,w in paths.items() for a in range(4) for mask in range(4)]
    N=len(samples)
    lines=['model Lease { case '+str(N)+' }']
    def put(rhs):
        v='r'+str(len(lines))
        lines.append('read '+v+' = '+rhs);return v
    def add(a,b):return put('other('+a+','+b+')')
    def mul(a,b):return put('change('+a+','+b+')')
    Z=put(arr([0]*N));O=put(arr([1]*N))
    def negate(b):return add(b,O)
    def update(s,y):
        x,l,z=s
        if c:z=add(z,mul(add(x[2],x[3]),add(y[0],y[1])))
        l=[add(v,mul(x[2*i+1],y[2*i])) for i,v in enumerate(l)]
        return [add(a,b) for a,b in zip(x,y)],l,z
    k=max(len(w) for w,_,_ in samples)
    state=([Z]*4,[Z]*2,Z)
    tape=[]
    for i in range(k):
        y=[put(arr(int(i<len(w) and w[i]==a) for w,_,_ in samples)) for a in range(4)]
        tape.append(y)
        state=update(state,y)
    x,l,z=state
    # Two declared type differences for the conditional test only.
    d=[put(arr(mask>>i&1 for _,_,mask in samples)) for i in range(2)]
    calibrated=add(z,add(mul(l[0],d[0]),mul(l[1],d[1])))
    equal=mul(mul(negate(x[0]),negate(x[1])),mul(negate(x[2]),negate(x[3])))
    robust=mul(equal,mul(negate(l[0]),negate(l[1])))
    fields=x+l+([z] if c else [])+[robust,mul(robust,z),equal,mul(equal,calibrated)]
    for y in reversed(tape):state=update(state,y)
    a,b,d=state
    fields+=a+b+([d] if c else [])
    checks=[];expected={}
    for i,v in enumerate(fields):
        def get(s,mask):
            x,l,z=s
            return ([(x>>j)&1 for j in range(4)]+[l&1,l>>1]+([z] if c else [])+
                [int(x==l==0),z if x==l==0 else 0,int(x==0),(z^((l&mask).bit_count()&1)) if x==0 else 0]+[0]*(6+c))[i]
        want=[get(s,m) for _,s,m in samples]
        label='o'+str(i)
        lines.append('read '+label+' = '+v)
        expected[label]=want
        checks.append(add(v,put(arr(want))))
    bad=Z
    for t in checks:bad=add(bad,add(t,mul(t,bad)))
    raw=('\n'.join(lines)+f'\nprove force({Z},0,{bad},0)\n').encode()
    return raw,expected,dict(states=len(paths),transitions=len(paths)*4,rows=N,depth=k,
         diam=k-1,assignments=len(lines)-1,paid=raw.count(b'change('),other=raw.count(b'other('),sha256=sha(raw),bytes=len(raw))

