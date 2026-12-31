"""Check the finite panel, the production budget and both native assertion polarities."""
from pathlib import Path
import sys, json, tempfile, subprocess, itertools
from build import *
root=Path(__file__).resolve().parent

def evidence(panel):
    bad=[r['d'] for r in panel['rows'] if not r['valid']]
    pool=[tf(d) for d in bad]
    full=(1<<20)-1
    def mask(bits):return sum(1<<j for j,t in enumerate(bits) if t)
    # Modulo 1 in each leg. M_(x+1) = M_x + I and D_x(1)=0.
    alltests={}
    for x in range(32):
        D=[defect(m,x) for m in pool]
        assert mask(map(any,D))!=full
        for y in range(32):
            w=[apply(d,y) for d in D]
            for z in range(32):
                alltests[x,y,z]=mask((a&z).bit_count()%2 for a in w)
    counts=Counter(m.bit_count() for m in set(alltests.values()))
    assert counts=={0:1,8:15,12:15}
    # Untested forms left by the full reuse maps for the bare names.
    hidden=[d for d in bad if not any(any(defect(tf(d),x)) for x in B)]
    assert hidden==[367,656]
    def prod(a,b):return (a&apply(B,b)).bit_count()%2
    def reduce63(x):return x^63 if x>31 else x
    def test(t):return alltests[tuple(map(reduce63,ambient(t)))]
    def summaries(S):
        choices=set(test(t) for t in itertools.product(S,repeat=3))
        return (reduce(int.__or__,choices)==full,
                any((u|v)==full for u,v in combinations(choices,2)))
    frontier={tuple(E)}
    census=[]
    for budget in range(4):
        s=[summaries(F) for F in frontier]
        census.append([len(s),sum(w[0] for w in s),sum(w[1] for w in s)])
        if budget<3:
            frontier={tuple(sorted(S+(a^b,))) for S in frontier
                      for a,b in combinations(S,2) if prod(a,b) and (a^b) not in S}
    assert census==[[1,0,0],[5,2,0],[20,11,0],[78,59,5]],census
    assert reduce(int.__or__,map(test,TP))==full
    assert reduce(int.__or__,map(test,PP))==full
    assert all(prod(a,b) for a,b in [(2,16),(4,8),(1,32)])
    return dict(residual_pattern_counts=dict(sorted(counts.items())),
                hidden_on_bare_axes=hidden,production_census=census)

def run(exe,raw,expect):
    lines=raw.splitlines(keepends=True)
    assert lines[-2].startswith(b'prove ') and lines[-1].startswith(b'refute ')
    with tempfile.TemporaryDirectory() as d:
        path=Path(d)/'Panel.obl'
        for ix in [-1,0,1]:
            data=list(lines)
            if ix!=-1:data[ix-2]=(b'refute ' if ix==0 else b'prove ')+data[ix-2].split(b' ',1)[1]
            body=b''.join(data)
            path.write_bytes(body)
            r=subprocess.run([exe,'run',path],capture_output=True)
            assert r.returncode==(0 if ix==-1 else 2),r.stderr[:500]
            payload=json.loads(r.stdout)['payload']
            assert payload['input']['source_sha256']==sha256(body).hexdigest()
            results=payload['result']
            assert results['all_satisfied']==(ix==-1) and len(results['judgments'])==2
            wrong=[j['index'] for j in results['judgments'] if not j['satisfied']]
            assert wrong==([] if ix==-1 else [ix])
            assert all(results['values'][k]==v for k,v in expect.items())
            print('native',sha256(body).hexdigest(),'exit',r.returncode,'failing',wrong)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required')
    p=panel()
    assert json.dumps(p,indent=1)+'\n'==(root/'panel.json').read_text()
    raw,info,expected=emit(p['rows'])
    assert raw==(root/'Panel.obl').read_bytes()
    print(json.dumps(evidence(p),sort_keys=True))
    print(json.dumps(info,sort_keys=True))
    if sys.argv[1]!='-':
        run(sys.argv[1],raw,expected)
