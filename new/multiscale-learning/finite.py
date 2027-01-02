"""Independent Moore refinement, native grade, Graph and parity replay. No learned tables."""
import itertools as it
import json
import subprocess
from functools import reduce
from operator import xor
from pathlib import Path

E = [22, 41, 73, 134, 97, 146, 148, 104]
edges = [(0,1),(0,2),(1,2)]
actions = {'A':(2,1),'B':(1,2),'D':(0,1)}
# states 0,A,B,D correspond to no missing incidence, or missing c,h,t
labels = '0ABD'
prep = ['D','DA','DB','']
parity = lambda seq: reduce(xor, seq, 0)


def bil(x,y):
    return parity((row & y).bit_count() & 1 for i,row in enumerate(E) if x>>i & 1)


def grade(g, a):
    u,v = actions[a] if isinstance(a,str) else a
    g = list(g)
    if bil(g[u],g[v]):
        g[v] ^= g[u]
    return tuple(g)


def inc(g):
    return tuple(bil(g[i],g[j]) for i,j in edges)


def pack(word, groups):
    return (parity(i==3 for i in word),tuple(parity(word[i] for i in group) for group in groups))


def reduced(code,groups,idx,a):
    p,q = code
    q = list(q)
    x,y,m = q[idx]&1, q[idx]>>1, len(groups[idx])&1
    if a=='A':
        x ^= y^m
    elif a=='B':
        y ^= x^m
    elif a=='D':
        p ^= x^y^m
        x,y = y^m,x^m
    q[idx] = x+2*y
    return p,tuple(q)


def ids(seq):
    table = {}
    return [table.setdefault(x,len(table)) for x in seq]


def refine(groups):
    n = sum(map(len,groups))
    rows = list(it.product(range(4),repeat=n))
    index = {x:i for i,x in enumerate(rows)}
    # Transition table derived by literal bilinear grade updates only.
    grams = [reduce(grade,w,(1,2,4)) for w in prep]
    look = {inc(g):i for i,g in enumerate(grams)}
    step = {(i,a):look[inc(grade(g,a))] for i,g in enumerate(grams) for a in actions}
    edgeset = []
    for k,group in enumerate(groups):
        for a in actions:
            nxt = [index[tuple(step[i,a] if j in group else i for j,i in enumerate(w))] for w in rows]
            assert all(nxt[t]==i and pack(rows[t],groups)==reduced(pack(rows[i],groups),groups,k,a)
                       for i,t in enumerate(nxt))
            edgeset.append(nxt)
    colors = [parity(1-inc(grams[x])[2] for x in w) for w in rows]
    history = [len(set(colors))]
    while True:
        nxt = ids((c,*(colors[e[i]] for e in edgeset)) for i,c in enumerate(colors))
        if len(set(nxt))==history[-1]:
            break
        colors = nxt
        history.append(len(set(nxt)))
    assert ids(colors)==ids(pack(w,groups) for w in rows)
    return dict(groups=list(map(len,groups)),states=len(rows),transitions=len(rows)*len(edgeset),
                depths=history,classes=history[-1])


