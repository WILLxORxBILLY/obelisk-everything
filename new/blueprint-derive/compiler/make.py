from closure import *
from law import minimal,symbolic
from audit import native_controls,late
from contexts import composition
from circuits import circuits
import runtime
data=inputs()
graph,legal,thin=solve(data)
import inventory
inventory.audit(data,graph)
composition(data[3],legal)
minimal(data[3],data[4],legal)
symbolic(data[0],data[3])
permits=native_controls(data,legal)
net=circuits(data,graph,permits)
runtime.emit(net,*data[:2])
runtime.rust()
late()
save('evidence/core.json',corelog)
save('evidence/native.json',native)
print('Core requests',len(corelog),'native sources',len(native),'individual reversals',sum(len(z['flips']) for z in native.values()))
