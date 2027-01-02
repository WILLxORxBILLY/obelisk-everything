from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from panel import *
from return_test import rotation
def html():
    rots=[float(rotation(i))for i in range(1,129)]
    curves=[bills(b,panel())for b in [peer,balanced,uniform]]
    data=[rots,curves,list(map(price,range(16)))]
    return Path('atlas.in').read_text().replace('@@DATA@@',json.dumps(data,separators=(',',':')))
if __name__=='__main__':Path('atlas.html').write_text(html())
