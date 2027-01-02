"""Test identifiability and permanent silent failure, independent of the voltage bit."""
from collections import Counter
from circuit import trial
from closure import step,legal,waves
import json
def exercise():
    loop=[54]
    for _ in range(4):loop.append(step(loop[-1]))
    strata=[]
    for n in range(5):
        traces=Counter(tuple(waves(w,v,a)[1] for w,v in zip(loop[:n],loop[1:])) for a in range(128))
        strata.append([len(traces),max(traces.values())])
    assert strata==[[1,128],[16,8],[64,2],[128,1],[128,1]]
    counts=Counter()
    for a in range(128):
        for ch in 'AB':
            for i in range(7):
                stop=trial(54,a,seed=1+14*a+7*(ch=='B')+i,count=4,fault='dead'+ch+str(i))
                assert isinstance(stop,int) and 1<=stop<=4
                counts[stop]+=1
    return dict(orientation_fibers=strata,first_failed_transition=counts,total=sum(counts.values()))
if __name__=='__main__':print(json.dumps(exercise(),indent=2))
