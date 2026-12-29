"""Start from raw switch decisions, enumerate maps, then minimize the movement trace."""
from itertools import combinations, product
from collections import deque

def half(x, y):
    return tuple(x[i] ^ y[i-1] ^ y[(i+1)%3] for i in range(3))

def raw(s, a):
    x, y = s[:3], s[3:]
    t = half(x, y)
    return t + half(y, t if a == 'R' else x)

def pat(x):
    return (x[0]^x[1]) + 2*(x[0]^x[2])

def label(s):
    return pat(s[:3]), pat(s[3:])

def rank(s):
    return min(2, len(set(s)-{0}))

def profile(s):
    return tuple((s[i],s[i+3]) != (s[j],s[j+3]) for i,j in combinations(range(3),2))

S = list(product(range(2), repeat=6))
Y = {label(x) for x in S}
F = {(0,0)}
for s in S:
    x, y = label(s)
    for a in 'CR':
        r = raw(s,a)
        assert label(r) == (x^y, x if a == 'R' else x^y)
        assert (s != r) == bool(rank((x,y)))
        assert all(sum(s[i:i+3])%2 == sum(r[i:i+3])%2 for i in (0,3))
        if rank((x,y)) == 1 and r != raw(r,'R'):
            assert profile(s) == profile(r)
        if r == raw(r,'R'):
            assert profile(r) == (False,False,False)
    assert raw(raw(raw(s,'R'),'R'),'R') == s
    assert label(raw(raw(s,'C'),'C')) in F

# Close all transformations on the full 64, retaining shortest representative words.
todo = deque([('',tuple(S))])
maps = {}
while todo:
    w, f = todo.popleft()
    if f in maps: continue
    maps[f] = w
    for a in 'CR':
        todo.append((w+a,tuple(raw(t,a) for t in f)))
A = {w:{label(s):label(t) for s,t in zip(S,f)} for f,w in maps.items()}
assert len(A)==13 and all(all(A[w][label(s)] == label(t) for s,t in zip(S,f))
                          for f,w in maps.items())
b = (1,2)
reach = {a[b] for a in A.values()}
assert len(reach)==13 and all(x in reach for x in Y if rank(x)<2)

def classes(values):
    return {x:sorted(set(values.values())).index(v) for x,v in values.items()}

q = classes({x:A['R'][x]!=x for x in Y})
while True:
    r = classes({x:(q[x],q[A['C'][x]],q[A['R'][x]]) for x in Y})
    if len(set(q.values())) == len(set(r.values())): break
    q = r
assert len(set(q.values()))==5
assert all((q[A['C'][x]] != q[A['RCR'][x]]) == (x not in F) for x in Y)
print('raw',len(S),'maps',list(A),'reachable',len(reach),'movement classes',len(set(q.values())))

for name, obs in [('columns',dict(zip(Y,Y))),('movement futures',q)]:
    pairs = [(a,c) for a,c in combinations(A,2) if obs[A[a][b]] != obs[A[c][b]]]
    safe = {frozenset((a,c)) for a,c in pairs if
            all(obs[A[a][s]] != obs[A[c][s]] for s in reach-F)}
    cliques = [sum(all(frozenset(p) in safe for p in combinations(g,2))
                   for g in combinations(A,n)) for n in range(2,6)]
    collision = {''}
    while True:
        more = {v for v in A if any(frozenset((v,u)) not in safe for u in collision)}
        if more <= collision: break
        collision |= more
    assert len(collision)==len(A)
    print(name,'initial pairs',len(pairs),'surviving sets of size 2,3,4,5',cliques)
    if name=='columns':
        assert all((frozenset((a,c)) in safe) ==
                   (rank(tuple(k^l for k,l in zip(A[a][b],A[c][b]))) == 2)
                   for a,c in pairs)
