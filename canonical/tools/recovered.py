"""Run only data from the historical extraction. Never execute the extraction script."""
import ast
from pathlib import Path
import subprocess as sp
import tempfile
import sys

sys.path.insert(0,str(Path(__file__).resolve().parent))
from replay import WORK, result, invert, require

ALG = 'd5d8ba304395a97e989f7692ed746ac99ab48193'
LANG = 'bc00ef2adb48d228e5a8ef9c153ffd9eeef6ac7d'
file = 'algorithm-20261223/checks/transcript_obl.py'
text = sp.check_output(['git','show',ALG+':'+file])
programs, = [ast.literal_eval(n.value) for n in ast.parse(text).body
             if isinstance(n,ast.Assign) and getattr(n.targets[0],'id','')=='PROGRAMS']
headers = {1:4,5:8,6:4,8:2}
with tempfile.TemporaryDirectory(dir=WORK) as tmp:
    path = Path(tmp)/'fragment.obl'
    counts = []
    for i,(_,how,code) in enumerate(programs,1):
        header = f'model Fragment {{ case {headers[i]} }}\n' if i in headers else ''
        path.write_text(header+code)
        counts.append(invert(path,result(path)))
        print(i,counts[-1],'model supplied' if header else 'original model',
              'completed definitions' if how!='verbatim' else 'as extracted')
    require(counts==[3,5,3,2,3,6,2,1,8],counts)
    print('Recovered judgments and inversions:',sum(counts))
    paths = sp.check_output(['git','ls-tree','--name-only',LANG+':obl-20261223/obl']).decode().splitlines()
    n = total = 0
    for name in paths:
        if name[0].isdigit() and name.endswith('.obl'):
            path.write_bytes(sp.check_output(['git','show',LANG+':obl-20261223/obl/'+name]))
            data = result(path)
            n += 1
            total += invert(path,data)
    require((n,total)==(58,3758),(n,total))
    print('Language programs:',n,'judgments and inversions:',total)
