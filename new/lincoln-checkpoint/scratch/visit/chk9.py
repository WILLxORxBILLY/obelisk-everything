# my own check of the main points of audit 9
import itertools, random
exec(open('/tmp/claude-0/s/717049487620/scratchpad/visit/visit.py').read().split("for r in (1,2,3):")[0])
def act(w,p,B): u,v=p; w=list(w); w[u^v]+=B[u][v]; return tuple(w)
N,B=form(1); s=(1,)*N; nm=lambda Y:''.join('-abc'[y] for y in sorted(Y)) or 'none'
print('N4: a turns b ->',nm(yes(act(s,(1,2),B),B)),'| a turns c ->',nm(yes(act(s,(1,3),B),B)),'| both ->',nm(yes(act(act(s,(1,2),B),(1,3),B),B)))
def every(w,B):                                     # the law of decisions 1,3,4 (read as P2): every positive ordered pair of present things, results kept
    n=len(w); o=list(w)
    for u in range(n):
        for v in range(n):
            if B[u][v]: o[u^v]+=w[u]*w[v]
    return tuple(o)
for r in (1,2,3):
    N,B=form(r); w=(1,)*N; out=[]
    for k in range(4 if r<3 else 3): w=every(w,B); out.append(len(yes(w,B)))
    print(f'{r} pair(s): every positive pair performed from the full start; how many y say yes after each round: {out} of {N-1}')
N,B=form(1); bad=0; tot=0                             # one more full round after the chosen acts
for m in range(0,16,2):
    Y={y for y in range(1,4) if m>>y&1}; w=[1+sum(B[t][y] for y in Y) for t in range(4)]; tot+=1; bad+=yes(every(tuple(w),B),B)!=Y
print('one pair: after one more round the view is right for',tot-bad,'of',tot)
rnd=random.Random(3); flips=n=0                       # asking y as a real act that is kept: y turns everything it is other to
for r in (1,2):
    N,B=form(r)
    for _ in range(300):
        Y={y for y in range(1,N) if rnd.random()<.4}; w=tuple(1+sum(B[t][y] for y in Y) for t in range(N)); y=rnd.choice([y for y in range(1,N) if y not in Y] or [0])
        if y: n+=1; flips+=y in yes(visit(w,y,B),B)
print('a "no" asked by a real, kept act: becomes "yes" next time in',flips,'of',n)
# plain reading "a" with one act on two pairs
N,B=form(2); s=(1,)*N; print('two pairs, plain reading of c with ONE act:',all(any(yes(act(s,(u,v),B),B)=={y for y in range(N) if B[c][y]} for u in range(N) for v in range(N) if B[u][v]) for c in range(1,N)))
