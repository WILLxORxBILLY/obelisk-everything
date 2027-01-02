"""Derive the eight critical offset cases from native rows, then test signed lifts."""
from pathlib import Path
exec(Path('../../descent/native.py').read_text().split('def nest(m)')[0])
import numpy as np
import sympy as sy
from fractions import Fraction as F
from itertools import product
from math import sqrt
axes=[1<<i for i in range(8)]
V=range(256)
result={}
def same(a,b):return np.array_equal(a,b)
# Independent normal-form representation, with ordered-word sign built afterwards.
for name in 'EU':
    src=Path('../../reference/data/Root'+name+'.obl').read_text()
    r=test('Root'+name,src)
    def B(i,x):return r['hit'+str(i)][x]
    def bits(x):return sum(B(i,x)<<j for j,i in enumerate(axes))
    assert sorted(map(bits,V))==list(V)
    dual=[next(x for x in V if bits(x)==i) for i in axes]
    star=next(x for x in V if bits(x)==255)
    src+='read right = '+line([1]+[0]*255)+'\n'
    src+='prove covers('+line('hit'+str(i) for i in axes)+',right)\n'
    for i,x in zip(axes,dual):
        src+='refute covers('+line('hit'+str(k) for k in axes if k!=i)+',right)\n'
        src+=f'prove force(hit{i},0,right,"free")\nprove force(hit{i},1,right,0)\n'
        src+=f's{i} = turn(p{i},p{x})\n'
    src+='h = produce(p1,p2)\nprove covers(compare(h,bank),hit3)\n'
    bank=test('Sign'+name,src)
    assert all(bank[f's{i}']['coord']==i^x for i,x in zip(axes,dual))
    print(name,'single-hit',dual,'all-hit',star)
    def eta(i,x):
        return ((i&x).bit_count()+sum(B(k,x&(k-1)) for k in axes if i&k))%2
    pairs=[]
    for _ in range(4):
        choices=[x for x in V if x and not eta(x,x) and all(not B(x,y) for pair in pairs for y in pair)]
        pairs.append(next((x,y) for x,y in product(choices,repeat=2) if B(x,y)))
    def rep(x):
        a=sum(B(x,w)<<j for j,(v,w) in enumerate(pairs))
        b=sum(B(x,v)<<j for j,(v,w) in enumerate(pairs))
        M=np.zeros((16,16),dtype=np.int64)
        for k in range(16):M[k^a,k]=(-1)**((b&k).bit_count())
        return M
    I=rep(0)
    J=[I]
    for k in axes:J+=[M@rep(k) for M in J]
    for i in axes:
        assert same(J[i]@J[i],-I)
        for x in V:
            assert same(J[i]@J[x],(-1)**eta(i,x)*J[i^x])
    assert same(np.array(J).reshape(256,-1)@np.array(J).reshape(256,-1).T,16*np.eye(256,dtype=int))
    count=0
    for (i,x),s,j,t in product(zip(axes,dual),(-1,1),axes,(-1,1)):
        K=s*J[i]
        U=I+t*J[j] # omit positive scalar sqrt(2) everywhere in this pair of columns
        # Side bit reveals precisely whether the vulnerable axis fired.
        leak=(J[i] if i==j else I)@J[x].T@U@J[x]
        assert same(leak,U) or same(leak,-U)
        # In comparison frame, tag 0 and tag 1 before rotation of shared memory.
        numer=(I-K)@J[x].T@U@J[x]@U.T
        assert not np.any(numer%2)
        for a,b in ((1,1),(3,1),(12,1),(40,3)):
            A=a*I;D=b*(numer//2)
            P=a*A+b*K@D
            Q=a*D+b*K@A
            def traceless(C):return C-int(C.trace()//16)*I
            def mass(C):return int(np.sum(C*C))//16
            total=(a*a+2*b*b)*(a*a+b*b)
            assert mass(P)+mass(Q)==total
            loss=F(mass(traceless(P))+mass(traceless(Q)),total)
            delta=F(2*b*b,a*a+2*b*b)
            if j==i and t!=s:
                assert loss>delta**2/(4-2*delta)
            else:
                assert loss==delta**2/(4-2*delta)
            count+=1
    # Every signed relation is a zero-error edge equation for the positive-only test.
    # Find a path to the opposite sign from each nonzero offset.
    def rel(i,y):
        x=y^i if B(i,y) else y
        return x,(-1)**(eta(i,x)*B(i,x))
    neighbors={x:set() for x in V if x}
    for i,j in itertools.combinations(axes,2):
        if B(i,j):
            for y in range(1,256):
                x,s=rel(i,y);z,t=rel(j,y)
                neighbors[x].add((z,s*t));neighbors[z].add((x,s*t))
    lengths=[]
    for x in neighbors:
        todo=[(x,1)]
        dist={(x,1):0}
        for y,s in todo:
            if (y,s)==(x,-1):break
            for z,t in neighbors[y]:
                if (z,s*t) not in dist:
                    dist[z,s*t]=dist[y,s]+1
                    todo.append((z,s*t))
        lengths.append(dist[x,-1])
    print('opposite sign path maximum and squared sum',max(lengths),sum(x*x for x in lengths))
    # Enumerate all 2^16 support patterns as two sign bytes. A doubled axis
    # forbids every present neighbor when the input hits every axis.
    deg=[sum(B(i,j) for j in axes) for i in axes]
    assert len(set(deg))==1 and deg[0]>0
    ng=[sum(j for j in axes if any((mask&i and B(i,j)) for i in axes)) for mask in V]
    sizes=[a.bit_count()+b.bit_count() for a,b in product(V,repeat=2) if not (ng[a&b] & (a|b))]
    assert max(sizes)==8
    print('all-active hot degree',deg[0],'survivors',len(sizes),'maximum support',max(sizes))
    result[name]=dict(dual=dual,star=star,pairs=pairs,controls=count)
    print(name,count,'coherent alternatives including 64 repaired axes, 256 leaked-bit passes')
# Algebraic root identities, no floating point tolerances.
B=sy.Symbol('b')
for poly,lo,hi,local in [(72*B**2-72*B+7,890,891,True),(72*B**3-16*B**2-56*B+7,939,940,False)]:
    def vanish(r):
        num,den=sy.cancel(r).as_numer_denom()
        assert sy.rem(num,poly,B)==0 and sy.gcd(den,poly,B)==1
    assert poly.subs(B,sy.Rational(lo,1000))<0<poly.subs(B,sy.Rational(hi,1000))
    alpha=7*B/(8*B-1)
    z=7/(8*B-1)
    k=(z*z-1)/64
    l=sy.Rational(7,8) if local else 7/(8*B)
    lam=1 if local else 1/B
    vanish(7/(8*alpha)+1/(8*B)-1)
    vanish((49*lam+7*alpha+B)/64-B)
    response=7*l/4+(7+z)**2/512
    if local:vanish(response-l*l-B*(1+k))
    else:vanish(response-B*(1+k+l*l))
    assert all(1<F(7*t,8*t-1000)<F(11,10) and F(t,1000)>F(4,5) for t in [lo,hi])
    print('exact endpoint and matching derivative for',poly,'in',lo,hi,'thousandths')
    # Entire hidden tag computation at nonzero t, including unused line.
    root=float(next(x for x in sy.nroots(poly) if lo/1000<float(sy.re(x))<hi/1000))
    L=float(l.subs(B,root)); Z=7/(8*root-1); K=(Z*Z-1)/64
    eye=np.eye(10)
    u=eye[1:9].sum(axis=0)/sqrt(8)
    for t in [.1,.01,.001,.0001]:
        a=sqrt(1-(1+K)*t)
        w=(eye[0]+L*sqrt(t)*u)/sqrt(1+L**2*t)
        h=sqrt(t)*(u/8+sqrt(K)*eye[9])
        v=h-h.dot(w)*w
        v=v/np.linalg.norm(v)
        group=eye[1:9]+(v-u)/sqrt(8)
        M=np.vstack([w,group])
        assert np.max(abs(M@M.T-np.eye(9)))<1e-12
        f=a*a; Fjoint=a*a/(1+L**2*t)
        pred=(a+7*L*t/8)**2/(1+L**2*t)+t*(7+sqrt(Z*Z-L*L*t/(1+L*L*t)))**2/512
        for i in range(8):
            hot=sqrt(t/8)*eye[i+1]+sqrt(K*t)*eye[9]
            cold=a*eye[0]+sqrt(t)*u+sqrt(K*t)*eye[9]-hot
            assert abs(w.dot(cold)**2+group[i].dot(hot)**2-pred)<1e-12
        loss=1-(f if local else Fjoint)
        assert loss<(1-pred)/(1-root)
        print('numerical tag check',t,'ratio %.7f'%(loss/(1-pred)))
save('port',dict(receipts=receipts,cases=result))
