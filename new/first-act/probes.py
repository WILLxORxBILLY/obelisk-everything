"""Native discrimination before any issued turn. Use the peer witness as source, no wave data."""
from bridge import *
from fractions import Fraction as Q
def save(tag,obj):
 (data/(tag+'.json')).write_text(json.dumps(obj,indent=1)+'\n')
def expr(x):
 return reduce(lambda a,b:f'other({a},{b})',[f'p{i}' for i,a in enumerate(E) if a&x])
base=['model Source { port '+vec('p'+str(i) for i in range(8)),'compare = '+vec(rows)+' }']
def collect(tag,h,tests):
 js=run(tag+'Ask',h+['prove '+s for s in tests],2)
 results=[int(o['satisfied']) for o in js]
 checks(tag,h,list(zip(results,tests)))
 return results
def table():
 witnesses=[next(x for x in V if all(B(x,a)==p(a&w) for a in E)) for w in S]
 h=base+['case input = '+vec(map(expr,witnesses)),'read index = '+vec(range(10))]
 qs=[f'force(index,{i},compare(p{k},input),1)' for k in range(8) for i in range(10)]
 z=collect('Column',h,qs)
 raw=[sum(b<<j for j,b in enumerate(z[k*10:k*10+10])) for k in range(8)]
 mm=[reduce(xor,[w for w,a in zip(raw,E) if a&x],0) for x in V]
 assert mm==M
 weights=Counter(m.bit_count() for m in mm[1:])
 lower={}
 for w in weights:
  d2=Q((10-2*w)**2,100)
  margins=[d2*(1-d2)*(d2-(1-d2)/k)**2 for k in range(1,5)]
  lower[w]=dict(bias2=str(d2),bounds=list(map(str,margins)),minimum=str(min(margins)))
 assert min(Q(t['minimum']) for t in lower.values())==Q(144,390625)
 save('counts',dict(witnesses=witnesses,profiles=mm,histogram=weights,bounds=lower))
 return mm
def line():
 h=['model Bare { port [a,b] compare = [2,1] }','line pair = line(a,b)',
    'case first = [a,a]','case second = [b,b]','case result = [produce(a,b),turn(a,b)]',
    'read static = compare(a,second)','read fired = [0,1]']
 checks('Bare',h,[(True,'force(fired,0,static,1)'),(False,'force(static,1,fired,1)'),
    (False,'force(static,1,fired,0)'),(False,'force(static,0,fired,1)'),
    (False,'covers([static],fired)'),(True,'force(static,1,compare(a,result),1)'),
    (True,'force(static,1,compare(b,result),1)')])
 src='model Collapse { port [a,b] }\nline collapsed = line(a,a)\n'
 path=data/'Collapse.obl';path.write_text(src)
 r=subprocess.run([os.environ['OBL'],'run',str(path)],capture_output=True)
 assert r.returncode and b'NoIdleState' in r.stderr,r.stderr
 (data/'Collapse.log').write_bytes(r.stderr)
if __name__=='__main__':
 line();table()
