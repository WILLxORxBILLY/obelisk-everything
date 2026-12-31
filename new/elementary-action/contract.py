"""Product experiment. Combine the two published contracts with explicit handoff semantics."""
from action import *
from source.origin import fold as o
def B(v,w):return ((v&15 & (w>>4)).bit_count()+(w&15 & (v>>4)).bit_count())%2
def pulse(p):return 17+64*p
def code(p,k):
    y=pulse(p)>>4
    return y+16*sum2(y<<i for i in ones(k))
def run():
    obs=json.loads(Path('source/origin/run.json').read_text())
    T=o.targets
    req={c:code(c[0]-1,c[1]) for c in T}
    assert list(req.values())==[17,33,49,85,165,153,297,441,221,429]
    assert all((v>>2&15)==4*k+t-1 for (t,k),v in req.items())
    assert all(B(pulse(p),r)==1 for p,r in product(range(4),(1,3)))
    assert len({0,*req.values()})==11
    assert obs['names'][-1]=='II'
    a0=dict(o.reps())['II']
    # Actual numerical prices in both exact mass normalizations.
    bp=[json.loads(s.split()[1]) for s in Path('source/blueprint/guard.log').read_text().splitlines()]
    scale=lambda c:24*4**c[0]
    expected=dict(zip(T,[v[-1] for v in obs['receipts']],strict=True))
    assert all(all(row[j]*o.D==expected[c]*scale(c) for j,c in enumerate(T)) for row in bp)
    traces=[];states=set();count=0
    for orders in product(*(permutations(map(int,block)) for block in o.ticks)):
        W,shut,A=a0,False,{}
        sent=[];steps=[]
        for t,block in enumerate(orders,1):
            for cmd in ['F']+[(t,k) for k in block]:
                states.add((shut,frozenset(A)))
                W,shut,A=o.commit(W,shut,A,cmd)
                steps.append(['F' if cmd=='F' else ''.join(map(str,cmd)),int(shut),len(A)])
                if cmd!='F':
                    assert A[cmd]==expected[cmd]
                    sent.append((cmd,code(t-1,cmd[1])))
        states.add((shut,frozenset(A)))
        assert A==expected and dict(sent)==req and o.action(shut,A)==('stop',)
        fixed=list(dict(sent).values())==list(req.values())
        assert fixed==(steps==obs['steps'])
        count+=fixed
        traces.append(''.join(str(c[1]) for c,_ in sent))
    assert len(set(traces))==144 and len(states)==25 and count==1
    print('II agreement across units',bp[0],'/ ten phase-site IDs',list(req.values()))
    print('Origin permission cuts',len(states),'all cell-indexed orders',len(traces),'ordered-ID agreements',count)
    # Fault at the second priority capture. Commit iff actual designated transfer succeeds.
    W,b,A=o.commit(a0,False,{},'F')
    W,b,A=o.commit(W,b,A,(1,1))
    assert o.prefix(W,1,1)==o.prefix(W,2,2)==0
    faults={'installed':33,'rewired':17,'outside copy':0,'skipped':0,'late only':0,'shifted':165}
    for fault,w in faults.items():
        nxt=o.commit(W,b,A,(1,2)) if w==33 else (W,b,A)
        assert ((1,2) in nxt[2])==(fault=='installed')
    dump('service',dict(ids=list(req.values()),numerators=bp[0],steps=obs['steps'],traces=traces,faults=faults))
if __name__=='__main__':run()
