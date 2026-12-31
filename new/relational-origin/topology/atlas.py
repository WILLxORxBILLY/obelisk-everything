"""Build the portable file, or verify that its embedded tables are current."""
import sys,json
from pathlib import Path
def read(k):
    return json.loads(Path(k+'.json').read_text())
def pack(v):
    return json.dumps(v,separators=(',',':'))
page=Path('atlas.in').read_text().replace('@@DATA@@',pack(read('boards')[2:6])).replace('@@LOGS@@',pack([read('cyclic'),read('repaired')]))
target=Path('../topology.html')
if '--write' in sys.argv:target.write_text(page)
assert target.read_text()==page
