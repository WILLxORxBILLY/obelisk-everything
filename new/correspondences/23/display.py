from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from compile23 import *
def html():
    P={str(x)+','+str(y):w for (x,y),w in optimal().items()}
    return Path('atlas.in').read_text().replace('@@DATA@@',json.dumps([S,E,U,F,G,P],separators=(',',':')))
if __name__=='__main__':Path('atlas.html').write_text(html())
