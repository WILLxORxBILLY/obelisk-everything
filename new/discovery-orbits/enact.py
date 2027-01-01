"""End-to-end single use on an unnamed bank, followed by transport and certification."""
import time
start=time.perf_counter()
from controller import *
c=Core();bank=R.inputs(c)
H,K,V,T,meta=bank
t=time.perf_counter()
Q,d,proof=normalize(V,T,c,H)
u=time.perf_counter()
f=R.find(Q,c)
v=time.perf_counter()
# Pull back to supplied columns. This is the emitted program, outside the canonical frame.
outputs=transport(f,d,list(range(1,len(V))),[0]*10,list(range(len(T))))
assert len(outputs)==2 and f['paid']==4
mapped={'keys':K,'rounds':[{'solutions':[[j,o]]} for j,o in outputs],'paid':4,'events':[]}
R.verify(bank,mapped)
dump('result.json',mapped)
dump('trace.json',f)
dump('normalization.json',dict(map=d,proof=proof))
dump('certificate.json',R.certificate(bank,mapped))
c.close()
print(json.dumps(dict(read=t-start,normalize=u-t,find=v-u,certify=time.perf_counter()-v)))
