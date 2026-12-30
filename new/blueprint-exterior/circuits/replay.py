"""Testbench. Only the pinned .obl evaluator computes an update or its inverse."""
from pathlib import Path
from hashlib import sha256
import json,sys,subprocess as sp

here=Path(__file__).resolve().parent
bins,engine,tmp=map(lambda p:Path(p).resolve(),sys.argv[1:4])
tmp.mkdir(parents=True,exist_ok=True)
assert __debug__
def digest(b):
    return sha256(b).hexdigest()
def output(name,*args,data=None):
    return sp.check_output([bins/name,*args],input=None if data is None else json.dumps(data).encode())

# Install all modules before receiving any probes.
for t in range(8):
    for mode in ['push','pop']:
        template=output('emit','4',str(t),mode,data=[[0,0,0]])
        (tmp/f'{mode}{t}.obl').write_bytes(template)
def run(t,mode,rows):
    q=tmp/f'{mode}{t}.obl'
    f=tmp/f'live-{mode}{t}.obl'
    v=json.loads(output('wire',engine,q,f,data=rows))
    b=f.read_bytes()
    assert digest(b)==v['source']
    body=lambda raw:raw[raw.index(b'read w'):]
    assert body(q.read_bytes())==body(b)
    print(json.dumps(dict(phase=t,op=mode,inputs=rows,products=b.count(b'change('),
          xor=b.count(b'other('),bytes=len(b),body_sha=digest(body(b)),**v),separators=(',',':')),flush=True)
    return v['rows']

stim=(here/'starts.json').read_bytes()
assert output('stimuli')==stim
actors=json.loads(stim)
state=[[0,0] for w in actors]
for t in range(8):
    inp=[key+[w[t]] for key,w in zip(state,actors,strict=True)]
    v=run(t,'push',inp+[[0,0,0]])
    assert [x[5] for x in v]==[1,1,1,1,0]
    state=[x[:2] for x in v[:-1]]
assert len({(x[0],x[3],x[4]) for x in v[:3]})==1
assert [x[1] for x in v[:3]]==[0,1075199,1048576]
# No retained input word or trace is passed to this procedure.
def unwind(final):
    actual=[]
    for t in reversed(range(8)):
        inp=[key+[0] for key in final]
        if t==7:
            inp += [[final[0][0],1075200,0],[2047,0,0]]
        v=run(t,'pop',inp)
        if t==7:
            assert all(x[-1]==0 for x in v[-2:])
            v=v[:-2]
        assert all(x[5]==1 for x in v)
        actual.append([x[2] for x in v])
        final=[x[:2] for x in v]
    assert all(x==[0,0] for x in final)
    return [list(reversed(c)) for c in zip(*actual)]
assert unwind(state)==actors
