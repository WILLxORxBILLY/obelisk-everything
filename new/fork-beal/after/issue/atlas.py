"""Create or verify a standalone Report 13 explorer."""
import json,sys
from pathlib import Path
root=Path(__file__).resolve().parent
D={k:json.loads((root/(('native/fixtures' if k=='native' else k)+'.json')).read_text())
   for k in ('native','observer','ports','compare','align','capacity')}
s=json.dumps(D,separators=(',',':'))
assert '<' not in s
for name,value in [('atlas.json',s+'\n'),('atlas.html',(root/'template.html').read_text().replace('@@DATA@@',s))]:
    if '--write' in sys.argv:(root/name).write_text(value)
    assert (root/name).read_text()==value
    print(name,len(value.encode()))
