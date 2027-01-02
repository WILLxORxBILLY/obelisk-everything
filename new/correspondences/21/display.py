import json,sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from both import *
def html():
    X=[1<<i for i in P+(0,)]
    cost,_,m=bake(X);assert len(cost)==14400
    enc=lambda t:256*t[0]+t[1]
    data=[X,E,U,A,D,[{enc(v):[enc(w),enc(a)] for v,(w,a)in q.items()}for q in m]]
    return pathlib.Path('atlas.in').read_text().replace('DATAHERE',json.dumps(data,separators=(',',':')))
if __name__=='__main__':pathlib.Path('atlas.html').write_text(html())
