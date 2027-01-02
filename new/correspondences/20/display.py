from pathlib import Path
import os,sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from engine import rows,I,H,D
def html():
    data=json.loads(Path('windows.json').read_text())
    data.update(rows=rows,I=I,D=D,H=H)
    data.update(json.loads(Path('code.json').read_text()))
    return Path('atlas.in').read_text().replace('@@DATA@@',json.dumps(data,separators=(',',':')))
if __name__=='__main__':
    if '--write'in sys.argv:Path('atlas.html').write_text(html())
    assert Path('atlas.html').read_text()==html()
