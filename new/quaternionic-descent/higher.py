"""Mixed-cochain obstruction and common-frame positive controls, in the original bank."""
from itertools import product
from random import Random
import sys
from bank import here, V, B as polar, q, eta, axes, actors, planes, settings, span
from subgroup import check, generators, common, trans
from cycle import bars, mask, mul, program, xor, execute, pairs


def F(a,b,c):
    return eta(c,a&b)


def native_panel(ps):
    # Run the ordinary native beta test plus the four mixed characters
    # on each actual quaternion plane, via native comparison of its generators.
    code = program(ps)
    for g in range(4):
        for i in axes:
            code.append(f'read row{g}b{i} = compare(g{i}, c{g})')
        for t in range(2):
            code.append(f'read ch{t}v{g} = '+xor([
                f'change(x{2-t}b{i}, row{g}b{i})' for i in axes]))
    for i,j in product(range(2),repeat=2):
        code.append(f'read mix{i}{j} = '+xor([
            f'change(change(ch{i}v{g%4}, ch{i}v{h%4}), ch{j}v{k%4})'
            for _,g,h,k in bars]))
    code.append('read control = other(mix01, mix10)')
    code.append('prove force(control, 0, holonomy, 1)')
    return code


def check_native():
    assert len(sys.argv) == 2
    for n in range(0,len(pairs),420):
        ps = pairs[n:n+420]
        vals = execute(native_panel(ps))
        for i,j in product(range(2),repeat=2):
            assert vals[f'mix{i}{j}']==[i^j]*len(ps)
        assert vals['holonomy']==[1]*len(ps)
    print('native mixed holonomy matrix mod 2 on',len(pairs),'ordered generators')


def Q_mul(g,h):
    """Product on the order-eight signed group, via native ordered labels."""
    return g^h^(eta(g&255,h&255)<<8)


def check_local():
    def bit(g,i):
        return (g>>i)&1
    M = [[sum(n*bit(g,i)*bit(h,i)*bit(k,j) for n,g,h,k in bars)
          for j in range(2)] for i in range(2)]
    assert M == [[0,-3],[1,0]]
    assert all(sum(u*v for u,v in zip((a,b,b,a),M[0]+M[1]))%2 == 0
               for a,b in product(range(2),repeat=2))
    for a,b in pairs:
        p = [mask(a,b,g) ^ (((g>>2)^((g&3==3)*eta(a,b)))<<8) for g in range(8)]
        assert len(set(p)) == 8
        assert all(Q_mul(p[g],p[h]) == p[mul(g,h)] for g,h in product(range(8),repeat=2))
        assert trans(a^b,a)==b and trans(a^b,b)==a
        assert sum(n*F(p[g]&255,p[h]&255,p[k]&255) for n,g,h,k in bars)%2 == 1
    assert 167 in settings and 53 in settings and trans(167,53)==146
    print('nine-bar mixed numerator matrix',M,'ordered axis exchanges',len(pairs))


def check_single_turn():
    # Three bits describe diag((-1)^x,(-1)^y) S^s with S the swap.
    D = range(8)
    def m(g,h):
        return g^((((h&1)<<1)|((h&2)>>1)|(h&4)) if g&4 else h)
    def sign(g):
        return (-1)**g.bit_count()
    def n(g):
        return [0,1,3,2][g&3]
    def carry(g,h):
        return (n(g)+sign(g)*n(h)-n(m(g,h)))//4
    def W(g,h,k):
        return n(g)*sign(g)*carry(h,k)
    for g,h in product(D,repeat=2):
        assert n(g)+sign(g)*n(h)-n(m(g,h)) == 4*carry(g,h)
        assert sign(m(g,h))==sign(g)*sign(h)
    for g,h,k,l in product(D,repeat=4):
        assert (W(h,k,l)-W(m(g,h),k,l)+W(g,m(h,k),l)-
                W(g,h,m(k,l))+W(g,h,k))%4 == 0
    def cap(i,j):
        return 2*(i>>1)*(j&1)
    for i,j,k in product(range(4),repeat=3):
        assert (cap(j,k)-cap((i+j)%4,k)+cap(i,(j+k)%4)-cap(i,j)
                -W(3*(i%2),3*(j%2),3*(k%2)))%4 == 0
    for a in actors:
        u = next(v for v in V if not q(v) and trans(a,v)!=v)
        v = a^u
        assert not q(v)
        for g in V:
            x,y = polar(g,v),polar(g,u)
            r = g^(u*x)^(v*y)
            assert not polar(r,u) and not polar(r,v)
            assert trans(a,g) == r^(v*x)^(u*y)
            d = x+2*y
            assert (W(d,d,d)+2*F(r,r,r))%4 == 2*q(g)
    print('single-turn quarter cocycle, cyclic cap and all',len(actors)*len(V),'axis tests')


