"""Coherent subsystem locator. Exact integer replay, including the native verdicts."""
from collections import Counter
from functools import reduce
from operator import xor
import sys
from bank import V,axes,B,actors,q,eta,here,span
from occurrence import rpc

assert __debug__
names=['R','H','C']
t=39
menus=[actors,[x for x in V if q(x)^B(x,t)],list(V)[1:]]
bases=[[6,9,105,151],[9,105,151,6,33],axes]
assert list(map(len,menus))==[120,136,255]
assert q(t) and t==6^33
assert {1,2,3}<=set(menus[1]) and B(1,2)
def make():
    text=(here/'native-bank.obl').read_text().split('case bank =')[0]
    lines=[]
    for h,masks,menu in zip(names,bases,menus):
        domain=[0]+menu
        lines.append(f'case set{h} = ['+', '.join(f'g{x}' for x in domain)+']')
        lines.append(f'read origin{h} = '+str([0]+[1]*len(menu)))
        for a in masks:
            lines.append(f'read test{h}x{a} = compare(g{a}, set{h})')
        def panel(drop):
            return '['+', '.join(f'test{h}x{a}' for a in masks if a!=drop)+']'
        lines.append(f'prove covers({panel(0)}, origin{h})')
        for a in masks:
            lines.append(f'refute covers({panel(a)}, origin{h})')
    # Hot 1,2. Bare before/after labels of a compensated replacement agree.
    # The two handles refer to one object, or to distinct objects.
    lines+=['case crossed = [g2, g0]','read central = compare(g1, crossed)',
            'read unchanged = [0, 0]','read split = [0, 1]',
            'refute covers(unchanged, split)','prove covers(central, split)']
    return text+'\n'.join(lines)+'\n'

def product(a,b,width):
    # Linear finite-geometric spreads, fully tested below. Polynomial-basis shift.
    top=1<<width
    modulus={4:19,5:37,6:67,8:285}[width]
    z=0
    for _ in range(width):
        if b&1:z^=a
        b>>=1
        a<<=1
        if a>=top:a^=modulus
    return z

def images(h,n):
    m=len(bases[h])
    width=max(m,(n-1).bit_length())
    if n<=2**m+1:width=m
    if n==1:return [[1<<i for i in range(m)]],m
    assert width in (4,5,6,8) and n<=2**width+(m==width)
    columns=[]
    for j in range(n):
        columns.append([(1<<i)|(product(j,1<<i,width)<<m) if j<2**width
                        else 1<<(m+i) for i in range(m)])
    return columns,m+width

def apply(cols,x):
    return reduce(xor,(w for i,w in enumerate(cols) if x>>i&1),0)

def physical(cols,k,basis):
    return [reduce(xor,(a for a,c in zip(basis,cols) if c>>i&1),0) for i in range(k)]

def tests(exe):
    path=here/'locator.obl'
    assert path.read_text()==make()
    r=rpc(exe,path)
    out=r['values']
    assert len(r['judgments'])==22 and out['central']==[1,0]
    # Authenticate against the production table, including all 256 cases.
    bank=rpc(exe,here/'native-bank.obl')['values']
    assert bank['whole']['is_reversible']
    assert set(actors)=={x for x in V if q(x)}
    assert {x^y for x in actors for y in actors}==set(V)
    for h,(name,basis,menu) in enumerate(zip(names,bases,menus)):
        coords=outcodes(name,basis,menu,out)
        m=len(basis)
        assert set(coords.values())==set(range(1,1<<m))
        assert all(coords[x]==sum(B(a,x)<<i for i,a in enumerate(basis)) for x in menu)
        assert len({i^j for i in menu for j in menu})==256
        for x in menu:
            # For H, multiply each real symmetric J by i. Check the square
            # and commutation with J_39 K on all permitted representatives.
            if h==1:
                phase=1-q(x)
                assert (q(x)^phase)==1 and phase==B(x,t)
        print(name,'directions',len(menu),'probe basis',basis,'fiber spectrum',sorted(Counter(Counter(coords.values()).values()).items()))
        for n in sorted(set([1,17,63,(1<<m)+1])):
            cols,k=images(h,n)
            owners={0:-1}
            gates=0
            for j,col in enumerate(cols):
                probes=physical(col,k,basis)
                gates+=sum(a!=0 for a in probes)
                assert len(span(col))==1<<m
                for x,y in coords.items():
                    z=apply(col,y)
                    assert z==sum(B(a,x)<<i for i,a in enumerate(probes))
                    assert owners.setdefault(z,j)==j
            assert len(owners)==1+n*((1<<m)-1)
            lower=max(len(owners),2**16 if h==2 and n>=2 else 1)
            assert k==(lower-1).bit_length()
            print(name,'sites',n,'occupied incl idle',len(owners),'qubits',k,'one-way controlled grades',gates)
    assert sum(B(a,x) for a in actors for x in actors)==6720
    print('original hot 1,2,3 and all 6720 ordered rotations give the obstruction')
    assert all(q(a^b) for a in actors for b in actors if B(a,b))

def outcodes(name,basis,menu,out):
    return {x:sum(out[f'test{name}x{a}'][j]<<i for i,a in enumerate(basis))
            for j,x in enumerate(menu,1)}

if __name__=='__main__':tests(sys.argv[1])
