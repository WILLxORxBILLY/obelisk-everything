"""Each false assertion gets its own compilation. Require a false decide conclusion at the changed line."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
src=Path('Core.lean').read_text()
with TemporaryDirectory() as d:
    for i,name in enumerate(['two','six','cross','free','pair','four','order','crossing','ratio','receipt','frame','noConj','size','index','alphabet']):
        old=next(t for t in src.splitlines()if t.startswith('theorem '+name+' :'))
        new=old.replace(' = ',' ≠ ',1)
        assert new!=old
        v=src.replace(old,new)
        p=Path(d,f'False{i}.lean')
        p.write_text(v)
        a=subprocess.run(['lean','-j2','-DwarningAsError=true',str(p)],capture_output=True,text=True)
        txt=a.stderr+a.stdout
        line=src[:src.index(old)].count('\n')+1
        assert a.returncode==1 and txt.count('error:')==1 and f'.lean:{line}:'in txt and 'false' in txt.lower(),txt
        print('Independent Lean reversal rejected',name,'at',line)
