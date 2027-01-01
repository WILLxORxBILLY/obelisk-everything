"""One service with matched actuator displacement, temporal reference and a second error."""
from system24 import *
# Channel order A through E, two exterior partners, 16 and X.
marks=[0,2,4,6,8,2,4,6,1]
def sample(V):
    return tuple(reduce(xor,(V[j][1] for j,c in enumerate(marks) if c>>i&1),0)for i in range(4))
def Hword(V):
    return reduce(xor,(u[1]for u in V[:5]))
def diagnose(old,V):
    z=sample(V)
    e=sum((a^b)<<i for i,(a,b)in enumerate(zip(old,z)))
    h=Hword(V)^1
    return e&1, [5,6,7][(e>>1)-1] if not h and e>1 else (-1 if not h else e>>1)
def run():
    controls=load('data/stream.json')
    count=Counter()
    for t,z in it.product(range(2),Z):
        V=original(t)
        birth(V,0,1)
        displaced=mul(V[6],(z,0))
        assert not B(displaced[0],V[8][0])
        V[8]=mul(V[8],displaced)
        for i,j in ops[t]:shear(V,i,j)
        order=[O[t].index(x)for x in H]+[0,2 if t else 3,4,7]
        assert sorted(order)==list(range(9))
        baseline=[V[j]for j in order]
        assert Hword(baseline)==1
        assert rank([b>>1 for a,b in baseline])==8
        old=sample(baseline)
        assert rank([x>>1 for x in old])==4
        def release(Y):
            A=[Y[order.index(i)]for i in range(9)]
            for i,j in ops[t][::-1]:shear(A,i,j,True)
            A[8]=mul(A[8],inv(mul(A[6],(z,0))))
            close(A,0,1)
            assert A==original(t)
        if z not in Z0:
            for i in (0,2):
                assert not B(baseline[i][0],128)
                assert all(a^b==0 for a,b in zip(old,sample(baseline)))
                release(baseline)
                count['rejected']+=1
            continue
        u,b4,b,c=[B(baseline[i][0],V[j][0]) for i,j in [(0,0),(0,4),(1,3),(3,2)]]
        assert bool(b4 and not (b if u else c))==(z==0)
        coordinates=(u^(1 if b*c else c),1^b4,b*c)
        assert [m for m in Z0 if tuple(B(m,V) for V in [1,16,8])==coordinates]==[z]
        for h in W:
            for seq in marked(h):
                Y=baseline.copy();q=r=0;past=[128];Q=controls['44']['new']['q']
                for j,letter in enumerate(seq,1):
                    l=ord(letter.upper())-65
                    hit=B(Y[l][0],Y[8][0])
                    assert hit==(j!=5)
                    if hit:shear(Y,l,8)
                    oldindex=past.index(Y[8][0]) if letter.islower() else j
                    colors=controls['44']['stamp']['tags']
                    bad=colors[j]!=colors[oldindex]
                    a=letter.upper()
                    q,r=advance(q,r,a.lower()if bad else a,Q)
                    past.append(Y[8][0])
                assert restore(q,r,Q)==seq and Y[8][1]^baseline[8][1]==h['p']
                for tau,m in it.product(range(2),range(-1,8)):
                    U=Y[:]
                    if tau:change(U,8)
                    change(U,m)
                    b,j=diagnose(old,U)
                    assert (b,j)==(h['p']^tau,m)
                    if b:change(U,8)
                    change(U,j)
                    assert U==baseline
                    release(U)
                    count['returned']+=1
    out={}
    for n,d in controls.items():
        S=sum(d['new']['live'][:-1]);T=d['new']['live'][-1]
        e=1 if n=='2' else 2
        out[n]=[]
        for a in [0]+d['stress'][0]['movers']:
            N=2*T+6*a
            out[n].append(dict(answers=N,receipt=18*N+e,states=7+8*e+16*S+169*N))
    assert count=={'returned':63360,'rejected':32}
    print(count,out)
    save('joint',dict(runs=count,totals=out))
if __name__=='__main__':run()
