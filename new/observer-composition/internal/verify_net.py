"""Literal bit-sliced replay. Detect even hidden unsuccessful specimen contacts."""
from physical import *
from functools import reduce
def audit(d):
    n=d['n'];I=initial(d);data=records(n);axis=list(pairs(n));nb=n+4
    def check(role):
        L=(1<<n) if role else len(data)
        mask=(1<<L)-1
        def const(x):return [(x>>k&1)*mask for k in range(nb+1)]
        def cols(nums):
            w=list(nums)
            return [column([x>>j&1 for x in w]) for j in range(nb+1)]
        # Suppress either U or J during its disjoint complementary phase.
        X=[const((((v>>nb)<<4)|(v&15)) if role else (v&((1<<nb)-1))) for v in I]
        Y=X.copy()
        coef=cols(range(L))[:n] if role else [column([h>>k&1 for h,*_ in data]) for k in range(len(axis))]
        counts=[0]*20
        def count(bits):
            for j,b in enumerate(counts):
                if not bits:return
                counts[j]^=bits;bits&=b
            assert not bits
        def values(x):
            z=[mask]
            for t in x:
                if t and t!=mask:
                    z=[a for p in z for a in (p&t,p&~t) if a]
            return len(z)
        peak=0;at=[];bus=[0,0];other=0
        tests=set(d['tests']);hits=0
        low,high=(d['firstQ'],d['install']) if role else (0,d['firstQ'])
        ends={p['end']-1 for p in d['phases']}
        for k in range(low,high):
            a,t=d['ops'][k];u=X[a];v=X[t]
            b=(u[0]&v[1])^(u[1]&v[0])^(u[2]&v[3])^(u[3]&v[2])
            if k in tests:
                assert a==5 and t==6 and b==0
                hits+=1
                if role:
                    b=reduce(xor,(z&((u[4]&v[j+5])^(v[4]&u[j+5])) for j,z in enumerate(coef)),0)
                else:
                    b=reduce(xor,(z&((u[i+4]&v[j+4])^(v[i+4]&u[j+4])) for z,(i,j) in zip(coef,axis)),0)
                if not role:
                    for j,op in enumerate([u,v]):
                        expected=cols([s[(hits-1)*3+j] for *_,s in data])
                        assert op[4:]==expected[:n]+[0]
            else:
                # At each lane one specimen part is zero or both are literally equal.
                if any(u[4:]) and any(v[4:]):
                    assert not (reduce(int.__or__,u[4:])&reduce(int.__or__,v[4:])&reduce(int.__or__,[x^y for x,y in zip(u[4:],v[4:])])),(n,k)
            count(b)
            X[t]=w=[y^(x&b) for x,y in zip(u,v)]
            V=values(w)
            if V>peak:peak=V;at=[k+1,t]
            if t in [5,6]:bus[t-5]=max(bus[t-5],V)
            else:other=max(other,V)
            if k in ends:assert X[5:7]==Y[5:7]
        def write(t,b):Y[t]=[mask^b,b]+[0]*(nb-1)
        if role:
            for j,z in enumerate(coef):
                write(d['roles'][j],z);write(d['raw'][len(axis)+j],z)
        else:
            for j,z in enumerate(coef):write(d['raw'][j],z)
            for j,ids in enumerate(d['evidence']):
                for p in [0,1,2]:
                    z=cols([s[3*j+p] for *_,s in data])
                    for t,r in zip(ids[n*p:n*(p+1)],z):write(t,r)
        assert X==Y,[d['names'][j] for j,(x,y) in enumerate(zip(X,Y)) if x!=y][:10]
        assert hits==(n if role else len(d['evidence']))
        v=[b.to_bytes((L+7)//8,'little') for b in counts]
        w=[sum(((x[i//8]>>(i%8))&1)<<j for j,x in enumerate(v)) for i in range(L)]
        return dict(issued=high-low,effective=[min(w),max(w)],silent=[high-low-max(w),high-low-min(w)],peak=peak,at=at,bus=bus,nonbus=other,calls=hits)
    return [check(False),check(True)]
def ledger(n,short):
    d=machine(n,short);v=audit(d)
    op=d.pop('ops')
    d['checked']=v
    d['instructions']=2*(d['slots']-1).bit_length()*len(op)
    d['position']=len(op).bit_length()
    d['linearSetup']=sum(' = other(' in x for x in prelude(n,standard(n),0))
    d['modelNames']=len(basis(n))
    d['reservedRails']=sum(x==1 for x in initial(d))-1
    d['tape']=len(d['evidence'])*(2*n+2)+n
    print('static net',n,short,d['turns'],d['slots'],v,flush=True)
    tag=str(n)+('s' if short else 'p')
    (here/(tag+'.bin')).write_bytes(packed(op))
    return tag,d
if __name__=='__main__':
    z=dict(ledger(n,k) for n in [4,6] for k in [False,True])
    (here/'net.json').write_text(json.dumps(z,separators=(',',':'))+'\n')
