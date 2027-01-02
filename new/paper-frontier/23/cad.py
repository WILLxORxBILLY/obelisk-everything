"""Named STEP projection of the 240 roots and the 56 oriented pair chords."""
import sys,json
from pathlib import Path
import cadquery as cq
data=json.loads(Path('atlas.html').read_text().split('<script>window.DATA=',1)[1].split('</script>',1)[0])
P={int(k):cq.Vector(22*x,22*y,22*.53*z) for k,(x,y,z) in data['project'].items()}
Q=cq.Assembly(name='E8_Coxeter_1_7')
count=0
for a,p in P.items():
 b=a^144
 hot=a in (2,146)
 rgb=(1,.69,.21) if hot else ((.12,.72,.63) if b in P else (.44,.53,.68))
 for sign in (-1,1):
  x=p.multiply(sign)
  Q.add(cq.Solid.makeSphere(.9 if hot else .32,x,angleDegrees1=-90),name=f'root_{a}_sign{sign}',color=cq.Color(*rgb))
  if b in P and a<b:
   v=P[b].multiply(sign)-x
   Q.add(cq.Solid.makeCylinder(.085,v.Length,x,v),name=f'pair_{a}_{b}_sign{sign}',color=cq.Color(*rgb))
   count+=1
Q.export(sys.argv[1])
path=Path(sys.argv[1])
path.write_text("\n".join(x.rstrip() for x in path.read_text().splitlines())+"\n")
s=cq.importers.importStep(sys.argv[1]).solids().vals()
assert count==56 and len(s)==296 and all(a.isValid() and a.Volume()>0 for a in s)
print('240 projected roots, 56 oriented chords, 296 valid solids after STEP reimport')
