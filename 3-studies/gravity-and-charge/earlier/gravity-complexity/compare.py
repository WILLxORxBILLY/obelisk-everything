"""Exact calibrated comparison for all ordered two-variable 3CNFs up to two clauses."""
from fractions import Fraction as F
from itertools import product
from switch import compile_formula, coloring
from emit import arm, arms


def compare(g, colors, i, j):
    # Convert each edge to a triple by filling its third color.
    m = sum(map(len,g.adj))//2
    assert sum(len(a) for a in g.adj)+m == 3*m
    for x, neighbors in enumerate(g.adj):
        for y in neighbors:
            assert colors[x] != colors[y]
    # Exact basis 1, omega with omega² + omega + 1 = 0.
    roots = [(1,0),(0,1),(-1,-1)]
    a,b = (r-s for r,s in zip(roots[colors[i]],roots[colors[j]]))
    gain = a*a-a*b+b*b
    px,py = (F(len(g.adj[k]),3*m) for k in [i,j])
    click = px*py*gain/2
    assert 0 <= click <= 1
    # Click controls the actual ±1 port. Keep all trials, including silence.
    base = (0,1,0,0)
    signs = [arm(S,base) for S in arms]
    matrix = [(1-click/6)*x + (click/12)*(u+v) for x,u,v in zip(base,*signs)]
    top,bottom,p,w = matrix
    det = top*bottom-p*p-w*w
    assert det == click/6
    raw = 12*det**2
    normalized = raw*(2/(px*py))**2
    assert normalized == 12*F(gain,6)**2
    if colors[i] == colors[j]:
        assert raw == 0
    else:
        assert raw >= F(1,3*36*m**4)
    return normalized,click,raw


def main():
    literals = tuple(product(range(2), (False,True)))
    clauses = tuple(product(literals,repeat=3))
    counts = [0,0]
    first = set()
    for length in range(3):
        for formula in product(clauses,repeat=length):
            valid = any(all(any(v[i] ^ neg for i,neg in c) for c in formula)
                        for v in product([False,True],repeat=2))
            g,palette,(s,bar),_ = compile_formula(formula)
            g.check()
            allowed = set()
            for bit in (0,1):
                pins = list(zip(palette,range(3)))+[(s,bit)]
                answer = coloring(g,pins)
                if answer is None:
                    assert bit and not valid
                    continue
                result,prob,raw = compare(g,answer,palette[0],bar)
                assert result == 3*(1-bit)
                allowed.add(result)
                if (valid,bit) not in first:
                    print('SAT',valid,'switch',bit,'click',prob,'raw I',raw,'calibrated I',result)
                    first.add((valid,bit))
            assert allowed == ({0,3} if valid else {3})
            counts[valid] += 1
    assert counts == [4,4157]
    print('4161 formulas, 8322 pinned coloring queries. Always positive:',counts[0],
          'Zero also attainable:',counts[1])
    print('All exact phase comparisons passed.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable Python assertions')
    main()
