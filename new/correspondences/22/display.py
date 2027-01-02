from pathlib import Path
import sys,json,io,contextlib
sys.path.insert(0,str(Path(__file__).resolve().parent))
from native import *
def html():
    with contextlib.redirect_stdout(io.StringIO()):p=signed_check()
    signedWords={str(a)+','+str(b):v for (a,b),v in p.items()}
    words={str(z>>8)+','+str(z&255):v for z,v in paths().items()}
    data=[S,E,U,F,G,words,signedWords]
    return Path('atlas.in').read_text().replace('@@DATA@@',json.dumps(data,separators=(',',':')))
if __name__=='__main__': Path('atlas.html').write_text(html())
