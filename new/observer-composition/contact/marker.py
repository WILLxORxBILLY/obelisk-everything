"""Move the actual complementary output of Report 43. No spare actuator."""
from pathlib import Path
import sys,json
sys.path.insert(0,'native')
import emit
from pre import *
def trial(bank,mode):
 app=emit.App(bank,255,'marker')
 alt=app.root[6]
 target=app.root[7]
 seed=app.add(app.add(app.co[2],app.root[5]),alt)
 first=app.step(seed,alt)
 assert app.g[seed[0]]==100 and app.g[first[0]]==36
 def visit(before,reroute,undo):
    m,a=first,alt
    if reroute:
        m=app.step(m,a)
        a=app.step(a,m)
        app.close(a,first)
    active=a if reroute else m
    after=app.step(before,active,undo)
    if reroute:
        a=app.step(a,m,True)
        m=app.step(m,a,True)
        app.close(m,first);app.close(a,alt)
    return after
 y=visit(target,mode&1,False)
 x=visit(y,mode&2,True)
 app.close(x,target)
 app.close(app.step(first,alt,True),seed)
 assert app.g[y[0]]==164
 keys=[]
 for u in [first,y,x]:
    keys+=[app.cmp(u[0],k[0])for k in app.root]+[app.sign(u[1])]
 app.show('answers',keys)
 same=app.eq(app.sign(x[1]),app.sign(target[1]))
 app.lines+=['read yes = [1]',f'prove force(yes,1,[{same}],1)']
 raw='\n'.join(app.lines)+'\n'
 f='pulses/'+bank+'Marker'+str(mode)
 info=emit.execute(f,raw,app.ex)
 info.update(operations=dict(app.count),answers=app.results)
 return info
def main():
 d={b:[trial(b,i)for i in range(4)]for b in 'EU'}
 for t in d.values():
    assert all(a['answers']==t[0]['answers']for a in t)
 # Either orientation of every hitting odd helper works, on every target grade.
 for a in g.all:
    if not q(a):continue
    for m in g.all:
        if not B(a,m):continue
        assert B(a,m^a) and a^(m^a)==m
        assert f(m,a)==f(a,m^a)
 Path('marker.json').write_text(json.dumps(d,separators=(',',':'))+'\n')
 print('Marker 36, genuine opening, two uses on either slot, 8 models and 8 reversed judgments')
if __name__=='__main__':main()
