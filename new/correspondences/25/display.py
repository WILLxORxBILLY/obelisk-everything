import sys,json,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from walsh import check,A,B
def html():
    return pathlib.Path('atlas.in').read_text().replace('@@PIN@@',json.dumps([float(q)for q in check(A,B)]))
if __name__=='__main__':pathlib.Path('atlas.html').write_text(html())
