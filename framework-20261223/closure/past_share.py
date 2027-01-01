"""Share of meanings in the past of a thing (its parts, with itself), two linked pairs. No clock, no order rule.
Things are made by rounds only to list them; a thing's past does not depend on that listing."""
import random, sys
J=[2,1,8,4]; st=[1,2,4,8,5]
def lab(x):
    L=0
    for k in range(4):
        if x>>k&1: L^=J[k]
    return L
def other(a,b): return bin(lab(a)&b).count('1')&1
K=[*st]; past=[1<<i for i in range(5)]; rnd=[0]*5
ends=[0,5]
for r in range(1,4):
    n=len(K); new0=ends[-2] if len(ends)>1 else 0
    for i in range(n):
        for j in range(n):
            if i!=j and (i>=new0 or j>=new0) and other(K[i],K[j]):
                K.append(K[i]^K[j]); past.append(past[i]|past[j]|(1<<len(K)-1)); rnd.append(r)
    ends.append(len(K))
M=sorted(set(K)); print('meanings', len(M), 'things at round ends', ends)
idx=[[t for t in range(len(K)) if K[t]==m] for m in M]
masks=[sum(1<<t for t in ids) for ids in idx]
for r in range(1,4):
    worst=0; best=1; sizes=[]
    ts=[t for t in range(len(K)) if rnd[t]==r]
    random.seed(1); ts=ts if len(ts)<=4000 else random.sample(ts,4000)
    for t in ts:
        p=past[t]; n=bin(p).count('1'); sizes.append(n)
        sh=[bin(p&mk).count('1')/n for mk in masks]
        d=max(abs(s-1/len(M)) for s in sh); worst=max(worst,d); best=min(best,d)
    print(f'round {r}: {len(ts)} things looked at; past size {min(sizes)} to {max(sizes)}; off even by {best:.4f} at least, {worst:.4f} at most (even = {1/len(M):.4f})')

# one thing whose past never spreads: x, y, then always [x, the newest]; x and y + x are other, so each act is allowed
x,y=1,2; assert other(x,y)
chain=[x,y]; new=y
for d in range(60):
    assert other(x,new); new=x^new; chain.append(new)
print('a chain of', len(chain), 'things made by [x, the newest]: meanings in its past', sorted(set(chain)), 'of', len(M))
