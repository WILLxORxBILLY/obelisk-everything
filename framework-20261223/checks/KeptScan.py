"""May what is kept still act? (CHAIN step 422, on a lead of the Ellis session) Agent-written, Jan 2, 2027. Proofs: KeptStart.lean.
Closed net of 6 x 6 x 6 places, each a kept start thing, other to its 6 next ones. One thing x starts at one place. In each act x and a place other to it, by lot, meet.
In a part f of the acts the place acts on x, and x goes on as x + p. In the rest x acts on the place: x stays, and that [p, x] is there tells that p is next to an odd number of the places of x.
How many places does x mean after 1,000 acts, for some f? And how many compares does it take to know where x is, if x only acts: all 216, each once. Is the answer one place only? 20 runs for each f."""
import random, itertools
m=6; pts=list(itertools.product(range(m),repeat=3)); nb={x:[tuple((a+s*(i==j))%m for j,a in enumerate(x)) for i in range(3) for s in (1,-1)] for x in pts}
def run(f,acts,seed):
    r=random.Random(seed); x={pts[0]}; odd=set(nb[pts[0]])
    for _ in range(acts):
        p=r.choice(sorted(odd))
        if r.random()<f:
            x^={p}
            for q in nb[p]: odd^={q}
    return len(x)
if __name__=='__main__':
    print('part of acts in which the place acts on x : places that x means after 1,000 acts, mean of 20 runs')
    print('  ',' ; '.join('%g: %.1f'%(f,sum(run(f,1000,s) for s in range(20))/20) for f in (0,.001,.01,.1,1)))
    look={frozenset(nb[x]):x for x in pts}; print('if x only acts: different answers for the 216 places:',len(look))
