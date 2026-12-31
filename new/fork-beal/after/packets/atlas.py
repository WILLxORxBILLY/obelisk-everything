"""Create or verify a standalone Report 14 explorer."""
import json,sys
from pathlib import Path
root=Path(__file__).resolve().parent
D={k:json.loads((root/(('native/fixtures' if k=='native' else k)+'.json')).read_text())
   for k in ('native','native/lanes','boost','site','matching','forest','dual','quadratic')}
def safe(x):
    if isinstance(x,dict):return {k:safe(v) for k,v in x.items()}
    if isinstance(x,list):return list(map(safe,x))
    return str(x) if type(x)==int and abs(x)>=2**53 else x
s=json.dumps(safe(D),separators=(',',':'))
assert '<' not in s
for name,value in [('atlas.json',s+'\n'),('atlas.html',(root/'template.html').read_text().replace('@@DATA@@',s))]:
    if '--write' in sys.argv:(root/name).write_text(value)
    assert (root/name).read_text()==value
    print(name,len(value.encode()))
