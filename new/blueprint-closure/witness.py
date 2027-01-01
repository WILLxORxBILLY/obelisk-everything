"""Joint contact checks. Driven by actual Origin program outputs, including a pending cut."""
from contact import *

def bind(n,stop=False):
    raw=(H/'fixtures/inputs'/f'Actual{n}.obl').read_bytes()
    data=raw.decode()
    keep,body=[],[]
    for s in data.splitlines():
        (keep if s.startswith(('prove ','refute ')) else body).append(s)
    # Preserve the entire declaration prefix. Score it again with all original judgments.
    lines=[];seen=[];expect=[]
    def emit(rhs):
        name='bc'+str(len(lines));lines.append(name+' = '+rhs);return name
    def T(a,b):return emit(f'turn({a},{b})')
    def P(a,b):return emit(f'produce({a},{b})')
    def plus(a,b):return emit(f'other({a},{b})')
    def read(a,b,want):
        t=emit(f'compare([{a}],[{b}])');seen.append(t);expect.append(want)
    def eq(a,b,want=1):
        u=plus(a,b)
        checks=[emit(f'compare([v{1<<j}],[{u}])') for j in range(n)]
        seen.append(emit(f'covers({arr([0]*n)},{arr(checks)})'));expect.append(want)
    for lane in ('e','u'):
        x='left'
        y=re.search(r'(\w+) = turn\('+lane+r'5,left\)',data)[1]
        outputs=re.search(r'case outputbank = \[(.*?)\]',data)[1].split(',')
        idx=0 if lane=='e' else (4 if n==6 else 13)
        z=outputs[idx] if not stop else y
        p='aux' if n==8 else 'v1'
        q=re.search(r'(\w+) = turn\('+lane+r'5,aux\)',data)[1] if n==8 else T(lane+'5',p)
        a=P(p,q);b=P(y,z)
        read(y,z,int(not stop))
        eq(a,lane+'5');eq(b,lane+('4' if n==6 else '6'),int(not stop))
        for f,g in [(p,q),(q,p)]:
            u=T(f,x);v=T(y,g);r=T(u,v)
            eq(r,P(p,x))
            s=T(b,r)
            read(r,s,int(not stop))
            d=P(r,s);eq(d,b)
            read(p,q,1)
            for w in (p,q):
                for j in (r,s):read(w,j,1)
            # A change of actual parents while keeping the same difference.
            r2=plus(r,a);s2=T(b,r2)
            for w in (p,q):
                for j in (r2,s2):read(w,j,0)
            eq(P(r2,s2),d)
            eq(plus(T(b,s2),a),r)
            eq(T(b,s),r)
            prev=T(u,r);eq(prev,v);eq(T(y,prev),g);eq(T(f,u),x)
        if not stop:
            for w,c in ((p,0),(q,1)):
                read(w,y,c);read(w,z,c)
            for i,(old,new) in enumerate(zip([x,y]+outputs[idx:idx+2],[y]+outputs[idx:idx+3])):
                actor=(a,d)[i%2]
                hit=T(actor,old);eq(hit,new);eq(T(actor,hit),old)
    tail='force('+arr([0]*len(seen))+',0,other(packet,'+arr(expect)+'),0)'
    code='\n'.join(body+lines+['read packet = '+arr(seen)]+keep+['prove '+tail])+'\n'
    return code.encode(),expect,dict(original=sha(raw),suffix=dict(Counter(re.findall(r'(\w+)\(',' '.join(lines)))),added=len(lines)+1)

def patterns(n):
    b=lambda x,y:dot(lin(B[n],x),y)
    # Exact deterministic four-mark charts within the measured B, without new columns.
    # Given a hyperbolic pair p,q, take a second pair r,s from its orthogonal complement.
    p=1;q=4 if n==6 else 2
    perp=[x for x in range(1,1<<n) if not b(p,x) and not b(q,x)]
    r,s=next((x,y) for x,y in combinations(perp,2) if b(x,y))
    for mask in range(16):
        a,c,d,e=[(mask>>i)&1 for i in range(4)]
        v=r^q*a^p*d
        w=q*c^p*e
        if b(v,w):w^=next(z for z in perp if z!=r and not b(z,r))
        else:w^=s
        yield mask,[p,q,v,w]

def matrix(n,m,marks=None,frame_u=0):
    C=Contact(n,frame(n,frame_u));C.stage=0;C.valid='1'
    C.zero=C.put('other(p0,p0)',C.dim,'blank')
    C.fixed[0]=C.zero
    b=lambda x,y:dot(lin(B[n],x),y)
    if marks is None:
        marks=dict(patterns(n))[m]
        vs=[C.const(v) for v in marks]
    else:
        frame0,checks=C.mount()
        C.boundary(checks)
        vs=[frame0[C.F.index(t)] for t in marks]
    # Pay for a complete dual certificate of independence, even for a singular Gram minor.
    checks=[C.valid]
    for j in range(4):
        pin=next(u for u in range(1,1<<n) if [b(u,t) for t in marks]==[int(k==j) for k in range(4)])
        for k,p in enumerate(vs):
            a=C.bit(C.const(pin),p)
            checks.append(a if j==k else C.inv(a))
    for k in (0,2): checks.append(C.bit(vs[k],vs[k+1]))
    P,Q,R,S=vs
    bits,constant=C.cross(*vs)
    # Independent signed quotation, X_j with upstream Z's. Verified against the native Gram.
    # No matrix-to-word operation is claimed.
    W=[]
    for i in range(4):
        w=''.join('X' if j==i else ('Z' if j<i and b(marks[i],marks[j]) else 'I') for j in range(4))
        W.append(C.put(f'word("{w}")',10))
    def mul(u,v):return C.pair('enact',u,v,10)
    def sign(w):return C.pair('enact',w,'"sign"',1)
    for i,j in combinations(range(4),2):
        k=mul(W[i],W[j])
        checks.append(C.inv(C.add(sign(mul(k,k)),C.bit(vs[i],vs[j]))))
    # Characteristic witness UV against VU, expressed as actual signed word products per term.
    # Each term uses its own orientation and sequential product in both orders.
    changes=[]
    for i in (0,1):
        for j in (2,3):
            l=mul(W[i],W[j]);r=mul(W[j],W[i])
            changes.append(C.add(sign(l),sign(r)))
    A=C.pr(P,Q);D=C.pr(R,S)
    for t in vs:
        h=C.turn(A,t);y=C.turn(D,h)
        checks.append(C.eq(C.turn(A,C.turn(D,y)),t))
    C.boundary(checks)
    C.readout([C.valid]+bits+changes+[constant,C.mul(constant,bits[0])])
    C.mark('matrix')
    expected_bits=[(m>>j)&1 for j in range(4)]
    return (*C.end(dict(rank=n,mask=m,parents=marks)),[1]+expected_bits*2+[int(m in (0,15)),int(m==15)])

