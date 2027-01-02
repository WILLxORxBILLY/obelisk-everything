"""Run the same original productions and four turns, then use their returned kernel."""
from pathlib import Path
import json, sys, re, hashlib, subprocess
from functools import reduce
from collections import Counter

assert __debug__
reader = Path(sys.argv[1]).resolve()
dst = Path(sys.argv[2])
prior = Path('../../matching/data')
def run(name, src, probe=False):
    p = dst/(name+'.obl')
    def call(code):
        p.write_text(code)
        def once():
            r = subprocess.run([reader,'run',p], capture_output=True)
            return (r.stdout,r.stderr,r.returncode)
        r = once()
        assert r == once() and r[2] in (0,2), r[1][:400]
        z = json.loads(r[0])['payload']
        assert z['input']['source_sha256']==hashlib.sha256(code.encode()).hexdigest()
        return z['result'], r[2]
    def flip(m):
        return 'refute ' if m[1]=='prove' else 'prove '
    if probe:
        z,_ = call(src)
        js = iter(z['judgments'])
        src = re.sub('^(prove|refute) ',lambda m:m[0] if next(js)['satisfied'] else flip(m),src,flags=re.M)
        assert next(js,None) is None
    z,exit_code = call(src)
    assert exit_code==0 and all(q['satisfied'] for q in z['judgments'])
    p = dst/(name+'-opposite.obl')
    inv,exit_code = call(re.sub('^(prove|refute) ',flip,src,flags=re.M))
    assert exit_code==2 and all(not q['satisfied'] for q in inv['judgments'])
    print(name,len(z['judgments']),'judgments per polarity twice')
    return z['values'],z['judgments']
def vec(it):
    return '['+','.join(map(str,it))+']'
def join(seq):
    return reduce(lambda x,y:'other('+x+','+y+')',seq)
def expansion(gs):
    v=[0]
    for g in gs: v+= [x^g for x in v]
    return v
def parity(x):
    return x.bit_count()%2

for k in 'EU':
    raw=(prior/('Measure'+k+'.obl')).read_text()
    v,_=run('Measure'+k,raw)
    B=[v['c'+str(i)] for i in range(256)]
    probe=(prior/('Probe'+k+'.obl')).read_text()
    vals,_=run('Probe'+k,probe)
    frames=['d3','d0','d1','d2']+[f'a3g{i}' for i in range(4)]
    z=[B.index(vals[g]) for g in frames[:4]]
    h=[B.index(vals[g]) for g in frames[4:]]
    assert z[0]==6
    # Dualize one frame against the other with the returned comparison rows.
    X=[]
    for j in range(4):
        t,=[g for g in expansion(h) if sum(B[g][a]<<i for i,a in enumerate(z))==1<<j]
        X.append(t)
    labels=expansion(X+z)
    assert len(set(labels))==256
    for i,x in enumerate(labels):
        for j,y in enumerate(labels):
            assert B[x][y]==parity(((i>>4)&j)^((j>>4)&i))
    for g in range(8):
        t=labels.index(1<<g)
        assert parity((t>>4)&t)==1
    src=probe+''.join('prove covers('+vec(frames[:r])+',zero)\n' for r in range(1,9))
    vals,js=run('Access'+k,src,True)
    twins=[q['evidence']['collision'] for q in js[-8:-1]]
    for r in range(1,9):
        hist=Counter(zip(*(vals[g] for g in frames[:r])))
        assert len(hist)==2**r and set(hist.values())=={2**(8-r)}
    assert js[-1]['verdict']=='proved'
    print(k, 'X', X, 'Z',z,'prefix twins',twins)
for n in [3,5,9]:
    m=n-1
    d=1<<m
    names=[f'u{i}' for i in range(m)]
    src=f'model Gate{n} {{ case {d} }}\n'
    for i,u in enumerate(names):
        src+=f'read {u} = '+vec((j>>i)&1 for j in range(d))+'\n'
    src+='read joint = '+join(names)+'\n'
    src+='read even = '+vec(1-parity(j) for j in range(d))+'\n'
    src+='prove force(joint,0,even,1)\nprove force(joint,1,even,0)\n'
    for i in range(m):
        src+='prove covers('+vec(names[:i]+names[i+1:])+',even)\n'
    vals,js=run(f'Gate{n}',src,True)
    assert [q['evidence']['collision'] for q in js[2:]]==[[0,1<<i] for i in range(m)]
    print(n,'joint parity balanced, deletion twins', [q['evidence']['collision'] for q in js[2:]])
