"""Display data. All exact checks are independent of the rounded projections."""
from chart import *
import gzip,base64
read=lambda p:json.loads(Path(p).read_text())
def record():
    inp=dict(lift=read('../30/data/lift.json'),carrier=read('../30/data/carrier.json'),
             **{name:read('data/'+name+'.json') for name in ['reader','geometry','sieve','local','growth']})
    assert inp['carrier']['even']==E
    f=Path("viewer.html").read_text()
    old=gzip.compress(Path('../32/atlas/index.html').read_bytes(),compresslevel=9,mtime=0)
    for tag,s in [('DATA',json.dumps(inp,separators=(',',':'))),('PREV',base64.b64encode(old).decode())]:
        assert f.count('/*'+tag+'*/')==1
        f=f.replace('/*'+tag+'*/',s)
    Path('atlas/index.html').write_text(f)
if __name__=='__main__':record()
