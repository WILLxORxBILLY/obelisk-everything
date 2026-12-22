"""Exhaustive small-alphabet tests of the actual compiler and encoder."""
from itertools import product
from random import Random
from compiler import Word, centralizer, compile_codes
from gates import GENERATORS, I, X, Y, Z, C, S, group
from frontier_check import abelian, subgroups, J, permutation_centralizer


def check_book(c, gens):
    assert all(c.conflict(g) is None for g in gens)
    for n in (1,2,3):
        codes = set()
        for word in product(S, repeat=n):
            raw = c.encode(word)
            codes.add(raw.value)
            assert c.encode(c.representative(raw)) == raw
            for s in range(1,n):
                assert c.compose(c.encode(word[:s]),c.encode(word[s:])) == raw
            for g in gens:
                for k in range(n):
                    w = word[:k]+(g[word[k]],)+word[k+1:]
                    assert c.update(raw,k,g) == c.encode(w)
        assert codes == set(range(c.count(n)))
    # Insertion at any location followed by cancellation.
    for x,y in product(product(S,repeat=2),repeat=2):
        i = (x[0]+x[1]+y[0]+y[1]) % 3
        for s in S:
            assert (c.encode(x) == c.encode(y)) == (
                c.encode(x[:i]+(s,)+x[i:]) == c.encode(y[:i]+(s,)+y[i:]))
    for g in (X,Z,I,Y,C):
        bad = c.conflict(g)
        if bad is not None:
            a,b = bad
            assert c.encode(a) == c.encode(b)
            assert c.encode((a[0],g[a[1]])) != c.encode((b[0],g[b[1]]))


def all_menus():
    G = group(GENERATORS[2])
    groups = subgroups(G)
    count = codes = 0
    for H in groups:
        if len({f[0] for f in H}) != 8:
            continue
        count += 1
        C = permutation_centralizer(H)
        assert C == set(centralizer(H))
        valid = [A for A in groups if A <= C and abelian(A)]
        opt = {A for A in valid if len(A)==max(map(len,valid))}
        compiled = compile_codes(H,required=(J,))
        assert {frozenset(c.A) for c in compiled} == opt
        codes += len(compiled)
    assert count == 29
    print('Compiler matched all',count,'transitive gate menus and all',codes,'optimal choices')


def should_fail(fn,*args):
    try:
        fn(*args)
    except ValueError:
        return
    raise AssertionError((fn,args))


def run():
    all_menus()
    for name,gens,size in [('sign',(X,Z,I,C),2),('phase',(X,Z,I),4),
                            ('Klein',(X,Z,Y),4),('regular',(X,I),8)]:
        c, = compile_codes(gens,required=[J])
        assert c.size == size
        check_book(c,gens)
        print(name, 'pair/triple sizes',c.count(2),c.count(3))
    c, = compile_codes([X,Z,I])
    for w in product(S,repeat=3):
        address = sum(((t>>2) << (2-j)) for j,t in enumerate(w))
        assert c.encode(w) == Word(3,4*address+sum(w)%4)
    assert c.conflict(C) == ((1,0),(0,1))
    should_fail(c.update,c.encode((1,0)),1,C)
    should_fail(compile_codes,[X,Z])
    should_fail(compile_codes,[(0,0,9)])
    should_fail(compile_codes,[X,Z,I,C],[I])
    should_fail(c.representative,Word(2,16))
    should_fail(c.encode,[])
    should_fail(c.encode,[8])
    # Singular update family with full reachability.
    assert centralizer(((0,0),(1,1))) == ((0,1),)
    # A 1000-factor word has no materialized product table.
    rng = Random(917)
    w = tuple(rng.randrange(8) for _ in range(1000))
    v = c.encode(w)
    assert v == c.compose(c.encode(w[:367]),c.encode(w[367:]))
    assert c.encode(c.representative(v)) == v
    assert (c.count(len(w))-1).bit_length() == 1002
    print('1000 slots: 3000 raw bits, 1002 compact bits; composition and decoding checked')
    print('PASS compiler, representatives, operations, conflicts, malformed inputs')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run without -O')
    run()
