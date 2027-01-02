from pathlib import Path
import sys,os,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from switches import Net,labels,test
from ring import run,TAGS
from endogenous import inspect
from contextlib import redirect_stdout
from io import StringIO
def html():
    net=Net();i=net.node();j=net.node();net.paths=[(i,(0,j,0))]
    net.wires({j:{0:[(0,None),(1,None)]}});net.start(i)
    (s,_,r,_)=next((i,o,*t)for (i,o),t in net.links.items()if i==0)
    def snapshot():
        return ''.join(labels[net.state[q]][1]for q in [s,r,4,5])
    states=[snapshot()]
    for _ in range(14):
        (x,y),=net.scan();net.state[x]=y;states.append(snapshot())
    assert states[0]=='MS00' and states[-1]=='SM00'
    table=[[(1,1,1),(0,-1,2)],[(0,-1,0),(1,1,2)],[(1,1,0),(0,-1,1)]]
    bb=[[(1,1,1),(1,-1,1)],[(1,-1,0),(1,1,None)]]
    with redirect_stdout(StringIO()):
        traces=[test(t,11,16,[0]if i==2 else ())[0] for i,t in enumerate([bb,table,table])]
    trials=[]
    for v in range(8):
        _,frames=run(v%4,[v>>2],[1]*5,10,True)
        trials.append([a+[i]for a,i,u in frames])
    data=dict(link=states,branch=traces,tm=[bb,table,table],orbit=[inspect(5,k)[0]for k in (0,1)],tags=TAGS,trials=trials)
    return Path('atlas.in').read_text().replace('@@DATA@@',json.dumps(data,separators=(',',':')))
if __name__=='__main__':
    a=html()
    if '--write'in sys.argv:Path('atlas.html').write_text(a)
    assert a==Path('atlas.html').read_text()
