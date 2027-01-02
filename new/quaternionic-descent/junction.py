"""Three forward queries for beta, first on diagonal junctions, then full bars."""
from collections import Counter
from functools import cache
from itertools import product, combinations_with_replacement
from pathlib import Path
import sys

from bank import B, V, q, eta, here, actors, axes
from cycle import mask, mul, boundary, execute, program, xor, bars, pairs
assert __debug__

# All ordinal triples below are quaternion labels, including the central bit.
six=[(1,4,2,1),(1,5,2,4),(1,7,7,7),(-1,2,2,2),(-1,5,2,1),(-1,5,7,1)]
four=[(1,1,7,2),(1,2,1,2),(-1,1,2,1),(-1,2,3,1)]
def cycle_sum(chain):
    return [sum(n*boundary(x,y,z)[a,b] for n,x,y,z in chain)
            for a,b in product(range(1,8),repeat=2)]

def check_bars():
    assert not any(cycle_sum(six))
    assert any(cycle_sum(four)) and all(n%2==0 for n in cycle_sum(four))
    # All restricted half-trilinears, including restrictions of repeated slots.
    for x,y,z in product([1,2],repeat=3):
        def m(a,b,c):return int(bool(x&a and y&b and z&c))
        for seq in (six,bars):
            assert sum(t*m(a,b,c) for t,a,b,c in seq)%2==sum(m(i,i,i) for i in [1,2,3])%2
    triples=list(product(range(1,8),repeat=3))
    # Distinct pulled-back cubic bit functions on Q8. No sample.
    codes={tuple(eta(mask(a,b,k),mask(a,b,g)&mask(a,b,h))
                 for g,h,k in product(range(4),repeat=3)) for a,b in pairs}
    codes=sorted(codes)
    def code(g,h,k):
        i=(g%4)*16+(h%4)*4+k%4
        return sum(w[i]<<j for j,w in enumerate(codes))
    values=[code(*t) for t in triples]
    assert len(codes)==8
    rows=[]
    for t in triples:
        row=boundary(*t)
        rows.append(tuple(row[p] for p in product(range(1,8),repeat=2)))
    for n,mod in [(1,2),(2,0)]:
        known={}
        for u in combinations_with_replacement(range(343),n):
            v=0
            for i in u:v^=values[i]
            sig=tuple(map(sum,zip(*(rows[i] for i in u))))
            if mod:sig=tuple(i%mod for i in sig)
            assert known.setdefault(sig,v)==v
        print('bar cost lower bound',n,'calls, modulus',mod or 'Z','signatures',len(known))

def native(ps):
    # Execute the historical 9 bars in the same interpreter model.
    code=program(ps)
    def cubic(g,h,k):
        return xor([f'change(change(x{g%4}b{i}, x{h%4}b{i}), y{k%4}b{i})' for i in axes])
    for key,seq in [('triangle',[(0,1,1),(1,1,1),(1,2,2),(3,2,2),(3,3,3),(0,3,3)]),
                    ('balanced',[s[1:] for s in six]),('realbars',[s[1:] for s in four])]:
        for j,t in enumerate(seq):code.append(f'read {key}{j} = '+cubic(*t))
        code.append(f'read {key} = '+xor([key+str(j) for j in range(len(seq))]))
        code.append(f'prove force(holonomy, 1, {key}, 1)')
    # Incidence on path vertices 0..5. Last coordinate is the route-specific tap.
    for i in range(6):
        code.append(f'read path{i} = '+str([(m>>i)&1 for m in range(64)]))
    for i in range(5):
        code.append(f'read edge{i} = other(path{i}, path{i+1})')
    code.append('read gauge = [edge0,edge1,edge2,edge3,edge4]')
    code.append('read allvisits = '+str(list(range(64))))
    code.append('read anchor = [edge0,edge1,edge2,edge3,edge4,path0]')
    code+=['refute covers(gauge, allvisits)','prove covers(anchor, allvisits)']
    return code

