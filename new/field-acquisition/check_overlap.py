"""Small independent grids, cut deletions and public support checks."""
from overlap import *
from itertools import product

def good(x,z,L,J):
    for j in range(J):
        if not all(z>>(J*i+j)&1 for i in range(L)):continue
        for i in range(L):
            if not (((x^z)>>(i*J))&((1<<J)-1)):return True
    return False

def grids():
    n=0
    for L,J in [(2,2),(3,2),(2,3),(3,3),(4,3)]:
        for axis in (0,1):
            r=L if axis==0 else J
            for v in range(1,1<<r):
                if axis==0:
                    x=sum((v>>i&1)<<(J*i) for i in range(L))
                    z=sum(1<<(J*i) for i in range(L))
                else:x=z=sum(v<<(J*i) for i in range(L))
                assert good(x,z,L,J)
                n+=1
    # All affine responses on every 3-dimensional input space in a 2x2 grid.
    from atlas import spaces
    count=0
    choices=[[z for z in range(16) if good(x,z,2,2)] for x in range(16)]
    for A in spaces(4,3):
        for image in product(range(16),repeat=4):
            count+=1
            for x in range(1,8):
                if row(1+2*x,image) not in choices[row(x,A)]:break
            else:raise AssertionError('affine escape')
    return dict(affine=count,equality=n)

def local(rounds=3):
    # Start with a smaller working subspace to stress the mixed rule.
    m=6
    A=list(eye(20))[1:]
    S=A[:m]
    W=S[:3]+A[m:]
    old=[1]+A
    p=Path(len(old)+rounds)
    snapshots=[]
    for step in range(rounds):
        y=1<<len(old)
        c,g,V=sample_chart(1,old,A,S,y,W,True,False)
        spec,f,t,W1=collide(p,c,g,W,V,'cell',0,0)
        _,_,_,d,r=spec
        S=kill(S+[d,r],f)
        pool=kill(A+[y],f)
        A=S+add_independent(S,pool,len(pool)-len(S))
        W=W1
        old.append(y)
        snapshots.append([len(S),len(W),len(intersect(S,W))])
        assert snapshots[-1]==[m+step+1,14-2*step,3]
    return p.finish(),snapshots

def stress():
    counts={}
    for mode in ('inner','mixed','outer','empty'):
        A=list(eye(28))[1:]
        S=A[:10]
        W=(A if mode=='inner' else S[:3]+A[10:] if mode=='mixed' else
           S[:1]+A[10:] if mode=='outer' else A[10:])
        old=[1]+A
        y=1<<len(old)
        c,g,V=sample_chart(1,old,A,S,y,W,mode in ('inner','mixed'),mode=='inner')
        cases=[('zero',c.L,0)] if mode=='inner' else [
            ('cell',i,j) for i in range(c.L) for j in range(c.J)]
        for kind,i,j in cases:
            p=Path(29)
            spec,f,t,W1=collide(p,c,g,W,V,kind,i,j)
            _,_,_,d,r=spec
            S1=kill(S+[y] if mode=='inner' else basis(S+[c.a,d,r]),f)
            assert len(intersect(S1,W1))-len(V)==dict(inner=-2,mixed=0,outer=1,empty=2)[mode]
            p.finish()
        counts[mode]=len(cases)
    return counts

def inner_chain():
    # Non-coordinate lifts on a proper overlap, with independent placements.
    old=list(eye(33))
    A=old[1:]
    s=Late(1,old,A[:28],61)
    s.S=s.clear[:]
    s.A=A
    s.o=28
    s.start_old=old[:]
    W=A[2:]
    p=Path(38)
    log=[]
    for j in range(5):
        def wide(x):return row(coords(s.old,x),old)
        S=[wide(x) for x in s.S]
        pool=[wide(x) for x in s.A]
        y=1<<len(old)
        c,g,V=sample_chart(1,old,pool,S,y,W,True,True)
        spec,f,t,W=collide(p,c,g,W,V,'zero',c.L,0)
        def lift(x):return row(coords(old,x),s.old)
        q=lift(c.a^g[c.L])
        Z=plus(s.inverse,eye(s.n))
        Y=unit_solve([col(Z,x) for x in eye(s.n) if x!=1],q>>1)
        assert rank(s.old+[Y])==len(s.old)+1
        cn=Chart(1,s.old,s.A,s.S,Y,lift(c.a),True,1)
        cn.D=[lift(x) for x in c.D]
        cn.X=[1]+cn.D+[Y]+cn.tail
        assert cn.choose(s.frames[-1],s.inverse)[1]==0
        s.test_late(cn,(*spec[:3],lift(spec[3]),0))
        old.append(y)
        assert rank(plus(s.frames[-1],eye(s.n))+(1,))==29
        assert len(intersect([wide(x) for x in s.S],W))==len(V)-2
        log.append([len(V),28])
    p.finish()
    verify(s.end())
    return log

def support():
    # A fixed single abstract cell, with every independent extension modulo old.
    from check_late import sample
    s=sample()
    S=s.S
    y0=1<<len(s.old)
    c=Chart(1,s.old,s.A,S,y0,S[0],False,16)
    g=c.lifts(s.A)
    spec=next(z for z in c.tests(g) if z[0]=='cell')
    d,R,f,_=c.branch(spec)
    expected=kill(S+[d,R^d],f)
    allrows=[1]
    qr=[]
    for m in range(1,1<<len(S)):
        y=m<<len(s.old)
        c.y=y
        u=deepcopy(s)
        u.test_late(c,spec)
        I=plus(u.inverse,eye(u.n))
        q=row(y,plus(s.inverse,eye(u.n)))
        out=row(y,I)
        assert rank(expected+[1,out])==len(expected)+1
        allrows=basis(allrows+[out])
        qr.append((q,out))
    assert rank(allrows)==len(S)+2
    cases={a:b for a,b in qr}
    # Restrict to non-pivot units, so Q=a is excluded.
    def x(q):return q<<1
    def beta(q):
        i,j=divmod((x(q)&-x(q)).bit_length()-1,c.J)
        value=0
        for r in range(c.L):
            for h in range(c.J):
                pos=r*c.J+h
                bit=(x(q)>>pos&1) if r==i else int(h==j)
                value|=bit<<pos
        assert good(x(q),value,c.L,c.J)
        return value
    certificate=defect(c.L,c.J,len(S)-1,x,beta)
    # Feed that cell back through the actual narrow moves.
    spec2=next(z for z in c.tests(g) if z[0]=='cell' and z[1:3]==certificate['cell'])
    acc=0
    for v in certificate['witness']:
        c.y=(v<<1)<<len(s.old)
        u=deepcopy(s)
        u.test_late(c,spec2)
        acc^=row(c.y,plus(u.inverse,eye(u.n)))
    assert acc==c.branch(spec2)[1]
    for a,b in qr[2:32]:
        for x,z in qr[2:]:
            v=x^a^qr[1][0]
            if v and z^cases[v]^b^qr[1][1]==R:
                return dict(extensions=len(qr),before=len(S),after=len(allrows)-1,
                    certificate=certificate,parallelogram=[qr[1][0],a,x,v],residue=R)
    raise AssertionError('missing affine defect')

if __name__=='__main__':
    print(json.dumps(dict(grid=grids(),inner=inner_chain(),history=local()[1],modes=stress(),
                          support=support()),indent=2))
