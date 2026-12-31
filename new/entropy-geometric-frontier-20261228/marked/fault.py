"""Issue native return failures with a dark scalar, without changing the rack status rule."""
from pathlib import Path
import sys
src=Path('native/rack_probe.py').read_text()
base=src[:src.index('    for (n,bank),split')]
assert base.count('                assert self.v[a]==self.v[x]')==1
base=base.replace('                assert self.v[a]==self.v[x]','')
base=base.replace('                for v in reversed(actors):', '''                if a=='ask' and self.mode=='lost':
                    # Deliberate fault before actual inverse. Zero the four high coordinates.
                    for i,j in enumerate([7,6,9,8],6):
                        x=self.sum(x,self.choose(self.bit('p'+str(j),x),'p'+str(i)))
                    assert self.v[x]<64
                for v in reversed(actors):''')
assert "self.mode=='lost'" in base
code=base+"""
    import csv as filecsv
    active=[int(r['X6']) for r in filecsv.DictReader(open('packet.csv')) if r['name']=='286']
    for f in (0,1):
        for mode in ('ok','lost'):
            trace=sha256()
            accepted=[]
            for x in range(64):
                obj=Wired(6,f,(x,63,0),mode,banks[0][1],False)
                raw,meta=obj.source('reuse')
                expected=int(mode=='ok' or x in [0,3,48,51])
                run(raw,[expected,0])
                trace.update(raw)
                if expected:accepted.append(x)
            nums=[[sum((x in accepted)==ok and ((x&51).bit_count()%2)==h for x in active)for h in [0,1]]for ok in [True,False]]
            assert nums==([[256,256],[0,0]] if mode=='ok' else [[28,0],[228,256]])
            print('EU'[f],mode,meta['turns'],'turns',len(accepted),'pass',nums,trace.hexdigest())
"""+src[src.index('with tempfile.TemporaryDirectory()'):]
if not __debug__:raise RuntimeError('enable assertions')
exec(compile(code,'fault-rack','exec'))