def run_native():
    for j in range(0,len(pairs),420):
        chunk=pairs[j:j+420]
        res=execute(native(chunk))
        for key in ('triangle','balanced','realbars','holonomy'):
            assert res[key]==[1]*len(chunk)
        for m in range(64):
            y=[row[m] for row in res['anchor']]
            assert y==[((m^(m>>1))>>i)&1 for i in range(5)]+[m&1]
            assert sum((-1)**(t&((m^63))).bit_count() for t in range(64))==64*(m==63)
    src='\n'.join(native([(1,2),(53,146)]))+'\n'
    assert (here/'junction.obl').read_text()==src
    print('native nine, six, four and moving triangle: 6720 ordered planes, 64 route patterns')

# Independent check of normalization on the Master root.
hyper=[(6,33),(9,18),(105,106),(151,255)]
@cache
def E(a,b):return sum(B(a,v)*B(b,u) for u,v in hyper)%2
@cache
def shift(a):
    return sum(eta(i,j)^E(i,j) for i in axes for j in axes if i<j and i&a and j&a)%2
@cache
def quarter(x,y,z,c):
    i=lambda t:[B(t,v) for u,v in hyper]
    j=lambda t:[B(t,u) for u,v in hyper]
    e=lambda a,b:[r*s for r,s in zip(i(a),j(b))]
    F,G,H=i(x),i(y),j(z)
    A,C=e(x,y),e(y,z)
    D,L=e(x^y,z),e(x,y^z)
    u=sum(a*b*c for a,b,c in zip(F,G,H))
    w=(shift(x)^c)*sum(C)+sum(a*b for a,b in zip(A,C))
    w+=sum(D[i]*A[j]+L[i]*C[j] for i in range(4) for j in range(i+1,4))
    return (u+2*w)%4
def calibrate(a,b):
    def N(g,h,k):
        c=(g>>2)^((g%4==3)*eta(a,b))
        return quarter(mask(a,b,g),mask(a,b,h),mask(a,b,k),c)
    cross=lambda a,b:N(a,b,4)-N(a,4,b)+N(4,a,b)
    v=(cross(1,2)+cross(3,3)-sum(N(i,i,i) for i in [1,2,3]))%4
    w=sum(n*N(x,y,z) for n,x,y,z in bars)%4
    u=sum(n*N(x,y,z) for n,x,y,z in six)%4
    assert v==w and w%2==1
    return v,u

def independent(rows):
    pivots={}
    result=[]
    for index,x in enumerate(rows):
        while x:
            k=x.bit_length()
            if k not in pivots:
                result.append(index)
                pivots[k]=x
                break
            x^=pivots[k]
    return result

def decoder():
    assert all(E(x,y)^eta(x,y)==shift(x)^shift(y)^shift(x^y) for x,y in product(V,repeat=2))
    print('triangle, six-bar quarter readings',sorted(Counter(calibrate(*p) for p in pairs).items()))
    sing=[x for x in V if x and not q(x)]
    mon=[u for u in V if 0<u.bit_count()<=3]
    columns=[sum((x&u==u)<<i for i,x in enumerate(sing)) for u in mon]
    root=sum((quarter(x,x,x,0)//2)<<i for i,x in enumerate(sing))
    assert len(independent(columns))==83 and len(independent(columns+[root]))==84
    basis=independent(sum(((c>>j)&1)<<i for i,c in enumerate(columns+[root])) for j in range(len(sing)))
    print('84 singular reads for unpromised scalar branch',[sing[i] for i in basis])

def routes():
    # M=3. Independently sum the response to every knob on each edge.
    def response(x,y):
        return sum((-1)**((w & (x^y)).bit_count()) for w in range(4))
    def anchor(x):
        return sum((-1)**(v*(1+int(bool(x)))) for v in range(2))
    for path in product(range(4),repeat=6):
        total=anchor(path[0])
        for a,b in zip(path,path[1:]):total*=response(a,b)
        assert total==2*4**5*int(bool(path[0]) and len(set(path))==1)
    for x,y,z in product(range(1,4),repeat=3):
        assert response(x,y)*response(y,z)==16*(x==y==z)
    print('3 sources plus miss: 4096 contact histories, 27 inter-plane ties')

if __name__=='__main__':
    routes()
    check_bars()
    decoder()
    run_native()
