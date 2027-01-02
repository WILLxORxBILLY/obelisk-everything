"""Resolve the loss from removing chart types before removing the action."""
from penalty import *
a=load(Path('../discovery-seven/evidence'))
b=load(D/'bridge')
c=load(Path('evidence'))
assert len(b['pi'])==len(c['pi'])==84 and set(b['pi'])==set(c['pi'])
assert all(r==Q(23,2) for r in b['r'].values())
share=(b['g']-a['g'])/(c['g']-a['g'])
out=dict(gain=str(b['g']),boundary=delta(a,b),deadline=delta(b,c),share=str(share),tail=str(b['tail']))
for key in ('boundary','deadline'):
    print(key,'ppm',float(Q(out[key]['gap'])*10**6))
print('fraction of penalty',float(share),'bridge mean',float(b['g']),'events ppm',float(b['tail']*10**6))
assert Q(out['deadline']['gap'])+Q(out['boundary']['gap'])==c['g']-a['g']
(D/'decomposition.json').write_text(json.dumps(out,indent=2)+'\n')
