from decoder import *
from prune import prune
Y=struct.unpack('<8192Q',Path('../discovery-marker/machine/raw.bin').read_bytes())
for n in ['small','min']:
    g,r=prune(readnet('../discovery-speed/boundary/'+n+'.json'))
    a,z=rewrite(g)
    assert lower(g)[:3]==lower(a)[:3]
    print(n,verify_all(g,Y),verify_all(a,Y))
    dump(n+'.json',a);dump(n+'.proof.json',dict(prune=r,decoder=z))
