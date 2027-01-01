"""Paid delay and exact equality certificates from actual square comparisons."""
from functools import reduce
from verify import *
import csv
X=[int(r['X8']) for r in list(csv.DictReader((H/'fixtures/inputs/packet.csv').open()))[286:798]]
C=[x&1 for x in X]
H0=[dot(x,51) for x in X]
offsets=[0,4,2,8,6,10,1,3]
def pol(m):return lin([1<<j for j in offsets],m)
G={6:[1,33,6,22],8:[3,35,4,68]}
M={n:[lin(B[n],a) for a in G[n]] for n in G}
def rankbasis(A):
    piv={}
    for i,u in enumerate(A):
        v=1<<i
        while u:
            k=u.bit_length()-1
            if k not in piv:piv[k]=(u,v);break
            t,w=piv[k];u^=t;v^=w
    def solve(u):
        v=0
        while u:
            k=u.bit_length()-1
            if k not in piv:return None
            t,w=piv[k];u^=t;v^=w
        return v
    return len(piv),solve
def readings(n,i):
    return sum(dot(X[i%512],u)<<k for k,u in enumerate(M[n]))
def windows(ranks,length):
    return [tuple(readings(n,i+j) for j in range(length) for n in ranks) for i in range(512)]
def errors(rows):
    counts=Counter(zip(rows,H0))
    return sum(min(counts[t,0],counts[t,1]) for t in set(rows))
def algebra(ranks,length):return [pol(m)<<i for i in range(length) for n in ranks for m in M[n]]
def audit():
    assert all(lin([1<<j for j in offsets],x)==sum(C[(i+d)%512]<<d for d in offsets) for i,x in enumerate(X))
    keys=[sum(C[(i+k)%512]<<k for k in range(9)) for i in range(512)]
    assert sorted(keys)==list(range(512))
    stats=[]
    for ns,lens in [([6],[1,2,3,4]),([8],[1,2,3,4]),([6,8],[1,2])]:
        for l in lens:
            r=windows(ns,l)
            a=algebra(ns,l)
            rank,solve=rankbasis(a)
            h=solve(pol(51))
            if h is not None: assert lin(a,h)==pol(51)
            stats.append((ns,l,rank,len(set(r)),errors(r),h))
    print('ranks, samples, rank over fresh bits, records, errors, target mask')
    for row in stats:print(*row)
    assert [z[2] for z in stats]==[4,8,11,14,4,8,12,14,7,12]
    assert [z[4] for z in stats]==[96,87,0,0,230,166,0,0,94,0]
    # A single scalar per selected site and offset, arbitrary linear reader in its square span.
    for ns,k in [([6],3),([8],3),([6,8],2)]:
        a=algebra(ns,k)
        ans=[j for j in range(1<<len(a)) if lin(a,j)==pol(51)]
        weight=lambda j:sum(bool(j>>i&15) for i in range(0,len(a),4))
        good=[j for j in ans if weight(j)==min(map(weight,ans))]
        print(ns,'all representations',len(ans),'minimum site-time comparisons',min(map(weight,ans)),good)
    for n in (6,8):
        for u in (0,1):
            f=frame(n,u)
            for k in range(n+1):
                sols=[z for z in combinations(f,k) if rankbasis(M[n]+[lin(B[n],h) for h in z])[1](51)!=None]
                if sols:break
            assert k==(1 if n==6 and u==0 else 2)
            print(n,'E' if not u else 'U','least extra resident comparisons',k,sols)
    S=lambda xs:{lin(xs,i) for i in range(16)}
    assert S(M[6])&S(M[8])=={0,57}
    common=[dot(x,57) for x in X]
    for l in (12,13,38,39):
        v=[tuple((common*2)[i:i+l]) for i in range(512)]
        print('common mask',l,len(set(v)),errors(v))
        assert (len(set(v))==512)==(l==39)
    views=set(windows([6,8],2))
    bad=inside=mis=0
    for i,j in product(range(512),repeat=2):
        wrong=dot(X[i]^X[j],73)
        row=tuple(readings(n,k+d) for d in (0,1) for n,k in [(6,i),(8,j)])
        inside+=row in views;mis+=wrong;bad+=wrong*(row in views)
    print('arbitrary pairings, wrong / legal-looking / legal-looking wrong',mis,inside,bad)
    assert (mis,inside)==(131072,4963)
    assert windows([6,8],2)[151]==(readings(6,1),readings(8,41),readings(6,2),readings(8,42))
    assert H0[151]!=H0[1]
    print('9-bit key, all 262144 equality cases independently checked',sum((i==j)!=(a==b) for i,a in enumerate(keys) for j,b in enumerate(keys)))

