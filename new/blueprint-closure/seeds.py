"""Charged ambient extension tests over both rosters and the whole 512-start rail."""
from align import *
def proof(n,fp):
    W=G[n]
    Z=[z for z in range(1<<n) if all(not dot(m,z) for m in M[n])]
    assert len(Z)==1<<(n-4)
    def Btest(u,x):return dot(lin(B[n],u),x)
    f=frame(n,fp)
    rank=n-4
    certs=[vs for vs in combinations(range(n),rank) if all(any(Btest(f[i],z) for i in vs) for z in Z[1:])]
    probes=certs[0]
    # A supplied candidate, a true axis, shifted axis, shifted edge and silent outsider.
    h=lin(W,15)
    u=Z[1];candidate=[h,h^u,W[0]^u,u]
    A=Contact(n,f)
    A.valid='1';A.stage=0
    A.zero=A.put('other(p0,p0)',A.dim,'blank')
    A.fixed[0]=A.zero
    A.ports.extend('trial'+str(i) for i in range(4))
    A.pv.extend(candidate)
    assert len(A.ports)<=64
    v,checks=A.mount()
    for j in probes:checks.append(A.eq(v[j],A.const(f[j]),A.base))
    # Expected W is a supplied measured summand, cross-checked from the square again here.
    a,d=v[5],v[4 if n==6 else 6]
    p=A.const(W[0]);q=A.turn(a,p);x=A.const(7)
    y=A.turn(a,x);z=A.turn(d,y)
    f0=A.turn(p,x);g=A.turn(y,q)
    r=A.turn(f0,g);b=A.pr(y,z);s=A.turn(b,r)
    marks=[p,q,r,s]
    checks += [A.eq(mark,A.const(c),A.base) for mark,c in zip(marks,W)]
    rb=A.turn(b,s);gb=A.turn(f0,rb)
    checks += [A.eq(A.turn(y,gb),q), A.eq(A.turn(p,f0),x),A.eq(A.turn(d,z),y),
               A.eq(A.turn(a,q),p),A.eq(A.turn(a,y),x)]
    edges=marks+[A.pr(t,l) for t,l in combinations(marks,2)]
    A.boundary(checks)
    A.mark('open')
    ok=[];exp=[];bits=[];want=[]
    for j,Y in enumerate(candidate):
        guest='trial'+str(j)
        row=[A.bit(u,guest) for u in edges]
        bits+=row
        want+=[Btest(u,Y) for u in W+[i^j for i,j in combinations(W,2)]]
        ok.append(A.zeroes(*(A.add(w,str(Btest(t,h))) for w,t in zip(row[:4],W))))
        exp.append(int(j<2))
        match=[A.add(A.bit(v[i],guest),str(Btest(f[i],h))) for i in probes]
        ok.append(A.mul(A.valid,ok[-1],A.zeroes(*match)))
        exp.append(int(j==0))
    A.readout([A.valid]+bits+ok)
    A.mark('admit')
    raw,meta=A.end(dict(n=n,calibration=f,selected=[f[i] for i in probes],choices=len(certs),candidates=candidate))
    assert [sum(want[i:i+10]) for i in range(0,40,10)]==[4,4,6,0]
    for shift in Z[1:]:
        # Exact isomorphism on the ten edges plus five admitted axes.
        phi=lambda i:lin(W,i)^(shift if i.bit_count()>=3 else 0)
        for i,j in product(range(1,16),repeat=2):
            hit=Btest(lin(W,i),lin(W,j))
            assert hit==Btest(phi(i),phi(j))
            if hit:assert phi(i^j)==phi(i)^phi(j)
    yield scored(f'Seed{n}u{fp}',raw,[1]+want+exp,meta)
    if fp:return
    # Pre-existing orbit as an alternative moving comparison panel, all nonzero shifts.
    # Compute indicators of separation, never give a 512-position index to a rule.
    counts=[[next(k for k in range(1,513) if Btest(X[(i+k-1)%512],shift)) for i in range(512)] for shift in Z[1:]]
    delays=[max(col) for col in zip(*counts)]
    D=max(delays)
    assert D==(10 if n==6 else 12)
    M0=Contact(n)
    M0.zero=M0.put('other(p0,p0)',M0.dim,'blank');M0.fixed[0]=M0.zero
    values=[M0.const(x) for x in range(1<<n)]
    lines=M0.lines
    def put(expr,prefix='read '):
        k='h'+str(len(lines));lines.append(prefix+k+' = '+expr);return k
    def diff(u,v):return put('other('+u+','+v+')')
    def both(u,v):return put('change('+u+','+v+')')
    zero=put(arr([0]*512));one=put(arr([1]*512))
    miss=[one]*(len(Z)-1);answers={}
    for t in range(D):
        track=put(arr(values[X[(j+t)%512]%(1<<n)] for j in range(512)),'case ')
        # One fixed panel of all candidates. Subtract actual reference response.
        ref=put(f'compare({values[h]},{track})')
        for j,shift in enumerate(Z[1:]):
            tr=put(f'compare({values[h^shift]},{track})')
            miss[j]=both(miss[j],diff(one,diff(ref,tr)))
        allclear=reduce(both,(diff(one,vv) for vv in miss))
        answers[allclear]=[int(k<=t+1) for k in delays]
    bad=zero
    for rec,vv in answers.items():
        e=diff(rec,put(arr(vv)))
        bad=diff(diff(bad,e),both(bad,e))
    code=(M0.head()+'\n'.join(lines)+f'\nprove force({zero},0,{bad},0)\n').encode()
    yield f'Traversal{n}',code,answers,dict(D=D,counts=sorted(Counter(delays).items()),
                total=sum(delays),start=delays.index(D),masks=Z,ops=dict(Counter(re.findall(r'([a-z]+)\(',code.decode())))),True
if __name__=='__main__':
    for n in [6,8]:
        for fp in (0,1):
            for job in proof(n,fp):
                row=trial(sys.argv[1],job)
                print(json.dumps({k:v for k,v in row.items() if k not in ('phases','packet')},sort_keys=True))

