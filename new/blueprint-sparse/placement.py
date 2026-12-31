"""Place the additional receiver on the verified clean reserve of Blueprint 13."""
from bridge import make,OLD
from machine import *
import subprocess as sp,tempfile,sys
with tempfile.TemporaryDirectory() as d:
    sp.run([sys.executable,'-B','issuer.py',d],cwd=OLD,check=True)
    old=(Path(d)/'link.bin').read_bytes()
    previous=json.loads((OLD/'evidence/ledger.json').read_bytes())
    assert digest(old)==previous['sha256']
    point=previous['cuts']['handoff'][0]
    assert point==424454
    z=make()
    assigned={8:0,97:87,**{i+8:i for i in range(1,64)}}
    free=iter(range(previous['base'],previous['width']))
    for i in range(z.high):
        if i not in assigned:assigned[i]=next(free)
    assert len(set(assigned.values()))==z.high
    q=[(assigned[t],assigned[s],k) for t,s,k in z.cmd]
    joined=old[:5*point]+tape(q)+old[5*point:]
    pairs=lambda b:{(t,s) for t,s,k in struct.iter_unpack('<HHB',b)}
    print('Slots',previous['width'],'occupied from reserve',z.high-65,'clean surplus',previous['width']-previous['base']-z.high+65)
    print('Directed paths',len(pairs(joined)),'shared',len(pairs(tape(q))&pairs(old)))
    print('Commands',len(joined)//5,'bytes',len(joined),'digest',digest(joined))
    if len(sys.argv)>1:Path(sys.argv[1]).write_bytes(joined)

