from inventory import *
import itertools
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
rows=list(itertools.product([0,1],repeat=6))
s=['# Edge sign bits with local sign conventions. 1 means negative.',
'model Triangle { case ['+','.join('v'+str(i)for i in range(64))+'] }']
for name,col in zip(('xy','yz','zx','x','y','z'),zip(*rows)):s.append(kernel.col(name,col))
s+=[
'read a = other(xy,other(x,y))',
'read b = other(yz,other(y,z))',
'read c = other(zx,other(z,x))',
'read chi = other(xy,other(yz,zx))',
'read after = other(a,other(b,c))',
'read unit = other(chi,chi)',
'read diff = other(chi,after)',
'prove force(unit,0,diff,0)',
'prove covers(chi,after)',
'refute covers([xy,yz],chi)',
'refute covers([xy,zx],chi)',
'refute covers([yz,zx],chi)',
'refute covers(chi,[xy,yz,zx])',
'refute covers([xy,yz,zx],a)',
'prove covers([xy,yz,chi],zx)']
s='\n'.join(s)+'\n'
P('native/Triangle.obl').write_text(s)
values,r=kernel.run(s,'.')
assert values['chi']==values['after']==[sum(row[:3])%2 for row in rows]
for u in itertools.product([0,1],repeat=3):
 assert {tuple(values[n][i]for n in 'abc')for i,row in enumerate(rows)if row[:3]==u}=={v for v in itertools.product([0,1],repeat=3)if sum(u+v)%2==0}
P('triangle.json').write_text(json.dumps(dict(hash=sha(s),receipt=r,tests=8)))
