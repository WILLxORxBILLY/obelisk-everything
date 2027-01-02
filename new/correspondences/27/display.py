from pathlib import Path
import json,sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from triad import decode
from factory import programs,bills,reports,route
from itertools import product
def html():
    data=dict(routes=[decode(w)for w in product((0,1),repeat=6)],
              schedules={''.join(map(str,r)):[route(r),*programs[route(r)]]for r in reports()},
              costs=[(n,int(64*p))for n,p in sorted(bills().items())])
    return Path('atlas.in').read_text().replace('@@DATA@@',json.dumps(data))
if __name__=='__main__':Path('atlas.html').write_text(html())
