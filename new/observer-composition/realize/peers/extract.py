"""Materialize unmodified test programs at published Git objects. No branch checkout."""
from pathlib import Path
from subprocess import check_output
import hashlib
here=Path(__file__).resolve().parent
files=[
 ('policy','ce65596c','new/integration/report-08','Operational.lean Operational.obl'),
 ('origin','0dd690e6','new/relational-origin','Origin.lean Motion.lean Occurrence.lean Guard.lean Guard.obl'),
 ('integration','1c4deb1e','new/integration/report-07','Boundary.lean Boundary.obl'),
 ('glue','c6695e0b','new/fork-beal/after/glue','Context.lean native/Glue.obl'),
 ('entropy','05c42853','new/entropy-geometric-frontier-20261228/gluing','Pair.obl'),
 ('blueprint','d7e352f8','new/blueprint-port','lean/Port.lean native/Boundary.obl'),
 ('hidden','af3a4ee9','new/hidden-return','05/proof/Cutoff.lean 06/proof/OneWait.lean 06/proof/Flow.lean 08/proof/Drain.lean 08/proof/Simulation.lean 08/proof/Frequency.lean 08/proof/Order.lean 08/native/Drain.obl 08/native/Anchor.obl 08/native/Carry.obl')]
rows=[]
for team,rev,d,names in files:
    obj=check_output(['git','rev-parse','--verify',rev+'^{commit}'],cwd=here).decode().strip()
    for n in names.split():
        dst=team+'/'+Path(n).name
        f=here/dst
        f.parent.mkdir(exist_ok=True)
        src=d+'/'+n
        data=check_output(['git','show',obj+':'+src],cwd=here)
        if f.exists(): assert f.read_bytes()==data, dst
        else: f.write_bytes(data)
        rows.append('\t'.join([dst,hashlib.sha256(data).hexdigest(),obj,src]))
manifest=here/'pins.tsv'
data='\n'.join(rows)+'\n'
if manifest.exists(): assert manifest.read_text()==data
else: manifest.write_text(data)
print(len(rows),'Git blobs matched')
