"""Two consecutive private erasures. Operate on the original signed bank."""
from fractions import Fraction as F
from collections import Counter
import sys
from bank import here, axes, B, q, V, actors, eta, span, profile
from calibration import pairs, J
from occurrence import rpc
import lift
assert __debug__

A=span([u for u,v in pairs])
C=span([v for u,v in pairs])

def make():
    # Charged synthesis, followed by blocks for all residual sizes 1,..,15.
    pre=lift.make()
    rows=[(0,0)]+[(a,c) for a in A[1:] for c in C[:15]]
    lines=['case front = ['+', '.join(f'g{a}' for a,c in rows)+']',
           'case back = ['+', '.join(f'g{c}' for a,c in rows)+']']
    for x in axes:
        lines+= [f'read tag{x} = other(compare(g{x}, front), compare(g{x}, back))']
    def panel(z=0):return '['+', '.join('tag'+str(x) for x in axes if x!=z)+']'
    lines+=['read location = '+str(list(range(len(rows)))),
            'read block = '+str([0]+[1]*(len(rows)-1)),
            f'prove covers({panel()}, location)',f'prove covers({panel()}, block)']
    lines +=[f'refute covers({panel(x)}, location)' for x in axes]
    # All 256 polar coefficients of masking one handle.
    return pre+'\n'.join(lines)+'\n'

def replay(exe):
    src=here/'erase.obl'
    assert src.read_text()==make()
    r=rpc(exe,src)
    assert len(r['judgments'])==23
    v=r['values']
    inv={profile(a):a for a in V}
    def value(prefix,i):
        return inv[sum(x*v[prefix+str(x)][i] for x in axes)]
    M=rpc(exe,here/'balanced.obl')['values']
    rows=[M['m'+str(x)] for x in V]
    assert all(rows[x][y]==B(x,y) for x in V for y in V)
    offsets=[(value('l',i),value('r',i)) for i in V]
    assert all(a in actors and b in actors and a^b==i for i,(a,b) in enumerate(offsets))
    # Characters obtained from the two actually issued charged masks.
    chi=[[1-2*(rows[a][x]^rows[b][x]) for x in V] for a,b in offsets]
    marginal=list(map(sum,zip(*chi)))
    assert marginal==[256]+[0]*255
    assert all(marginal[x]*marginal[y]==65536*int(x==y==0) for x in V for y in V)
    # Reusing the first choice gives 256 surviving two-site characters.
    assert all(sum(u*w for u,w in zip(chi[x],chi[y]))==256*int(x==y)
               for x in V for y in V)
    print('native masks: 23 judgments, 256 charged decompositions, 65536 product characters')
    print('surviving grade pairs, independent 1, reused 256')
    assert all(not q(a) for a in A+C) and set(A)&set(C)=={0}
    for i,a in enumerate(A[1:]):
        for j,c in enumerate(C[:15]):
            assert value('tag',1+15*i+j)==a^c
            for k,(l,s) in enumerate(J[c]):
                z,w=J[a][l]
                assert J[a^c][k]==(z,w*s*(-1)**eta(a,c))
    return [[value('tag',1+15*i+j) for j in range(15)] for i in range(15)]

def extra(tags):
    # DFT block factors as two unitary diagonals and a normalized Fourier
    # matrix. For every nontrivial row difference the exponent counts are
    # constant along its cyclic subgroup, giving zero by geometric summation.
    for r in range(1,16):
        for a in range(1,r):
            freq=Counter((a*j)%r for j in range(r))
            assert len(freq)>1 and len(set(freq.values()))==1
        support={tags[i][j] for i in range(r) for j in range(r)}
        assert len(support)==r*r and 0 not in support
        # E coefficient norms: 16 copies of the identity block, r²
        # distinct orthogonal traceless tags with squared weight 1/r.
        weights=[F(16,16+r)]+[F(1,r*(16+r))]*len(support)
        assert sum(weights)==1 and sum(x*x for x in weights)==F(257,(16+r)**2)
        assert all(sum(int(k==j)*s for k,(j,s) in enumerate(J[x]))==0 for x in support)
    print('m=17..31, all sharp residual constructions, endpoints',F(257,289),F(257,961))

def test():
    # U=c I + i s SWAP. Matrix units E_ij in transfer through I/16.
    # Include the two cross terms individually; they cancel.
    d=16
    for c,s in [(F(1),F(0)),(F(3,5),F(4,5)),(F(5,13),F(12,13)),(F(0),F(1))]:
        assert c*c+s*s==1
        # Each row/column (a,b) of U is keyed by the pair of input wires.
        columns={}
        for a in range(d):
            for b in range(d):
                columns[a,b]=[((a,b),c,0),((b,a),0,-s)]
        trace=power=0
        for i in range(d):
            for j in range(d):
                real=Counter()
                imag=Counter()
                for a in range(d):
                    for (x,b),u,v in columns[a,i]:
                        for (y,k),w,z in columns[a,j]:
                            if x==y:
                                real[b,k]+=(u*w+v*z)/d
                                imag[b,k]+=(v*w-u*z)/d
                assert not any(imag.values())
                assert all(h==c*c*int((b,k)==(i,j))+s*s*int(i==j and b==k)/d for (b,k),h in real.items())
                trace+=real[i,j]
                power+=sum(h*h for h in real.values())
        f,p=trace/256,power/256
        assert trace==1+255*c*c and (256*f-1)**2==255*(256*p-1)
        print('partial exchange',c,'pass',f,'overlap',p)
    # Complete erasure at either side of a channel on m dimensions.
    for m in range(1,17):
        assert F(m*m,256)==F(m,16)**2
    assert F(225,256)<1 and F(257,289)<1

if __name__=='__main__':
    extra(replay(sys.argv[1]))
    test()