def native():
    # Multiple prehistories of the same E ports in one SSA program.
    lines = ['model Banks {',' port [p0,p1,p2,p3,p4,p5,p6,p7]',
             ' compare = '+json.dumps([[r>>j&1 for j in range(8)] for r in E],separators=(',',':')),'}']
    expected = {}
    claims = []
    counts = {}
    def emit(op,args,val):
        name = 'v'+str(len(expected))
        lines.append(f'{name} = {op}({args})')
        expected[name] = val
        counts[op] = counts.get(op,0)+1
        return name
    def trial(seq):
        g,names,graph = tuple(1<<i for i in range(8)),[f'p{i}' for i in range(8)],'compare'
        for a in seq:
            i,j = actions[a] if isinstance(a,str) else a
            g = grade(g,a)
            names[j] = emit('turn',f'{names[i]},{names[j]}',g[j])
            # Rust Graph route uses engine.rs directly, no Space.turn.
            adj = [sum(bil(x,y)<<l for l,y in enumerate(g)) for x in g]
            graph = emit('turn',f'p{i},p{j},{graph}',adj)
        taps = [emit('compare',f'[{names[i]}],[{names[j]}]',bil(g[i],g[j])) for i,j in edges]
        return g,taps
    for w in prep:
        for a in actions:
            for suffix in [a,a+a]:
                g,taps = trial(w+suffix)
                claims.extend((t,expected[t]) for t in taps)
    # 49 detour and full grade reversal, with padded silent turn.
    f = [(1,2),(0,1),(1,2)]
    h = [(0,2),(1,2),(0,1)]
    assert trial(f)[0]==trial(h)[0]
    assert trial(f+f[::-1])[0]==tuple(1<<i for i in range(8))
    # Three independently prepared triples per group. Histories supplied, no free selection.
    def joint(word,steps):
        acc = '0'
        val = 0
        for i,symbol in enumerate(word):
            seq = prep[labels.index(symbol)]+''.join(a for j,a in steps if j==i//3)
            _,taps = trial(seq)
            term = emit('other','1,'+taps[2],1^expected[taps[2]])
            val ^= expected[term]
            acc = emit('other',acc+','+term,val)
        claims.append((acc,val))
        return val
    for w in ['000000','A00A00','B00B00','DDD000']:
        for steps in [[],[(0,'D')],[(0,'A'),(0,'D')],[(0,'A'),(0,'D'),(0,'D'),(0,'A')]]:
            pred = pack(tuple(labels.index(x) for x in w),[range(3),range(3,6)])
            for k,a in steps:
                pred = reduced(pred,[range(3),range(3,6)],k,a)
            assert joint(w,steps)==pred[0]
    # A destructive read is excluded. Each read below is an independent expression.
    word = 'BAD0A0'
    p = joint(word,[])
    for k in (0,1):
        steps = [(k,a) for a in 'DADDAD']
        bit_x = joint(word,steps[:3])^p
        bit_y = joint(word,steps[:1])^p^bit_x^1
        assert joint(word,steps)==p
        assert bit_x+2*bit_y == parity(labels.index(i) for i in word[3*k:3*k+3])
    lines.append('read unit = [1]')
    for i,(name,val) in enumerate(claims):
        lines += [f'read r{i} = [{name}]',f'prove force(unit,1,r{i},{val})']
    lines.append(f'refute force(unit,1,r0,{1-claims[0][1]})')
    path = Path('Scale.obl')
    src = '\n'.join(lines)+'\n'
    path.write_text(src)
    def run():
        return subprocess.run(['obelisk-lang','run',str(path)],capture_output=True,text=True)
    res = run()
    assert res.returncode==0, res.stderr
    payload = json.loads(res.stdout)['payload']
    r = payload['result']
    assert r['all_satisfied'] and len(r['judgments'])==len(claims)+1
    for k,val in expected.items():
        got = r['values'][k]
        if isinstance(got,dict):
            got = got.get('coord',got.get('adjacency'))
        assert got==val,(k,got,val)
    try:
        path.write_text(src.replace('refute force','prove force'))
        bad = run()
        assert bad.returncode!=0 and not json.loads(bad.stdout)['payload']['result']['all_satisfied']
    finally:
        path.write_text(src)
    return dict(**payload['input'],operations=counts,values=len(expected),judgments=len(claims)+1,
                false_proof_rejected=True)


if __name__=='__main__':
    partitions = [[6],[3,3],[2,2,2],[1]*6,[1],[2],[3],[1,2,3]]
    reports = [refine([range(sum(p[:j]),sum(p[:j+1])) for j in range(len(p))]) for p in partitions]
    assert [r['classes'] for r in reports]==[8,32,127,4096,4,7,8,128]
    print(json.dumps(dict(refinement=reports,native=native()),indent=2))
