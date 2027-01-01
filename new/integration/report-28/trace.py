"""Independent signed-permutation representation, direct polynomial evaluation, mesh controls."""
import numpy as np
from compiler import Q,specimen,manifest,json
from itertools import product
m,A,F,terms,words=specimen()
n=4*m;N=2*n;I=lambda v:np.eye(v,dtype=np.int64)
X=np.array([[0,1],[1,0]],dtype=np.int64);Z=np.diag([1,-1])
J=np.array([[0,-1],[1,0]],dtype=np.int64)
R=[np.kron(I(2),r)for r in [Z,-Z,-Z,Z,X,-X]]
def generators(reverse=False,marker=True):
    u=np.kron(np.roll(I(m),1,axis=0),I(4))
    v=np.zeros_like(u)
    for i,B in enumerate([np.kron(J,I(2))if marker else I(4)]+R+(R if reverse else R[::-1])):
        v[4*i:4*i+4,4*i:4*i+4]=B
    ans=[]
    for W in [I(n),u,v]:
        H=np.zeros((N,N),dtype=np.int64)
        H[:n,n:]=W;H[n:,:n]=W.T
        assert np.array_equal(H@H,I(N)) and np.trace(H)==0 and np.array_equal(H,H.T)
        ans.append(H)
    return ans
def direct(S):
    U=S[1]@S[0];V=S[2]@S[0]
    a=2*I(N)-V@V-V.T@V.T
    x=I(N);F4={}
    for i in range(1,7):
        x=U@x
        F4[i]=2*I(N)+x.T@(V+V.T)@x
    # A and F are multiplied by 4, traces are normalized
    moments=[Q(int((a@a).trace()),N*16)]
    for i in [1,3,5]:
        l=F4[i]+F4[i+1]-4*I(N)
        moments.append(Q(int((a@l@l@a).trace()),N*256))
    for k,P,_ in terms[4:]:
        i,j=map(int,k[4:].split('.'))
        moments.append(Q(int((a@F4[i]@a@F4[j]).trace()),N*256))
    return moments
def paths(S):
    # Column j sent to the signed basis vector with one-based index p[j].
    one=np.arange(1,N+1)
    def compact(X):return one@X
    def prod(p,q):return p[abs(q)-1]*np.sign(q)
    out=[compact(v)for v in S];paths={'':one};tr={}
    for w in words:
        if w:
            H=out[int(w[-1])]
            x=paths[w[:-1]]
            y=prod(x,H)
            assert np.array_equal(prod(y,H),x)
            # Empty and nonempty diagonal differences vanish by similarity.
            assert np.count_nonzero(abs(H)==one)==0
            paths[w]=y
        v=paths[w]
        tr[w]=int(np.sign(v)[abs(v)==one].sum())
    vals=[sum(c*tr[w]/N for w,c in p.items())for k,p,t in terms]
    assert vals==direct(S)
    return vals,tr
def rounding(d):
    c0=Q(100*d-101,100*d-99);c1=Q(20,100*d-99)
    assert c0*c0+(d-1)*c1*c1==1 and c0*c0>Q(9,10) and c1>Q(1,6*d)
    mu=Q(1,d**40);grid=Q(1,d**46);g=Q(1,d**180)
    assert 4*d*grid/mu <=Q(1,2*d) and mu/d-2*d*grid>=Q(1,d**42)
    assert c0*c1*(3*c0*c0-2)*2>Q(1,10*d)>4*(mu+2*d*grid)
    assert Q(16,d**90)+Q(2,d**45)+2*mu+2*grid <4*mu
    assert 156 <= d**2 and Q(2,d**11)+Q(6,d**4)<Q(1,2)
    # All off-diagonals of the realification are covered by these trace classes.
    errs=[]
    for t in range(-N,N+1):
        for q in [c0*c1,c1*c1]:
            raw=(1-mu)*q*t/N
            errs.append(abs(raw-grid*round(raw/grid)))
    assert max(errs)<=grid/2
    return dict(classes=len(errs),mu=str(mu),mesh=str(grid),gap=str(g),maxerror=str(max(errs)))
if __name__=='__main__':
    goal=[t for k,p,t in terms]
    correct,tr=paths(generators())
    assert correct==goal
    bad,tr2=paths(generators(reverse=True))
    missing,tr3=paths(generators(marker=False))
    assert bad!=goal and missing!=goal
    print(json.dumps(dict(d=len(words),h=n,N=N,constants=rounding(len(words)),basis=[tr[w]for w in words],
        correct=list(map(str,correct)),reversed=list(map(str,bad)),absent=list(map(str,missing))),sort_keys=True))
