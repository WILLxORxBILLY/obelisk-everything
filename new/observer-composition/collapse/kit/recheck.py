"""Use the public emitter and interpreter, checking the actual output rails."""
from register import run
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import check_output
import sys
with TemporaryDirectory(dir='.') as d:
    for file,x,y in [('design.json',3,4),('compact.json',3,4),('compact-packet.json',164,82)]:
        for a,b,extra in [(x,y,[]),(y,x,['undo'])]:
            p=Path(d)/'Step.obl'
            p.write_bytes(check_output([sys.executable,'-B','deploy.py',file,str(a),'0',*extra]))
            result=sum(v<<i for i,v in enumerate(run(p)['code']))
            print('Native deployment',file,a,'->',result,flush=True)
            assert result==b
