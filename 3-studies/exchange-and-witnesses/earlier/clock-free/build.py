"""Rebuild the offline explorer with only the released comparison data."""
import json
from pathlib import Path

root = Path(__file__).resolve().parent
def load(name):
    return json.loads((root/(name+'.json')).read_text())

data = {k:load(k)['screens'] for k in ['orbit','grid','path','cycle']}
data['controls'] = load('Controls/table')
source = (root/'viewer.html.in').read_text()
assert source.count('__DATA__')==1
(root/'Index.html').write_text(source.replace('__DATA__',json.dumps(data,separators=(',',':'))))
