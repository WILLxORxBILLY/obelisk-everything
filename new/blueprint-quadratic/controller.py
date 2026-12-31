"""Return direction accepts exactly one bit per read."""
from algebra import acquire
from triangles import panel
from walk import walk
from random import Random
import sys,json

def wire(x,y,z):
    print(x,y,z,flush=True)
    s=input()
    if s not in ('0','1'): raise RuntimeError('request refused')
    return int(s)

if __name__=='__main__':
    n,mode=int(sys.argv[1]),sys.argv[2]
    if mode=='paired':
        from paired import paired
        history=[]
        a=paired(n,wire,Random(71),history)
        result=dict(answer=a,history=history)
    elif mode=='stochastic':
        from noise.certified import recover
        attempts=[]
        a=recover(n,wire,Random(71),'0.02','0.125',attempts)
        result=dict(answer=a,attempts=attempts)
    elif mode=='walk':
        events=[]
        a=walk(n,wire,24,71,events)
        result=dict(answer=a,events=events)
    else:
        rng=Random(71)
        a=acquire(n,wire,lambda s:rng.randrange(1,2**s-1),panel if mode=='coded' else None)
        result=dict(answer=a)
    print('done',json.dumps(result,separators=(',',':')),flush=True)