def check_reference():
    maps = generators(1)
    lifts = check(maps)
    assert isinstance(lifts,list)
    seed, reps, table = common(lifts)
    # Every signed lift tested here actually fixes the seed, including signs.
    signed = [a^((seed>>a&1)<<8) for a in V if a and not q(a)]
    assert all({m[a] for a in signed}==set(signed) for m in lifts)
    for v in (1,6):
        orbit = [v]
        seen = set(orbit)
        for u in orbit:
            for m in maps.values():
                if m[u] not in seen:
                    seen.add(m[u])
                    orbit.append(m[u])
        assert seen == {w for w in V if w and q(w)==q(v)}
        assert set(span(orbit))==set(V)
    a,b = 1,2
    for i in (27,29,252):
        a,b = maps[i][a],maps[i][b]
    assert (a,b)==(2,1)
    print('seed stabilizer orbits 120,135 and exchange 27,29,252 verified')

    for i in range(len(reps)):
        images = {table[i,t][0] for t in actors}
        assert i not in images and len(images) == len(actors)
    # Distinct images under involutions rule out fixed points of all distinct
    # two-turn grade products. Work one full independent silent menu as well.
    roster = (1,7,8,97)
    duals = (164,33,231,156)
    for i,j in product(range(4),repeat=2):
        a,u = roster[i],duals[i]
        assert q(a) and not q(u) and not q(u^a)
        assert not polar(a,roster[j]) and not polar(u,duals[j])
        assert polar(u,roster[j]) == (i==j)
    fixed = 0
    A = span(roster)
    for i in range(len(reps)):
        j,r = i,0
        for t in roster:
            j,d = table[j,t]
            r = trans(t,r)^d
        if j==i:
            fixed+=1
            assert all(polar(r,t) for t in roster)
            for b in A:
                # The nonidentity coset has orientation zero, with four odd
                # exponents. The sum character is a half there, possibly zero.
                ns = [[0,1,3,2][polar(r^b,t^u)+2*polar(r^b,u)] for t,u in zip(roster,duals)]
                assert all(n%2 for n in ns) and sum(ns)%2==0
                assert sum(polar(b,u) for u in duals)%2==q(b)
    assert fixed==16
    print('one- and two-turn orbit tests',len(reps)*len(actors),
          'four-turn fixed K-orbits',fixed,'for',roster)
    # Test the K-only primitive on every 2-plane input, including all
    # combinations of frame, three grades and three inner characters.
    p = planes[0]
    for r,a,b,c,u,v,w in product((0,)+p,repeat=7):
        def J(r,a,u,b):
            return F(r,a^u,b)^F(a,u,b)
        lhs = J(r^a^u,b,v,c)^J(r,a^b,u^v,c)^J(r,a,u,b^c)^J(r,a,u,b)
        assert lhs == F(a,b,c)^F(u,v,c)

    # Full action control. Words list the automorphisms as products e1 e2 ...,
    # so act on the left in reverse order. Right transport starts at e1^-1.
    def image(e,b):
        for t in reversed(e):
            b = trans(t,b)
        return b
    def shift(x,d):
        return x[0],x[1]^d
    def advance(x,A):
        d,e = A
        i,r = shift(x,d)
        for t in e:
            # S_t squared is translation by t, hence S_t^-1 = chi_t S_t.
            i,z = table[i,t]
            r = trans(t,r)^z^t
        return i,r
    def prod(A,B):
        a,e = A
        b,f = B
        return a^image(e,b), e+f
    def junc(x,A,B):
        a,e = A
        return F(x[1],a,image(e,B[0]))
    def lam(e,x,b,c):
        y = advance(x,(0,e))
        return F(y[1],b,c)^F(x[1],image(e,b),image(e,c))
    def omega(x,A,B,C):
        a,e = A
        b,f = B
        c,_ = C
        return F(a,image(e,b),image(e+f,c))^lam(e,shift(x,a),b,image(f,c))
    rng = Random(20270102)
    for i,t in sorted(table):
        x = (i,rng.randrange(256))
        e = (t,)
        f = (rng.choice(actors),)
        A,B,C,D = [(rng.randrange(256),word) for word in (e,f,e+f,())]
        y = advance(x,A)
        assert advance(y,B)==advance(x,prod(A,B))
        assert (junc(y,B,C)^junc(x,prod(A,B),C)^junc(x,A,prod(B,C))
                ^junc(x,A,B)) == omega(x,A,B,C)
        assert (omega(y,B,C,D)^omega(x,prod(A,B),C,D)^omega(x,A,prod(B,C),D)
                ^omega(x,A,B,prod(C,D))^omega(x,A,B,C))==0
        b,c = B[0],C[0]
        assert lam(e+f,x,b,c)==lam(f,advance(x,(0,e)),b,c)^lam(e,x,image(f,b),image(f,c))
    print('inner-only solutions',4**7,'controlled pentagon samples',len(table))
    # Concrete variation at a fixed representative, for each charged turn.
    for t in actors:
        assert any(F(trans(t,d),b,c)^F(d,trans(t,b),trans(t,c))
                   for d,b,c in product(axes,repeat=3))
    print('all',len(actors),'charged letters have explicit within-orbit variation')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Use assertions')
    assert (here/'higher.obl').read_text() == '\n'.join(native_panel([(1,2),(53,146)]))+'\n'
    check_local()
    check_single_turn()
    check_reference()
    if len(sys.argv)>1:
        check_native()
