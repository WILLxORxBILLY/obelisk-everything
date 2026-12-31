"""Hard reservations under the module tariff in Plant. No averaging of refusals."""
from pathlib import Path
import json,sys,itertools,subprocess
sys.path.insert(0,str(Path(__file__).resolve().parent))
from source import *
p=F(63,64)
# archive Dwire / graph: setup+data turns, assignments, indexed reads DATA only
archive={6:{'D':(132,822),'G':(233,900)},8:{'D':(208,1294),'G':(305,1052)}}
def receipts():
    src=json.loads(subprocess.check_output(['git','show','e847cb5957ee26e426e0e5ac0ec94edfcda7a272:new/blueprint-transport/evidence/costs.json']))
    out={}
    for r in (6,8):
        for k in 'DG':
            q=[a for a in src if a['n']==r and a['kind'] in ('data','setup') and
               (a['variant']=='old' if k=='D' else a['variant'] in ('five','eight') and a['direct'] and a['schedule']=='stagger')]
            assert len(q)==2 and tuple(sum(a[i]for a in q)for i in ('turns','statements'))==archive[r][k]
            out[k+str(r)]=q
    return out
labels=['D','G','W','L','S','C','P']
def bank(r,m):
    assert m in labels
    archivejob=m in 'DG'
    capture=m in 'DGC'
    actual=m not in 'CP'
    lift=m in 'GL'
    split=m=='S'
    stream=actual and not capture
    length=len(actors[r])
    q=4 if lift and r==6 else 0
    w=r+q
    # The issuer requests role 32 first. Its tagged operand also supplies the hit.
    rows=r*(1+split)
    sites=rows
    events=1+split
    # One requested row per slot, tag bus, strip, inverse on original path.
    out=dict(sites=sites,episodes=events,tags=r*sites,tape=sites*2*r+events*(r+1),
             monitor=r,chart=r*r*int(capture),probes=r*r*int(capture)+int(m=='P'),
             aux=q,liveAux=2*q,header=w*w,origin=int(actual),unit=int(actual),
             pools=(3 if stream and not split else 2 if actual else 0)*r,
             localRows=(r*(1+archivejob) if actual else 0),
             turns=2*sites,inverse=sites,archAssignments=0,archTurns=0,
             xorWire=0,wireBits=0,actorBits=0,signXor=0,check=0)
    if actual:
        out['turns']+=4*r+2
        out['inverse']+=2*r+1
        out['check']+=r*(2*r+1)
        if archivejob:
            t,a=archive[r][m]
            out.update(archTurns=t,archAssignments=a)
            out['turns']+=t
            # data has one unpaired correction. setup even, all signals restored.
            out['inverse']+=(t-1)//2 if lift else t//2
        else:
            # echo and correction/uncompute, plus dedicated input and unit transports
            out['turns']+=6*r+(2+4*length)*lift
            out['inverse']+=3*r+(1+2*length)*lift
            out['check']+=(r+2)*w
            if lift:out['actorBits']=w*length
            else:
                out['wireBits']=r*r
                out['xorWire']=4*sum(a.bit_count()-1 for a in D[r])
    else:out['signXor']=3
    return out
def late(r):
    return dict(sites=r,episodes=1,tags=r*r,tape=2*r*r+r+1,monitor=r,
                turns=6*r+2,inverse=3*r+1,pools=2*r,check=r*(2*r+1),
                origin=1,localRows=r)
def cost(i,j,t=-1,age=2,n=16,revisit=False,r=8):
    # branch-specific row lengths. use larger rank for the hard reservation
    x,y=bank(6,i),bank(8,j)
    z=late(r)if revisit else {}
    v={k:x[k]+y[k]+z.get(k,0)for k in x}
    v.update(controllers=i+j,t=t,age=age,n=n,revisit=revisit)
    v.update(source=1054*(10+max(t,0)),taps=8+mask(t).bit_count(),
             writer=n,draws=n,moves=(age+1)*n,noiseCalls=2+int(revisit),
             scalar=4+int(revisit),ends=v['episodes'],accept=float(p**v['sites']))
    v['inverse']+=v['source']//2
    v['turns']+=v['source']
    # explicit scheduler tariff. one forward site command + one rollback
    # per slot, boundary opens/closes, module launches, paid votes, storage, final reads
    v['issues']=(2*v['sites']+2*v['episodes']+v['origin']+v['unit']+
      sum(m in 'DG' for m in [i,j])+2*sum(m in 'CP'for m in [i,j])+
      20+2*max(t,0)+v['taps']+v['noiseCalls']+n*(age+3)+4)
    v['pc']=v['issues'].bit_length()
    return v
keys=['sites','episodes','tags','tape','chart','probes','aux','liveAux','pools','turns','inverse',
      'archAssignments','xorWire','wireBits','actorBits','signXor','check','issues']
def dominates(x,y):
    return all(x[k]<=y[k]for k in keys) and any(x[k]<y[k]for k in keys)
def frontier(Z):return [x['controllers']for x in Z if not any(dominates(y,x)for y in Z)]
def options():
    return [cost(i,j)for i,j in itertools.product(labels,repeat=2)]
if __name__=='__main__':
    Z=options()
    print(json.dumps(dict(receipts=receipts(),banks={r:{i:bank(r,i)for i in labels}for r in [6,8]},hard=Z,
          revisit=[late(r)for r in (6,8)],keys=keys,efficient=frontier(Z)),indent=1))
