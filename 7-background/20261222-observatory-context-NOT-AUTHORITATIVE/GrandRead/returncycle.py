"""Use all labeled initial triangles and all signed effects."""
from inventory import *
import itertools
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
rows=list(itertools.product([0,1],repeat=6))
s=['# First three entries are initial; last three are toggles.',
'model CycleReturn { case ['+','.join('w'+str(i)for i in range(64))+'] }']
for name,col in zip(('xy','yz','zx','a','b','c'),zip(*rows)):s.append(kernel.col(name,col))
s+=[
'read unit = '+str([1]*64),
'read start = other(xy,other(yz,zx))',
'read r = other(a,other(b,c))',
'read p = other(xy,a)',
'read q = other(yz,b)',
'read t = other(zx,c)',
'read finish = other(p,other(q,t))',
'read restored = other(p,r)',
'read endClass = other(restored,other(q,t))',
'read classError = other(start,endClass)',
'read raw = [xy,yz,zx]',
'read acted = [p,q,t]',
'read effect = [a,b,c]',
'read corrected = [restored,q,t]',
'read x0 = other(p,a)',
'read y0 = other(q,b)',
'read z0 = other(t,c)',
'read exactError = other(x0,xy)',
'read exactErrorB = other(y0,yz)',
'read exactErrorC = other(z0,zx)',
'prove force(unit,1,classError,0)',
'prove force(unit,1,exactError,0)',
'prove force(unit,1,exactErrorB,0)',
'prove force(unit,1,exactErrorC,0)',
'prove covers([finish,r],start)',
'prove covers([start,finish],r)',
'refute covers(acted,start)',
'refute covers([acted,r],raw)',
'refute covers(r,effect)',
'refute covers(raw,corrected)',
'prove covers([p,q,t,a,b,c],raw)',
'prove covers([xy,yz,zx,p,q,t],effect)',
'prove covers([start,r],finish)',
'refute covers([a,b],r)',
'refute covers([a,c],r)',
'refute covers([b,c],r)']
s='\n'.join(s)+'\n'
P('native/CycleReturn.obl').write_text(s)
v,r=kernel.run(s,'.')
assert v['r']==[sum(x[3:])%2 for x in rows]
assert v['endClass']==[sum(x[:3])%2 for x in rows]
P('cycle.json').write_text(json.dumps(dict(hash=sha(s),receipt=r,tests=len(re.findall(r'(?m)^(prove|refute) ',s)))))
