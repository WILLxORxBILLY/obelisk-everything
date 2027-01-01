"""Elapsed milliseconds and peak traced Python bytes are descriptive and machine-specific."""
import time,sys,json,os,tracemalloc,subprocess as sp
from pathlib import Path
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here/'compiler'))
from fixtures import scale,family,bridge
from shared import Shared
def measure(f):
    start=time.perf_counter()
    obj=f()
    return obj,round(1000*(time.perf_counter()-start),3)
for create in (bridge,scale,family):
    for n in (8,32,64):
        t=create(n)
        p,ms=measure(lambda:Shared(t))
        _,cpu=measure(lambda:[p.eval(t.target^x) for x in range(64)])
        (labels,receipt,copy),back=measure(lambda:p.orbit.choose(0))
        assert t.play(labels)[0]==t.target
        tracemalloc.start()
        z=Shared(t);z.eval(t.target);z.orbit.choose(0)
        peak=tracemalloc.get_traced_memory()[1];tracemalloc.stop();del z
        print(json.dumps(dict(name=create.__name__,n=n,compile_ms=ms,ms64=cpu,one_unrank_ms=back,python_peak=peak,count_bits=p.orbit.count.bit_length(),mass_bits=p.orbit.mass.bit_length())))
for name in ['Send','Undo','Cover','Excursion','Control','Interval','Returns','GateStop','GateRoute']:
    f=here/'native'/(name+'.obl')
    b,ms=measure(lambda:sp.check_output([os.environ['OBL'],'run',f]))
    assert json.loads(b)['payload']['result']['all_satisfied']
    print(json.dumps(dict(name=name,execute_ms=ms,program_bytes=f.stat().st_size,json_bytes=len(b))))
