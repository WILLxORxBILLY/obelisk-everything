from pathlib import Path
import json,sys
def html():
    a=json.loads(Path('gate.json').read_text())
    for k,v in json.loads(Path('sign.json').read_text()).items():
        if k in ('standard','optimized','order'):a[k]=v
    return Path('atlas.in').read_text().replace('DATAHERE',json.dumps(a,separators=(',',':')))
if __name__=='__main__':
    f=Path('atlas.html')
    if '--write'in sys.argv:f.write_text(html())
    assert f.read_text()==html()
