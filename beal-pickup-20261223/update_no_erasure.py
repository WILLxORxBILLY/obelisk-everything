"""Can 'kept positive comparisons' be replaced by 'erase nothing'?  Same 16 grammar-built updates as
update_from_grammar.py, F(x) = a(q,x) x + b(q,x) q, a, b in {0, 1, B, 1+B}.  Test instead:
  (E) erase nothing: F is one-to-one on profiles for every actor (F15 with the whole profile as the
      required target: no two profiles merged);
  (N) neither stays neither (F6)."""
exec(open('update_from_grammar.py').read().split('names = ')[0])
names = ["0", "1", "B", "1+B"]
for m in (1, 2, 3):
    N, B = space(m)
    coef = [lambda q, x: 0, lambda q, x: 1, lambda q, x: B(q, x), lambda q, x: 1 ^ B(q, x)]
    out = []
    for ia in range(4):
        for ib in range(4):
            F = lambda q, x: (x if coef[ia](q, x) else 0) ^ (q if coef[ib](q, x) else 0)
            inj = all(len({F(q, x) for x in range(N)}) == N for q in range(1, N))
            zero = all(F(q, 0) == 0 for q in range(1, N))
            keeps = all(B(F(q, x), F(q, y)) for q in range(1, N) for x in range(N) for y in range(N) if B(x, y))
            if inj: out.append((f"a={names[ia]},b={names[ib]}", "neither kept" if zero else "moves neither", "keeps comparisons" if keeps else "breaks comparisons"))
    print(f"N = {N}: one-to-one updates: {out}")
