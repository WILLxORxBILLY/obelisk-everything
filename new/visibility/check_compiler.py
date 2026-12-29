"""Cross-check on actual profiles. Includes dependencies, arbitrary sums and several probes."""
import json,random
from itertools import product
from pathlib import Path
from compile_state import compile_state, classify_count, run, row, dot
from audit import canonical,all_tables

def check(D,A,G,H):
    plan=compile_state(D,A,G,H)
    states=range(1<<len(D))
    successors=[[run(D,x,[(kind,a)]) for kind,M in [('T',A),('F',G)] for a in M]
                for x in states]
    raw=[tuple(dot(row(D,h),x) for h in H) for x in states]
    part=canonical(raw)
    while True:
        nxt=canonical((raw[x],*(part[y] for y in successors[x])) for x in states)
        if nxt==part:break
        part=nxt
    assert canonical(plan.record(x) for x in states)==part,(D,A,G,H,plan,part)
    z=plan.summary()
    assert z['N']==len(set(part))
    if z['N']>1:
        assert dict(N=z['N'],**classify_count(z['N']))==z
    for r,w in zip(plan.extra,plan.tests):
        for x in states:
            assert run(D,x,w)==(x if dot(r,x) else 0),(D,A,G,H,plan,x,r,w)
    # Whenever a probe is initially on, test each independent hidden
    # bit on the same target. All survivors are restored.
    by_lit={}
    for x in states:
        if not any(raw[x]):continue
        tape=[]
        y=x
        for w in plan.tests:
            y=run(D,y,w)
            tape.append(raw[y])
        by_lit.setdefault(plan.record(x)[:z['b']],set()).add(tuple(tape))
    assert all(len(t)==z['k']+1 for t in by_lit.values())
    return len(by_lit),len(plan.tests),z['N']

def main():
    assert __debug__
    count=tapes=tests=0
    for n in range(1,4):
        for D in all_tables(n-1):
            for config in product(range(4),repeat=n):
                A=[1<<i for i,c in enumerate(config) if c&1]
                G=[1<<i for i,c in enumerate(config) if c&2]
                for h in range(1<<n):
                    H=[1<<i for i in range(n) if h>>i&1]
                    t,p,_=check(D,A,G,H)
                    count+=1;tapes+=t;tests+=p
    rng=random.Random(2238)
    samples=1500
    for _ in range(samples):
        n=rng.randint(2,6)
        D=[0]*n
        for i in range(n):
            for j in range(i):
                if rng.random()<0.32:
                    D[i]|=1<<j
                    D[j]|=1<<i
        A,G,H=([rng.randrange(1<<n) for _ in range(rng.randint(0,m))] for m in [5,4,3])
        t,p,_=check(D,A,G,H);tapes+=t;tests+=p
    records={}
    for name in ['IslandsMix','OneCopy']:
        result=json.loads((Path(__file__).parent/'evidence'/(name+'.json')).read_text())['payload']['result']
        if name=='IslandsMix':
            for i,key in enumerate(('core','exactRecord')):
                labels=canonical(zip(*result['values'][key]))
                assert list(labels)==result['judgments'][i]['evidence']['class_of']
                records[key]=len(set(labels))
        else:
            for key in ['tape','fresh']:
                cols=result['values']['tape'] if key=='tape' else [result['values']['t1'],result['values']['t2']]
                records[key]=len(set(zip(*cols)))
    assert records=={'core':4,'exactRecord':13,'tape':3,'fresh':4}
    print(json.dumps(dict(exhaustive_atom_subsets=count,random_profile_sets=samples,
        seed=2238,lit_fibres_checked=tapes,restoring_programs_checked=tests,
        native_classes=records,status='PASS'),indent=2))
if __name__=='__main__':main()
