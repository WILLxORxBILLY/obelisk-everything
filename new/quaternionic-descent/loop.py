"""Three-frame closure, all ordered hot edges, calibrated and uncalibrated."""
import sys
from fractions import Fraction as F
from bank import axes, B, q, eta, V, here, actors
from occurrence import rpc

assert __debug__

def make():
    # Signed path J1 J2 (+/- J_w), w=3^t. Evaluate triangular product
    # by the unique comparison row representing eta(3,-).
    out=(here/'native-bank.obl').read_text().split('case bank =')[0]
    h=next(x for x in V if all(B(x,b)==eta(3,b) for b in axes))
    T=list(V)*2
    lines=['case last = ['+', '.join('g'+str(3^t) for t in T)+']',
           'read minus = '+str([0]*256+[1]*256),
           f'read carry = compare(g{h}, last)',
           'read spin = other(minus, carry)',
           'read unit = '+str([int(t==0 and eta(3,3^t)==i//256) for i,t in enumerate(T)]),
           'read address = '+str(T)]
    for a in axes:
        lines+= [f'read edge{a} = compare(g{a}, last)']
        if B(3,a):
            lines+=[f'read parity{a} = other(edge{a}, '+str([1]*512)+')']
        else:lines+=[f'read parity{a} = other(edge{a}, other(minus, minus))']
    names=[f'parity{a}' for a in axes]
    def panel(x):return '['+', '.join(x)+']'
    lines+=[f'prove covers({panel(names)}, address)',f'refute covers({panel(names)}, unit)']
    names+=['spin']
    lines+=[f'prove covers({panel(names)}, unit)']
    lines+=[f'refute covers({panel([n for n in names if n!=k])}, unit)' for k in names]
    return out+'\n'.join(lines)+'\n'

def check(exe):
    path=here/'loop.obl'
    assert path.read_text()==make()
    r=rpc(exe,path)
    v=r['values']
    assert len(r['judgments'])==12
    assert eta(1,2)==0
    for i in range(512):
        t=i%256
        assert v['spin'][i]==(i//256)^eta(3,3^t)
        assert all(v[f'parity{a}'][i]==B(t,a) for a in axes)
    # Both lifts at every hot ordered pair give opposite center, same address.
    # Check actual word multiplication in the signed real representation.
    from calibration import J
    count=0
    for x in actors:
        for y in actors:
            if B(x,y):
                count+=1
                for k,(j,s) in enumerate(J[x^y]):
                    j,u=J[y][j]
                    j,w=J[x][j]
                    assert j==k and s*u*w==-(-1)**eta(x,y)
    assert count==6720
    print('512 signed paths, all 9 verdict deletions, 6720 exact hot triangles')
    # cos(pi/6)=sqrt(3)/2. Powers of the actual skew direction in
    # the ring Q[sqrt(3)] represented by signed integer pairs, scale 2^k.
    def add(x,y):return x[0]+y[0],x[1]+y[1]
    def mul(x,y):return x[0]*y[0]+3*x[1]*y[1],x[0]*y[1]+x[1]*y[0]
    def power(a,b,n):
        r,s=(1,0),(0,0)
        for _ in range(n):
            r,s=add(mul(r,a),mul(s,(-b[0],-b[1]))),add(mul(s,a),mul(r,b))
        return r,s
    assert power((0,1),(1,0),3)==((0,0),(8,0))
    assert power((1,0),(0,1),3)==((-8,0),(0,0))
    assert q(1) and not B(39,1)
    # Across the 3 links use U,U,-J1 U. Original grade labels 0,0,1.
    for x in V:
        aligned=F(3,4)+F(1,4)*(-1)**B(x,1)
        assert aligned==[1,F(1,2)][B(x,1)]
    assert F(3,4)**2+F(1,4)**2==F(5,8)
    # For each t!=0 all 8 probes certify the loop or a dual witness is missing.
    assert all(sum(B(x,t) for x in axes) for t in V if t)
    print('triangle threshold 5/8, atom 3/4, exact Q[sqrt(3)] grade and spin endpoints')

if __name__=='__main__':check(sys.argv[1])
