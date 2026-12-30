"""Choose a checked precision on positive allocations. Reads JSON lines on stdin."""
import json, sys, subprocess
from audit import audit

def horizon(c,g):
    # Each start needs a missing internal edge or conflicting arrivals.
    s=set(c['ids'])
    if 'primitive' in c['proof']:
        return 0
    edges={(u,a):v for a,u,v in g['edges'] if u in s and v in s}
    def distance(start):
        seen={start}
        letters={}
        active={start}
        for d in range(1,len(s)+1):
            add=set()
            for u in active:
                for a in (0,1):
                    t=edges.get((u,a))
                    if t is None or letters.setdefault(t,a)!=a:
                        return d
                    if t not in seen:
                        add.add(t)
            seen.update(add)
            active=add
        raise AssertionError('unpriced tight component')
    return max(map(distance,s))

def dispatch(exe,g,goal,limit):
    if not __debug__ or min(goal,limit)<0:
        raise ValueError("need checks and nonnegative budgets")
    cap=0
    while True:
        q=dict(g,budget=cap)
        y=json.loads(subprocess.check_output([exe],input=json.dumps(q).encode()))
        if 'error' in y:
            raise ValueError(y['error'])
        audit(q,y)
        hs=[(len(c['ids']),horizon(c,g)) for c in y['components']]
        bound=max((n*h*(1<<(h-1)) for n,h in hs if h),default=0)
        if cap>=bound:
            assert y['equal']
        if y['gap']<=goal or cap==limit or cap>=bound:
            return dict(name=g.get('name'),budget=cap,escape=hs,exact_budget=bound,
                        reached=y['gap']<=goal,allocation=y)
        cap=min(bound,limit,max(1,2*cap))

if __name__=='__main__':
    exe,goal,limit=sys.argv[1:]
    for s in sys.stdin:
        print(json.dumps(dispatch(exe,json.loads(s),int(goal),int(limit)),separators=(',',':')))
