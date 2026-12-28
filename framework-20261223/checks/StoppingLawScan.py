"""Which laws stop, and always at the same things? One x and one y at the start; a thing is how it was built; one act at a time.
Agent-written, Dec 28, 2026 (Maldacena session). A check beside NeverStops.lean, by another road: every law, small sizes.
1. Laws on counts (step 81), every one of them, that allow the start: does any stop at one set of things, whatever went first?
2. Drop one premise at a time: a law that stops at one set appears each time."""
import sys
sys.setrecursionlimit(10000)
mean=[1,2]; idx={}
def make(u,v):
    if (u,v) not in idx: idx[(u,v)]=len(mean); mean.append(mean[u]^mean[v])
    return idx[(u,v)]
def name(i):
    if i<2: return "xy"[i]
    u,v=next(k for k,j in idx.items() if j==i); return f"[{name(u)},{name(v)}]"
def count(R,m): return sum(mean[i]==m for i in R)
START=frozenset((0,1))
def undone(R): return [(u,v) for u in sorted(R) for v in sorted(R) if mean[u]!=mean[v] and idx.get((u,v),-1) not in R]
def outcome(law,M):
    """one set: it always stops there. False: the order decides. None: some run goes past M things"""
    acts=lambda R:[make(u,v) for u,v in undone(R) if law(R,u,v)]
    R=START
    while acts(R):
        R=R|{acts(R)[0]}
        if len(R)>M: return None
    E=R; seen={START}; todo=[START]
    while todo:
        R=todo.pop(); a=acts(R)
        if not a and R!=E: return False
        for z in a:
            if z not in E: return False
            if R|{z} not in seen: seen.add(R|{z}); todo.append(R|{z})
    return E
class Need(Exception): pass
def all_count_laws(M):
    f={(1,1,0):1}; tally={"stops at one set":0,"the order decides":0,"goes past the size":0}
    def law(R,u,v):
        k=(count(R,mean[u]),count(R,mean[v]),count(R,mean[u]^mean[v]))
        if k not in f: raise Need(k)
        return f[k]
    def go():
        try: r=outcome(law,M)
        except Need as e:
            for b in (0,1): f[e.args[0]]=b; go()
            del f[e.args[0]]; return
        tally["goes past the size" if r is None else "the order decides" if r is False else "stops at one set"]+=1
    go(); return tally
for M in (4,5,6,7): print(f"1. every law on counts, up to {M} things:",all_count_laws(M))
show=lambda E:"the order decides" if E is False else "goes on" if E is None else "stops at "+", ".join(sorted(map(name,E),key=len))
print("2. premises dropped, one at a time")
print("   the order may decide (noCopy: refuse if the sum is there):",show(outcome(lambda R,u,v:not count(R,mean[u]^mean[v]),12)))
print("   the law may name meanings (only x with y):",show(outcome(lambda R,u,v:(mean[u],mean[v])==(1,2) and count(R,3)==0,12)))
print("   the law may read how a thing was built (only start things):",show(outcome(lambda R,u,v:u<2 and v<2,12)))
print("   the start need not be allowed (never):",show(outcome(lambda R,u,v:False,12)))
print("   the chain's law (every pair that is other):",show(outcome(lambda R,u,v:True,12)))
