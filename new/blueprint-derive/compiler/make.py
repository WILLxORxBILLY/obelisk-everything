from closure import *
from contexts import composition
from circuits import circuits
import runtime
data=inputs()
graph,legal,thin=solve(data)
composition(data[3],legal)
net=circuits(data,graph)
runtime.emit(net,*data[:2])
runtime.rust()
save('evidence/core.json',corelog)
save('evidence/native.json',native)
print('Core requests',len(corelog),'native sources',len(native),'individual reversals',sum(len(z['flips']) for z in native.values()))
