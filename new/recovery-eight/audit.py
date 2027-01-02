from itertools import product, combinations_with_replacement
from pathlib import Path
from math import lcm,prod
import subprocess,json,os,tempfile

def cap(x,y):
    return max(x,(x+y+1)//2)

for x,y,l in product(range(5),range(5),range(4)):
    assert (cap(x,y)>l)==(x>l or any(x>=i and y>=2*l+1-i for i in range(l+1)))
print('quarters checked on all 100 entries')
for n in (12,13,14):
    d=max(2*prod(lcm(*range(1,j+2)) for j in v[:3])
          for v in combinations_with_replacement(range(n+1),4) if sum(v)==n)
    print('total',n,'D',d,'Haar denominator',d*2**(2*n+11))

def run(q):
    return subprocess.run([os.environ['B'],'run',q],capture_output=True,text=True)
for name in 'EU':
    header=Path('../oriented-contact/'+name+'8.obl').read_text().splitlines()[0]
    lines=[header.replace('Square','Capacity')]
    for var,func in [('xl',lambda x,y:x>0),('xh',lambda x,y:x==2),
                     ('yl',lambda x,y:y>0),('yh',lambda x,y:y==2),
                     ('el',lambda x,y:cap(x,y)>0),('eh',lambda x,y:cap(x,y)==2),
                     ('one',lambda x,y:1)]:
        lines.append(f'read {var} = {[int(func(x,y)) for x,y in product(range(3),repeat=2)]}')
    lines.extend('''read lo = other(other(xl,yl),change(xl,yl))
read carry = change(xl,yh)
read hi = other(other(xh,carry),change(xh,carry))
read dl = other(lo,el)
read dh = other(hi,eh)
prove force(one,1,dl,0)
prove force(one,1,dh,0)'''.splitlines())
    src='\n'.join(lines)+'\n'
    p=Path(name+'.obl')
    p.write_text(src)
    r=run(p)
    assert not r.returncode and json.loads(r.stdout)['payload']['result']['all_satisfied'],r.stderr
    with tempfile.TemporaryDirectory() as t:
        q=Path(t)/'bad.obl'
        for bad in ['yh','xh']:
            q.write_text(src.replace('change(xl,yh)',bad))
            r=run(q)
            assert r.returncode and 'did not match' in (r.stdout+r.stderr).lower()
    print(name,'9 transitions checked, both carry mutations rejected')