def paired(torn):
    # Disjoint sum of supplied calibration charts, with no cross-grade operations.
    A=[*B[6],*[v<<6 for v in B[8]]];ports=['p'+str(i) for i in range(14)]
    raw=['model Window {',' port '+arr(ports),' compare = '+arr(arr(dot(c,1<<j) for j in range(14)) for c in A),' }']
    def op(rhs,kind=''):
        k='v'+str(len(raw));raw.append(kind+k+' = '+rhs);return k
    def turn(a,b):return op(f'turn({a},{b})')
    def prod(a,b):return op(f'produce({a},{b})')
    def xor(*z):return reduce(lambda a,b:op(f'other({a},{b})'),z)
    def plus(*z):return reduce(lambda a,b:op(f'other({a},{b})','read '),z)
    def test(a,b):return op(f'compare({a},{b})','read ')
    zero=op('other(p0,p0)')
    base={};T={};V={};R={};extras={};back=[]
    for n in (6,8):
        k=0 if n==6 else 6
        base[n]=[ports[j+k] for j in range(n)]
        axes=base[n]
        p=axes[0] if n==6 else xor(*axes[:2])
        x=xor(*axes[:3]);a=axes[5];b=axes[4 if n==6 else 6]
        y=turn(a,x);q=turn(a,p);z=turn(b,y)
        f=turn(p,x);g=turn(y,q);r=turn(f,g)
        u=prod(y,z);s=turn(u,r)
        V[n]=[p,q,r,s];extras[n]=(y,prod(p,q))
        rb=turn(u,s);gb=turn(f,rb)
        returns=[(turn(y,gb),q),(turn(p,f),x),(turn(b,z),y),(turn(a,q),p),(turn(a,y),x)]
        for left,right in returns:back += [op(f'compare([{t}],[{xor(left,right)}])') for t in axes]
        for value in range(1<<n):
            vz=[t for j,t in enumerate(axes) if value>>j&1]
            T[n,value]=xor(*vz) if vz else zero
        for d in range(4):
            def src(i):return (i+d+int(n==8 and torn))%512
            ports0=[T[n,X[src(i)]% (1<<n)] for i in range(512)]
            tape=op(arr(ports0),'case ')
            R[n,d]=tape
    # These three assays consume only real grade readers. All target bits are test outputs.
    y,a=extras[6]
    joint=plus(test(y,R[6,0]),test(V[8][2],R[8,0]),test(a,R[6,1]))
    solo6=plus(test(V[6][3],R[6,0]),test(V[6][3],R[6,2]))
    a8=extras[8][1];b8=prod(*V[8][2:])
    solo8=plus(test(xor(V[8][0],b8),R[8,0]),test(xor(a8,b8),R[8,1]),test(a8,R[8,2]))
    sample_end=len(raw)
    signals={n:[test(t,R[n,d]) for d in range(4) for t in V[n]] for n in (6,8)}
    keys={}
    for ns,l in [((6,),4),((8,),4),((6,8),2)]:
        values=[signals[n][j*4+k] for j in range(l) for n in ns for k in range(4)]
        size,solve=rankbasis(algebra(ns,l));assert size==10+l
        keys[ns]=[plus(*(v for j,v in enumerate(values) if solve(1<<i)>>j&1)) for i in range(9)]
    zeroes=op(arr([0]*512),'read ');sums=[plus(a,b) for a,b in zip(keys[(6,)],keys[(8,)])]
    mismatch=reduce(lambda a,b:plus(plus(a,b),op(f'change({a},{b})','read ')),sums)
    aligned=plus(mismatch,op(arr([1]*512),'read '))
    output=op(f'change({aligned},{joint})','read ')
    checkstart=len(raw)
    expected={solo6:H0,solo8:H0[1:]+H0[:1] if torn else H0,joint:[h^(dot(X[i]^X[(i+1)%512],73) if torn else 0) for i,h in enumerate(H0)],
              aligned:[1-int(torn)]*512,output:[0]*512 if torn else H0}
    for ns,vs in keys.items():
        if len(ns)==2 and torn:continue
        for j,v in enumerate(vs):expected[v]=[C[(i+j+int(ns==(8,) and torn))%512] for i in range(512)]
    err=[plus(v,op(arr(bits),'read ')) for v,bits in expected.items()]
    anyerr=reduce(lambda a,b:plus(plus(a,b),op(f'change({a},{b})','read ')),err)
    raw.append(f'prove force({zeroes},0,{anyerr},0)')
    raw.append(f'prove force({arr([0]*len(back))},0,{arr(back)},0)')
    def count(block):return dict(Counter(re.findall(r'(\w+)\(','\n'.join(block))))
    meta=dict(preparation=count(raw[:sample_end]),verify=count(raw[sample_end:checkstart]),test=count(raw[checkstart:]),assignments=checkstart-4)
    return ('Torn' if torn else 'Aligned','\n'.join(raw).encode()+b'\n',expected,meta,True)
if __name__=='__main__':
    audit()
    for t in (False,True):
        r=trial(sys.argv[1],paired(t));print(json.dumps(r,sort_keys=True))

