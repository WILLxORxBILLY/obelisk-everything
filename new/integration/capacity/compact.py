"""Exact four-dimensional environment, with a separate exchange flag."""
from pathlib import Path
from coherent import s, Q, k, sig, partial, bounds, add, neg

def witness():
    values=Path(__file__).with_name("compact.txt").read_text().split()
    assert len(values)==328
    it=iter(Q(int(x),10**10) for x in values)
    def read():
        return s.Matrix(16,8,[next(it) for _ in range(128)])
    v,w=read(),read()
    w=w-v*(v.T*v).inv()*(v.T*w)
    assert v.T*w==s.zeros(8)
    def lift(t,target):
        u=s.zeros(8)
        for i in range(8):
            for j in range(i,8):
                u[i,j]=u[j,i]=next(it)
        mat=s.zeros(16)
        for i in range(0,16,4):
            for j in range(0,8,4):
                h=t[i:i+4,j:j+4]
                mat+=k(h,h)
        rhs=(target/2-partial(t*u*t.T)).reshape(16,1)
        R=(mat.inv(method='DM')*rhs).reshape(4,4)
        H=t*(u+k(s.eye(2),R))*t.T
        assert H==H.T and 2*partial(H)==target and H.trace()==Q(1,2)
        return H
    H=lift(v,sig[(1,1),0])
    G=lift(w,sig[(1,1),1])
    M=H+G
    avg=s.zeros(16)
    X=s.Matrix([[0,1],[1,0]])
    for a,b in [(0,0),(0,1),(1,0),(1,1)]:
        T=k(s.diag(1,1,(-1)**b,(-1)**a),k(X**a,X**b))
        z=((-1)**a,(-1)**b)
        assert 2*partial(T*H*T.T)==sig[z,0]
        assert 2*partial(T*G*T.T)==sig[z,1]
        avg+=T*M*T.T/4
    return M,avg

if __name__=='__main__':
    if not __debug__:raise RuntimeError("assertions required")
    M,A=witness()
    print("orthogonal frames, exact decoded states, all signs")
    cost=add((1,1),neg(bounds(M)),bounds(A))
    print("witness bits in",s.floor(cost[0]*10**12),s.ceiling(cost[1]*10**12),"/ 10^12")
    assert cost[1]<Q(12705863,10000000)
