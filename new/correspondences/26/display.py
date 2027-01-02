from pathlib import Path
import json,sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from triad import decode
from itertools import product
def html():
    routes=json.dumps([decode(w)for w in product((0,1),repeat=6)])
    return Path('atlas.in').read_text().replace('@@POLICY@@',Path('policy.json').read_text()).replace('@@ROUTES@@',routes)
if __name__=='__main__':Path('atlas.html').write_text(html())
