# tracker #91 review probes (starscream). Imports stepclass88 unchanged from the worktree path given as argv[1].
import sys, hashlib, math
sys.path.insert(0, sys.argv[1])
import stepclass88 as s
print('stepclass88 sha256', hashlib.sha256(open(sys.argv[1] + '/stepclass88.py', 'rb').read()).hexdigest())
P, E, St = s.Paragraph, s.Essay, s.Stand

def stand(i, look_h, writer='w', side='defender', planned=None, missing=False):
    es = []
    for j, hs in enumerate(look_h):
        ps = []
        for k, h in enumerate(hs):
            reads = [] if (missing and j == 1 and k == 0) else [(h, 0.0)]
            ps.append(P(f's{i}l{j}p{k}', reads, planned_reads=planned))
        es.append(E(f'doc{i}-{j}', f'1788-01-{10 + j:02d}', writer, side, ps))
    return St(writer, [f'c{i}'], es)

# Probe 1: (a)'s caveat is load-bearing. A strictly increasing map applied before classing
# (to paragraph means, t recomputed) changes classes; applied to nothing (the protocol's rule) it cannot.
l1 = [0.0, 0.0, 0.9, 0.0, 0.0, 0.9]; l2 = [0.4] * 6
f = lambda x: x ** 4
raw = s.class_step(*s.looks_of(stand(0, [l1, l2])), rule='B')
mapped = s.class_step(*s.looks_of(stand(0, [[f(x) for x in l1], [f(x) for x in l2]])), rule='B')
print('probe 1a (map on paragraph means, then class): raw h class', raw.h, 'delta %+.3f' % raw.delta['h'],
      '| mapped h class', mapped.h, 'delta %+.4f' % mapped.delta['h'])
# look-level map with t recomputed from mapped paragraph spread: moved -> still or sign flip
l1 = [0.80, 0.82, 0.78, 0.81, 0.79, 0.80]; l2 = [0.70, 0.72, 0.68, 0.71, 0.69, 0.70]
g = lambda x: x if x < 0.5 else 0.5 + 0.01 * (x - 0.5)   # strictly increasing, flat above 0.5
r = s.class_step(*s.looks_of(stand(1, [l1, l2])), rule='B')
m = s.class_step(*s.looks_of(stand(1, [[g(x) for x in l1], [g(x) for x in l2]])), rule='B')
print('probe 1b: raw h class', r.h, '| flat-top-mapped h class', m.h, '(classed moved on the reader scale, still after the map: the one-step floor and bands are scale-bound)')

# Probe 2: a run cut by a cap with >= 90% of windows complete. stepclass88 alone computes a verdict on the
# survivors; only the wrapper can enforce PROTOCOL §6 "a call cap ... ends the check INCOMPLETE".
stands = [stand(i, [[0.5, 0.52, 0.48], [0.3, 0.32, 0.28]], planned=1, missing=(i == 19)) for i in range(20)]
res = s.direction_check(stands, 'probe', rule='B', jitter_complete=True)
print('probe 2: complete', res['W_complete'], 'of', res['W_all'], '-> verdict', res['verdict'].name,
      '(not INCOMPLETE: a cap stop must be enforced by verdict.py)')
