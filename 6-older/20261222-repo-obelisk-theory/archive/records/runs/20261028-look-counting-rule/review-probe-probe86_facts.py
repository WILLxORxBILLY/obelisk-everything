# tracker #86 review probe (starscream): F21 in the shown-only drop; essays written inside the silences.
import sys, io, contextlib
src = open(sys.argv[2]).read(); g = {'__name__': 'lib'}; sys.argv = [sys.argv[0], sys.argv[1]]
with contextlib.redirect_stdout(io.StringIO()): exec(src, g)
build, w1, w2, ess, docs = (g[x] for x in 'build w1 w2 ess docs'.split())
A = build('unit', w1); B = build('unit', w1, shown_only=True)
k = [x for x in A if x[1] == 'const-p025' and 'hamilton' in x[0]][0]
print('taxing W1', [(e, str(ess[e])) for e in A[k][1]]); print('dropped in shown-only', sorted(set(A[k][1]) - set(B[k][1])))
def inside(key, Sd, wf):
    ds, es = Sd[key]; a, b = ds[0], ds[1]; who = wf(docs[es[0]])
    n1 = sum(1 for e, d in ess.items() if a < d < b and w1(docs[e]) == w1(docs[es[0]]))
    n2 = sum(1 for e, d in ess.items() if a < d < b and w2(docs[e]) == w2(docs[es[0]]))
    print(key, es[0], str(a), '->', str(b), (b - a).days, 'days; same writer W1', n1, 'W2', n2)
inside([x for x in A if x[1] == 'const-p004' and 'madison' in x[0]][0], A, w1)
S2 = build('section', w1); inside(('brutus', 'Article I, Section 8'), S2, w1)
