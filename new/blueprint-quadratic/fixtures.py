"""Reference fixtures for differential testing and atlas. Offline only."""
from algebra import *
from triangles import panel
from noise.rows import code
from random import Random
import json

def frame(n,u):
    return [14,13,11,7]+axes(n)[4:] if u else axes(n)

def reference(f,x,y,z):
    return dot(coords(f,x)&coords(f,y),coords(f,z))

def decode(n,noise,oracle):
    rng=Random(71)
    q=[]; flips=set()
    stream=dict(steps=[],queries=q)
    def ask(x,y,z):
        b=oracle(x,y,z)
        v=b^int(len(q) in flips)
        q.append([x,y,z,b,v])
        return v
    def block(k,entry):
        m=len(pairs(code(k).length))
        flips.update(len(q)+i for i in (0,m//2,m-1))
        return panel(k,entry)
    answer=acquire(n,ask,lambda s:rng.randrange(1,2**s-1),block if noise else None,stream)
    return dict(n=n,noise=bool(noise),steps=stream['steps'],answer=answer)

def decorate(d,u):
    n,noise=d['n'],d['noise']
    f=frame(n,u)
    answer=d['answer']
    for x,y,z,b,_ in [q for a in d['steps'] for q in a['queries']]: assert reference(f,x,y,z)==b
    assert answer==sorted(f)
    return dict(name='EU'[u]+str(n)+('noisy' if noise else ''),n=n,frame=f,
                noise=bool(noise),steps=d['steps'],answer=answer)

def trial(n,u,noise,oracle): return decorate(decode(n,noise,oracle),u)

def dump(v): return json.dumps(v,separators=(',',':'))+'\n'

def trials():
    for noise in range(2):
        for n in (6,8):
            for u in (0,1):
                yield n,u,noise

if __name__=='__main__':
    print(dump([trial(n,u,t,lambda *p:reference(frame(n,u),*p)) for n,u,t in trials()]),end='')

