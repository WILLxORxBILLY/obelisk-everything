from pathlib import Path
from itertools import product
from fractions import Fraction
from collections import Counter
import sys,json,subprocess,os,tempfile
sys.path[:0]=['../triangle-decoder','../oriented-contact']
from decoder import compile_tree
from audit import coefficients
from schedule import schedule
S=tuple(a+2*t+4*(a^t)+24*b+96*d+384*x for a,t,b,d,x in product(range(2),repeat=5)
        if not a*(b|d) and not x*t)
C=((0,1,2),(3,4),(5,6),(7,8))
tree=compile_tree(S,C)
assert tree==[[1,3],[[2],['keep',[0,4],[0,0]],[[0],['keep',[7,8],[0,0]],['keep',[5,6],[0,0]]]],
              [[4],['keep',[7,8],[0,0]],['keep',[0,2],[0,0]]]]
print('decision',len(S),'live inputs',tree)
def go(u,z):
    parts=list(C)
    while u[0]!='keep':
        q=u[0]
        groups=[g for g in parts if set(g)&set(q)]
        assert len(groups)==len(q)
        assert sorted(map(len,groups)) in ([2,3],[3],[2])
        for g in groups:parts.remove(g)
        parts.append(tuple(sorted(x for g in groups for x in g if x not in q)))
        u=u[1+sum((z>>i)&1 for i in q)%2]
    assert tuple(u[1]) in parts and all((z>>i)&1==0 for i in u[1])
for z in S:go(tree,z)
cost=Counter()
for r in product(range(2),repeat=3):
    word,keep=schedule('P',r)
    assert not coefficients(word,r,keep)
    cost[len(word)]+=Fraction(1,8)
for r in (0,1):
    assert not coefficients('xXyYXx',(r,r),(0,1))
    assert coefficients('xXyYXx',(r,1-r),(0,1))
    for a,c,k,l in product(range(2),repeat=4):
        parity=a^c^k^l
        sector=parity^k^l^r
        assert (sector==r)==(a==c)
avg=sum(k*v for k,v in cost.items())
print('verified symbolic exclusions',sorted(cost.items()),'worst',2*max(cost)+6,
      'mean upper',2*avg+6,'identity mass at 34',cost[14]**2)
assert (2*max(cost)+6,2*avg+6,cost[14]**2)==(34,23,Fraction(1,16))

def native(name):
    header=Path('../oriented-contact/'+name+'8.obl').read_text().splitlines()[0]
    out=[header.replace('Square','Reuse')]
    for i,var in enumerate(['va','vb','vc','vd','vx','vt']):
        out.append(f'read {var} = {[(k>>i)&1 for k in range(64)]}')
    out.append(f'read one = {[1]*64}')
    out.extend('''read different = other(va,vc)
read kbit = other(va,vt)
read tb = other(vt,vb)
read first = other(one,change(va,vb))
read second = other(one,change(vc,vd))
read last = other(one,change(vx,vt))
read good = change(change(first,second),other(last,change(different,other(last,one))))'''.splitlines())
    # sel(bit,left,right) uses XOR and AND.
    def sel(v,b,x,y):out.append(f'read {v} = other({x},change({b},other({x},{y})))')
    sel('opposite','va','vd','vb')
    sel('chooseXD','va','vx','vd')
    sel('equalTB','kbit','va','chooseXD')
    sel('unequalTB','vb','vx','va')
    sel('together','tb','equalTB','unequalTB')
    sel('chosen','different','together','opposite')
    out.append('prove force(good,1,chosen,0)')
    return '\n'.join(out)+'\n'
for name in ['E','U']:
    p=Path(name+'.obl')
    p.write_text(native(name))
    def run(p):return subprocess.run([os.environ['B'],'run',p],text=True,capture_output=True)
    r=run(p)
    assert not r.returncode and json.loads(r.stdout)['payload']['result']['all_satisfied'],r.stderr
    with tempfile.TemporaryDirectory() as tmp:
        q=Path(tmp)/'bad.obl'
        for victim in ('first','second','last'):
            q.write_text(p.read_text().replace('read good = '+p.read_text().split('read good = ')[1].splitlines()[0],
                'read good = '+p.read_text().split('read good = ')[1].splitlines()[0].replace(victim,'one')))
            r=run(q)
            assert r.returncode and 'did not match' in (r.stdout+r.stderr).lower()
    print(name,'all 64 assignments and three omitted constraints checked')
