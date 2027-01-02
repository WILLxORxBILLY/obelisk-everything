# Enacted for real: start with one thing of every meaning. A visitor z turns everything present that it is other to; results are kept.
# View, present state only: is y other to MORE THAN HALF of what is present?
import itertools, sys
def form(r):
    N=4**r; return N,[[sum(((u>>2*k)&1)*((v>>2*k+1)&1)+((u>>2*k+1)&1)*((v>>2*k)&1) for k in range(r))%2 for v in range(N)] for u in range(N)]
def visit(w,z,B): return tuple(w[s]+(w[s^z] if B[s][z] else 0) for s in range(len(w)))
def yes(w,B): 
    t=sum(w); return frozenset(y for y in range(1,len(w)) if 2*sum(w[s] for s in range(len(w)) if B[s][y])>t)
for r in (1,2,3):
    N,B=form(r); w=(1,)*N; ok=all(yes(visit(w,z,B),B)=={z} for z in range(1,N)); half=all(2*sum(B[s][y] for s in range(N))==N for y in range(1,N))
    print(f'{r} pair(s): at the start everything is a tie: {half}. After ONE visit by z, exactly z says yes: {ok}')
N,B=form(1); seen={}; fr={(1,)*N:()}
for L in range(9):
    for w,h in fr.items(): seen.setdefault(yes(w,B),h)
    fr={visit(w,z,B):h+(z,) for w,h in fr.items() for z in range(1,N)}
print('one pair: answer sets reached by visits (of 8):',len(seen),{''.join('abc'[y-1] for y in sorted(k)) or '-':''.join('abc'[z-1] for z in h) for k,h in seen.items()},'(c = a+b)')
N,B=form(2); seen={}; fr={(1,)*N:()}
for L in range(4):
    for w,h in fr.items(): seen.setdefault(yes(w,B),h)
    if L<3: fr={visit(w,z,B):h+(z,) for w,h in fr.items() for z in range(1,N)}
print('two pairs, up to 3 visits: different answer sets',len(seen))
c=dict(silent=[0,0],other=[0,0])
for y,z in itertools.permutations(range(1,N),2):
    k='other' if B[y][z] else 'silent'; q=yes(visit(visit((1,)*N,y,B),z,B),B); c[k][0]+=1; c[k][1]+=q=={y,z}
print('two different visitors: exactly those two remembered',c,'| when other, the set is',{len(yes(visit(visit((1,)*N,y,B),z,B),B)) for y,z in itertools.permutations(range(1,N),2) if B[y][z]}, 'and includes y+z:',all(y^z in yes(visit(visit((1,)*N,y,B),z,B),B) for y,z in itertools.permutations(range(1,N),2) if B[y][z]))
# every query as a present company, no order, y only compared: one thing of every meaning, plus for each yes-answer y all things other to y
import random; rnd=random.Random(1)
for r in (1,2,3):
    N,B=form(r); bad=0; sets=[frozenset(y for y in range(1,N) if m>>y&1) for m in (range(0,2**N,2) if r==1 else [rnd.getrandbits(N)&~1 for _ in range(300)])]
    for f in sets: w=[1+sum(B[s][y] for y in f) for s in range(N)]; bad+=yes(w,B)!=f
    print(f'{r} pair(s): any answer set as a company, {len(sets)} tried, {bad} failures')
