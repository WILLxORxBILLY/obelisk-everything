"""Create or verify a standalone Report 17 explorer."""
import json,sys
from pathlib import Path
root=Path(__file__).resolve().parent
D={k.split("/")[-1]:json.loads((root/(k+".json")).read_text())
   for k in ("acquire","compiler","hard/switch","native/route","native/scalar","gap","tester/audit","receiver","install")}
for i,case in enumerate(D["audit"]["cases"]):
    assert D["gap"]["data"][i]["cells"]==case["grid"]

def safe(x):
    if isinstance(x,dict):return {k:safe(v) for k,v in x.items()}
    if isinstance(x,list):return list(map(safe,x))
    return str(x) if type(x)==int and abs(x)>=2**53 else x
s=json.dumps(safe(D),separators=(',',':'))
s=s.replace('<',r'\u003c')
for name,value in [('atlas.json',s+'\n'),('atlas.html',(root/'template.html').read_text().replace('@@DATA@@',s))]:
    if '--write' in sys.argv:(root/name).write_text(value)
    assert (root/name).read_text()==value
    print(name,len(value.encode()))
