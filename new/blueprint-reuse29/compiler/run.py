"""JSONL to JSONL. Every width is charged. Optional independent offset, public finite controller, and rank."""
from receiver import Tape,Edge,Plan
from orbits import Orbit
from shared import Shared
from fixtures import links
import sys,json
if hasattr(sys,'set_int_max_str_digits'):sys.set_int_max_str_digits(0)

def translate(req):
    t=Tape()
    width=req['sites']
    assert type(width)==int and 0<width<=len(json.dumps(req))*24
    assert req.get('offset',0)>=0 and req.get('offset',0).bit_length()<=width
    for layer in req['choices']:
        t.add([Edge(*e) for e in layer])
    for op in req['program']:
        mode,*args=op
        if mode=='tap':
            k,b=args;assert 0<=k<width
            t.tap(k,b^(req.get('offset',0)>>k&1))
        elif mode=='interval':
            i,left=args
            assert left>=0 and left+len(t.layers[i])-1<=width
            t.interval(i,left)
        elif mode=='menu':
            i,left,stops=args
            assert left>=0 and min(stops)>=0 and left+max(stops)<=width
            t.use(i,[((1<<j)-1)<<left for j in stops])
        elif mode=='return':
            # Full 27-label menu or explicit restrictions including repeated labels.
            i,choices=args
            assert width>=24
            for a,b in ((1,7),(7,8),(8,0),(0,1)):
                r=links[a,b]['raw']
                assert all(len(c)==3 and all(0<=x<3 for x in c) for c in choices)
                t.use(i,[sum(r[x%len(r)]<<(8*k) for k,x in enumerate(c)) for c in choices])
        else:raise ValueError(mode)
    return t

def solve(req):
    t=translate(req);cap=req.get('cap')
    s=Shared(t,cap)
    out=dict(widths=s.active,pivots=len(s.orbit.rep),counts=[],receipts=s.orbit.plan.bits,
             multiplicity=s.orbit.scale)
    for goal in [t.target]+req.get('alternatives',[]):
        assert type(goal)==int and 0<=goal<1<<t.d
        n,m=s.eval(goal)
        out['counts'].append(dict(goal=goal,count=n,mass=m,parity=n%2,support=n>0))
    if req.get('forceLast',False):
        assert t.d>0
        g=t.target&((1<<(t.d-1))-1)
        low,high=[int(s.eval(g+(b<<(t.d-1)))[0]>0) for b in (0,1)]
        out['forceDisplacement']=['Neither','Isnt','Is','Both'][low+2*high]
    if 'rank' in req:
        labels,receipt,k=s.orbit.choose(req['rank'])
        y,mass,x=t.play(labels)
        assert y==t.target
        out['witness']=dict(labels=labels,local=receipt,copy=k,mass=mass,terminal=x^req.get('offset',0))
    return out
if __name__=='__main__':
    if not __debug__:raise ValueError('Enable assertions')
    for line in sys.stdin:
        try:out=solve(json.loads(line))
        except OverflowError:out={'status':'width limit'}
        except (ValueError,KeyError,TypeError,AssertionError,IndexError):out={'status':'invalid request or rank'}
        print(json.dumps(out,sort_keys=True,separators=(',',':')))
